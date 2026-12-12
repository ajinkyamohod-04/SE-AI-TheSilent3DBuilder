import AppKit
import AVFoundation
import Darwin

func sampleVideo(arguments: [String]) async throws {
    guard (3...4).contains(arguments.count) else {
        throw SamplingError.message("Usage: swift scripts/sample-sketch-video.swift VIDEO NEW_OUTPUT_FOLDER [INTERVAL_SECONDS]")
    }
    let interval = arguments.count == 4 ? Double(arguments[3]) : 50
    guard let interval, interval.isFinite, interval >= 1 else {
        throw SamplingError.message("The interval must be at least one second.")
    }

    let input = URL(fileURLWithPath: arguments[1])
    let output = URL(fileURLWithPath: arguments[2], isDirectory: true)
    let files = FileManager.default
    guard files.isReadableFile(atPath: input.path) else {
        throw SamplingError.message("Cannot read the input video.")
    }

    let asset = AVURLAsset(url: input)
    let duration = try await asset.load(.duration).seconds
    let tracks = try await asset.loadTracks(withMediaType: .video)
    guard !tracks.isEmpty, duration.isFinite, duration > 0 else {
        throw SamplingError.message("The input must contain a video track and have a finite duration.")
    }
    try files.createDirectory(at: output, withIntermediateDirectories: false)

    let generator = AVAssetImageGenerator(asset: asset)
    generator.appliesPreferredTrackTransform = true
    generator.requestedTimeToleranceBefore = .zero
    generator.requestedTimeToleranceAfter = .zero
    var manifest = ["requested_seconds,actual_seconds,file"]
    var page: [(CGImage, String)] = []
    var sheet = 1
    for second in stride(from: 0.0, to: duration, by: interval) {
        let time = CMTime(seconds: second, preferredTimescale: 600)
        let (frame, actual) = try await generator.image(at: time)
        let stamp = String(format: "%.3f", locale: Locale(identifier: "en_US_POSIX"), second)
        let actualStamp = String(format: "%.3f", locale: Locale(identifier: "en_US_POSIX"), actual.seconds)
        let name = "frame-\(stamp)s.png"
        try writePNG(NSBitmapImageRep(cgImage: frame), to: output.appendingPathComponent(name))
        manifest.append("\(stamp),\(actualStamp),\(name)")
        page.append((frame, "\(stamp)s  (frame at \(actualStamp)s)"))
        if page.count == 4 {
            try writeSheet(page, number: sheet, output: output)
            page.removeAll()
            sheet += 1
        }
    }
    if !page.isEmpty {
        try writeSheet(page, number: sheet, output: output)
    }
    try (manifest.joined(separator: "\n") + "\n").write(
        to: output.appendingPathComponent("frames.csv"), atomically: true, encoding: .utf8
    )
    print("Saved \(manifest.count - 1) frames and contact sheets to \(output.path)")
}

enum SamplingError: Error {
    case message(String)
}

func writePNG(_ image: NSBitmapImageRep, to url: URL) throws {
    guard let data = image.representation(using: .png, properties: [:]) else {
        throw SamplingError.message("Could not encode \(url.lastPathComponent).")
    }
    try data.write(to: url, options: .atomic)
}

func writeSheet(_ frames: [(CGImage, String)], number: Int, output: URL) throws {
    let width = 1920
    let height = frames.count > 2 ? 1160 : 580
    guard let bitmap = NSBitmapImageRep(
        bitmapDataPlanes: nil, pixelsWide: width, pixelsHigh: height,
        bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
        colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0
    ), let context = NSGraphicsContext(bitmapImageRep: bitmap) else {
        throw SamplingError.message("Could not allocate a contact sheet.")
    }
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = context
    NSColor.black.setFill()
    NSBezierPath(rect: NSRect(x: 0, y: 0, width: width, height: height)).fill()
    for (index, item) in frames.enumerated() {
        let (image, label) = item
        let x = CGFloat((index % 2) * 960 + 8)
        let y = CGFloat(height - (index / 2 + 1) * 580)
        let scale = min(944.0 / CGFloat(image.width), 540.0 / CGFloat(image.height))
        let size = NSSize(width: CGFloat(image.width) * scale, height: CGFloat(image.height) * scale)
        let destination = NSRect(x: x + (944 - size.width) / 2, y: y + 32, width: size.width, height: size.height)
        NSImage(cgImage: image, size: size).draw(in: destination)
        (label as NSString).draw(at: NSPoint(x: x, y: y + 8), withAttributes: [
            .font: NSFont.monospacedSystemFont(ofSize: 17, weight: .medium),
            .foregroundColor: NSColor.white
        ])
    }
    NSGraphicsContext.restoreGraphicsState()
    try writePNG(bitmap, to: output.appendingPathComponent(String(format: "sheet-%03d.png", number)))
}

do {
    try await sampleVideo(arguments: CommandLine.arguments)
} catch SamplingError.message(let message) {
    FileHandle.standardError.write(Data((message + "\n").utf8))
    exit(1)
} catch {
    FileHandle.standardError.write(Data((error.localizedDescription + "\n").utf8))
    exit(1)
}
