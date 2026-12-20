package com.iszyman.statusly

import android.content.Context
import android.graphics.Bitmap
import android.graphics.Color
import android.media.MediaMetadataRetriever
import android.net.Uri
import android.text.SpannableString
import android.text.Spanned
import android.text.style.AbsoluteSizeSpan
import android.text.style.BackgroundColorSpan
import android.text.style.ForegroundColorSpan
import android.text.style.TypefaceSpan
import androidx.annotation.OptIn
import androidx.core.content.FileProvider
import androidx.media3.common.Effect
import androidx.media3.common.MediaItem
import androidx.media3.common.util.UnstableApi
import androidx.media3.effect.OverlayEffect
import androidx.media3.effect.RgbAdjustment
import androidx.media3.effect.RgbFilter
import androidx.media3.effect.StaticOverlaySettings
import androidx.media3.effect.TextOverlay
import androidx.media3.transformer.Composition
import androidx.media3.transformer.EditedMediaItem
import androidx.media3.transformer.Effects
import androidx.media3.transformer.ExportException
import androidx.media3.transformer.ExportResult
import androidx.media3.transformer.Transformer
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream
import java.io.File
import java.util.UUID
import kotlin.math.roundToInt
import android.graphics.Typeface
import android.text.style.StyleSpan

@OptIn(UnstableApi::class)
internal class StatusTrimExporter(private val context: Context) {
    private val exportDir = File(context.cacheDir, "status_editor")
    private var transformer: Transformer? = null
    private var pendingOutput: File? = null
    private var pendingResult: MethodChannel.Result? = null

    fun export(
        path: String?,
        startMs: Long?,
        endMs: Long?,
        filter: String,
        caption: String,
        captionFont: String,
        captionColor: Int,
        captionBold: Boolean,
        captionSize: Float,
        captionX: Float,
        captionY: Float,
        muted: Boolean,
        result: MethodChannel.Result
    ) {
        if (pendingResult != null) {
            result.error("EXPORT_BUSY", "An export is already running.", null)
            return
        }

        val input = path?.let { File(it) }
        if (
            input == null || !input.isFile ||
            startMs == null || endMs == null ||
            startMs < 0 || endMs <= startMs
        ) {
            result.error("INVALID_TRIM", "The video or trim range is invalid.", null)
            return
        }

        pendingResult = result

        try {
            check(exportDir.isDirectory || exportDir.mkdirs()) {
                "Unable to create the editor export folder."
            }

            val cutoff = System.currentTimeMillis() - 24 * 60 * 60 * 1000L
            exportDir.listFiles()?.forEach { file ->
                if (file.isFile && file.lastModified() < cutoff) {
                    file.delete()
                }
            }

            val output = File(exportDir, "Statusly_Edit_${UUID.randomUUID()}.mp4")
            pendingOutput = output

            val clipping = MediaItem.ClippingConfiguration.Builder()
                .setStartPositionMs(startMs)
                .setEndPositionMs(endMs)
                .build()

            val media = MediaItem.Builder()
                .setUri(Uri.fromFile(input))
                .setClippingConfiguration(clipping)
                .build()

            val editedVideo = EditedMediaItem.Builder(media)
                .setRemoveAudio(muted)
                .setEffects(
                    buildEffects(
                        filter = filter,
                        caption = caption,
                        captionFont = captionFont,
                        captionColor = captionColor,
                        captionBold = captionBold,
                        captionSize = captionSize,
                        captionX = captionX,
                        captionY = captionY
                    )
                )
                .build()

            val export = Transformer.Builder(context)
                .addListener(object : Transformer.Listener {
                    override fun onCompleted(
                        composition: Composition,
                        exportResult: ExportResult
                    ) {
                        val callback = clearExport() ?: return

                        if (output.isFile && output.length() > 0) {
                            callback.success(output.absolutePath)
                        } else {
                            output.delete()
                            callback.error(
                                "EXPORT_ERROR",
                                "The edited video is empty.",
                                null
                            )
                        }
                    }

                    override fun onError(
                        composition: Composition,
                        exportResult: ExportResult,
                        exportException: ExportException
                    ) {
                        val callback = clearExport() ?: return
                        output.delete()
                        callback.error("EXPORT_ERROR", exportException.message, null)
                    }
                })
                .build()

            transformer = export
            export.start(editedVideo, output.absolutePath)
        } catch (error: Exception) {
            cancelExport("EXPORT_ERROR", error.message)
        }
    }

    private fun buildEffects(
        filter: String,
        caption: String,
        captionFont: String,
        captionColor: Int,
        captionBold: Boolean,
        captionSize: Float,
        captionX: Float,
        captionY: Float
    ): Effects {
        val effects = mutableListOf<Effect>()

        when (filter) {
            "warm" -> effects.add(
                RgbAdjustment.Builder()
                    .setRedScale(1.10f)
                    .setBlueScale(0.85f)
                    .build()
            )

            "monochrome" -> effects.add(RgbFilter.createGrayscaleFilter())

            "cool" -> effects.add(
                RgbAdjustment.Builder()
                    .setRedScale(0.90f)
                    .setBlueScale(1.16f)
                    .build()
            )

            "rose" -> effects.add(
                RgbAdjustment.Builder()
                    .setRedScale(1.12f)
                    .setGreenScale(0.91f)
                    .setBlueScale(1.04f)
                    .build()
            )

            "dusk" -> effects.add(
                RgbAdjustment.Builder()
                    .setRedScale(0.86f)
                    .setGreenScale(0.80f)
                    .setBlueScale(0.94f)
                    .build()
            )
        }

        val value = caption.trim()
        if (value.isNotEmpty()) {
            val family = when (captionFont) {
                "serif" -> "serif"
                "mono" -> "monospace"
                "condensed" -> "sans-serif-condensed"
                "light" -> "sans-serif-light"
                "script" -> "cursive"
                else -> "sans-serif"
            }

            val text = SpannableString(value)
            val flags = Spanned.SPAN_EXCLUSIVE_EXCLUSIVE

            text.setSpan(TypefaceSpan(family), 0, text.length, flags)

            if (captionBold) {
                text.setSpan(StyleSpan(Typeface.BOLD), 0, text.length, flags)
            }

            text.setSpan(
                ForegroundColorSpan(captionColor),
                0,
                text.length,
                flags
            )
            text.setSpan(
                BackgroundColorSpan(Color.argb(155, 0, 0, 0)),
                0,
                text.length,
                flags
            )
            val previewSize = if (captionSize.isFinite()) {
                captionSize.coerceIn(14f, 48f)
            } else {
                22f
            }

            val exportSize = (previewSize * (30f / 22f)).roundToInt()
            text.setSpan(AbsoluteSizeSpan(exportSize), 0, text.length, flags)

            val x = if (captionX.isFinite()) captionX.coerceIn(-1f, 1f) else 0f
            val y = if (captionY.isFinite()) -captionY.coerceIn(-1f, 1f) else 0f

            val settings = StaticOverlaySettings.Builder()
                .setBackgroundFrameAnchor(x, y)
                .setOverlayFrameAnchor(x, y)
                .build()

            effects.add(
                OverlayEffect(
                    listOf(TextOverlay.createStaticTextOverlay(text, settings))
                )
            )
        }

        return if (effects.isEmpty()) Effects.EMPTY else Effects(emptyList(), effects)
    }

    // Call from the background executor.
    fun thumbnail(path: String, positionMs: Long): ByteArray? {
        val input = File(path)
        if (!input.isFile) return null

        val retriever = MediaMetadataRetriever()
        try {
            retriever.setDataSource(input.absolutePath)

            val frame = retriever.getFrameAtTime(
                positionMs.coerceIn(0, Long.MAX_VALUE / 1000) * 1000,
                MediaMetadataRetriever.OPTION_CLOSEST_SYNC
            ) ?: return null

            try {
                val scale = minOf(
                    1f,
                    240f / maxOf(frame.width, frame.height)
                )

                val thumbnail = Bitmap.createScaledBitmap(
                    frame,
                    (frame.width * scale).roundToInt().coerceAtLeast(1),
                    (frame.height * scale).roundToInt().coerceAtLeast(1),
                    true
                )

                try {
                    return ByteArrayOutputStream().use { output ->
                        if (thumbnail.compress(Bitmap.CompressFormat.JPEG, 80, output)) {
                            output.toByteArray()
                        } else {
                            null
                        }
                    }
                } finally {
                    if (thumbnail !== frame) thumbnail.recycle()
                }
            } finally {
                frame.recycle()
            }
        } finally {
            retriever.release()
        }
    }

    fun contentUri(path: String): String {
        val file = File(path).canonicalFile
        require(file.parentFile == exportDir.canonicalFile && file.isFile) {
            "The edited video is unavailable."
        }

        return FileProvider.getUriForFile(
            context,
            "${context.packageName}.status_editor_files",
            file
        ).toString()
    }

    private fun clearExport(): MethodChannel.Result? {
        val result = pendingResult
        pendingResult = null
        pendingOutput = null
        transformer = null
        return result
    }

    private fun cancelExport(code: String, message: String?) {
        val activeTransformer = transformer
        val output = pendingOutput
        val result = clearExport()

        try {
            activeTransformer?.cancel()
        } finally {
            output?.delete()
            result?.error(code, message, null)
        }
    }

    fun dispose() {
        cancelExport("EXPORT_CANCELLED", "The video editor was closed.")
    }
}