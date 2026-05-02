#!/usr/bin/env swift
//
//  generate-app-icon.swift
//
//  Genera el app icon Meridian como un PNG cuadrado. Composicion (replica
//  el HTML `Meridian iOS.html` -> `.app-icon`):
//
//      1. Fondo `ink` (#0B2A3A).
//      2. Textura de rayas a 125° con `bone` al 4 % (`TravelStripes`).
//      3. Glifo "T" centrado en `bone`. Si Bricolage Grotesque Medium esta
//         instalado en el sistema lo usa; si no, cae a SF Pro Display
//         con peso medium. La spec usa Bricolage; cuando se añadan las TTF
//         al proyecto, instalarlas en el sistema y re-ejecutar este script.
//      4. Punto ember circular en la esquina inferior derecha (10 % del lado,
//         margen 14 %). Apple le aplica luego el squircle iOS.
//
//  Uso:
//      swift tools/generate-app-icon.swift                   # 1024x1024 -> AppIcon.png
//      swift tools/generate-app-icon.swift 1024 ruta.png     # tamaño + ruta custom
//

import AppKit
import CoreGraphics
import CoreText
import Foundation

// ── CLI ────────────────────────────────────────────────────────────
let args = CommandLine.arguments
let size: Int = args.count > 1 ? (Int(args[1]) ?? 1024) : 1024
let outputPath: String = args.count > 2 ? args[2] : "AppIcon.png"

let sz = CGFloat(size)
let canvas = CGRect(x: 0, y: 0, width: sz, height: sz)

// ── Paleta Meridian ───────────────────────────────────────────────
let inkColor    = CGColor(srgbRed: 0x0B/255, green: 0x2A/255, blue: 0x3A/255, alpha: 1)
let emberColor  = CGColor(srgbRed: 0xF2/255, green: 0x6B/255, blue: 0x4E/255, alpha: 1)
let boneColor   = CGColor(srgbRed: 0xF4/255, green: 0xEF/255, blue: 0xE7/255, alpha: 1)
let stripesRGBA = CGColor(srgbRed: 0xF4/255, green: 0xEF/255, blue: 0xE7/255, alpha: 0.04)

// ── Bitmap ─────────────────────────────────────────────────────────
let bitmap = NSBitmapImageRep(
    bitmapDataPlanes: nil,
    pixelsWide: size, pixelsHigh: size,
    bitsPerSample: 8, samplesPerPixel: 4,
    hasAlpha: true, isPlanar: false,
    colorSpaceName: .deviceRGB,
    bytesPerRow: 0, bitsPerPixel: 32
)!

NSGraphicsContext.saveGraphicsState()
defer { NSGraphicsContext.restoreGraphicsState() }
let nsCtx = NSGraphicsContext(bitmapImageRep: bitmap)!
NSGraphicsContext.current = nsCtx
let ctx = nsCtx.cgContext

// 1 ── Fondo ink
ctx.setFillColor(inkColor)
ctx.fill(canvas)

// 2 ── Stripes 125° (escaladas a partir de la spec base 180pt)
do {
    let scale = sz / 180.0
    let spacing: CGFloat = 15 * scale
    let thickness: CGFloat = 1 * scale

    ctx.saveGState()
    ctx.translateBy(x: sz / 2, y: sz / 2)
    ctx.rotate(by: 125 * .pi / 180)
    let extent = sz * 2
    ctx.translateBy(x: -extent / 2, y: -extent / 2)

    ctx.setFillColor(stripesRGBA)
    var x: CGFloat = 0
    while x < extent {
        ctx.fill(CGRect(x: x, y: 0, width: thickness, height: extent))
        x += spacing
    }
    ctx.restoreGState()
}

// 3 ── Glifo "T" centrado
do {
    // Bricolage Medium si esta disponible; si no, SF Pro Display Medium.
    let fontSize: CGFloat = sz * 0.60      // 60% del lado, como en la spec
    let bricolage = NSFont(name: "BricolageGrotesque-Medium", size: fontSize)
    let font = bricolage ?? NSFont.systemFont(ofSize: fontSize, weight: .medium)
    if bricolage == nil {
        FileHandle.standardError.write(Data(
            "warning: BricolageGrotesque-Medium no esta instalada — usando SF como fallback. Instala las TTF y re-ejecuta para el look Meridian fiel.\n".utf8
        ))
    }

    let paragraph = NSMutableParagraphStyle()
    paragraph.alignment = .center

    let attrs: [NSAttributedString.Key: Any] = [
        .font: font,
        .foregroundColor: NSColor(cgColor: boneColor)!,
        .kern: -fontSize * 0.04,           // -0.04em (la spec)
        .paragraphStyle: paragraph
    ]
    let str = NSAttributedString(string: "T", attributes: attrs)
    let measured = str.boundingRect(
        with: NSSize(width: sz, height: sz),
        options: [.usesLineFragmentOrigin, .usesFontLeading]
    )

    // Centrado optico: el cuadrado ascendente de la "T" pesa arriba, asi que
    // lo bajamos un pelin (~3 % del lado) para que perciba el centro.
    let textRect = CGRect(
        x: (sz - measured.width) / 2,
        y: (sz - measured.height) / 2 - sz * 0.03,
        width: measured.width,
        height: measured.height
    )
    str.draw(in: textRect)
}

// 4 ── Dot ember bottom-right (10% lado, 14% margen)
do {
    let dotSize = sz * 0.10
    let dotMargin = sz * 0.14
    // En el contexto sin flip de NSBitmapImageRep, y=0 es bottom.
    let dotRect = CGRect(
        x: sz - dotMargin - dotSize,
        y: dotMargin,
        width: dotSize,
        height: dotSize
    )
    ctx.setFillColor(emberColor)
    ctx.fillEllipse(in: dotRect)
}

// ── Escribir PNG ───────────────────────────────────────────────────
guard let pngData = bitmap.representation(using: .png, properties: [:]) else {
    FileHandle.standardError.write(Data("error: no se pudo serializar a PNG\n".utf8))
    exit(1)
}
let outURL = URL(fileURLWithPath: outputPath)
try pngData.write(to: outURL)
print("Generado: \(size)x\(size) -> \(outURL.path)")
