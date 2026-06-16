import SwiftUI

struct FieldDiagramView: View {
    var compact = false
    var showPress = true

    private let redPoints: [CGPoint] = [
        CGPoint(x: 0.22, y: 0.30), CGPoint(x: 0.38, y: 0.24), CGPoint(x: 0.35, y: 0.52),
        CGPoint(x: 0.55, y: 0.36), CGPoint(x: 0.69, y: 0.58)
    ]
    private let bluePoints: [CGPoint] = [
        CGPoint(x: 0.74, y: 0.28), CGPoint(x: 0.82, y: 0.52), CGPoint(x: 0.60, y: 0.72),
        CGPoint(x: 0.42, y: 0.66)
    ]

    var body: some View {
        Canvas { context, size in
            let field = CGRect(origin: .zero, size: size)
            context.fill(Path(roundedRect: field, cornerRadius: 10), with: .color(SBT.grass.opacity(0.88)))

            var markings = Path()
            markings.addRect(field.insetBy(dx: 10, dy: 10))
            markings.move(to: CGPoint(x: size.width / 2, y: 10))
            markings.addLine(to: CGPoint(x: size.width / 2, y: size.height - 10))
            markings.addEllipse(in: CGRect(x: size.width / 2 - 24, y: size.height / 2 - 24, width: 48, height: 48))
            context.stroke(markings, with: .color(.white.opacity(0.72)), lineWidth: 1.4)

            drawPoints(redPoints, color: SBT.red, context: &context, size: size)
            drawPoints(bluePoints, color: SBT.blue, context: &context, size: size)

            if showPress {
                drawArrow(from: CGPoint(x: 0.22, y: 0.30), to: CGPoint(x: 0.43, y: 0.37), color: SBT.red, context: &context, size: size)
                drawArrow(from: CGPoint(x: 0.38, y: 0.24), to: CGPoint(x: 0.61, y: 0.30), color: SBT.red, context: &context, size: size)
                drawArrow(from: CGPoint(x: 0.82, y: 0.52), to: CGPoint(x: 0.63, y: 0.70), color: SBT.blue, context: &context, size: size)
            }
        }
        .frame(height: compact ? 116 : 168)
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.white.opacity(0.4), lineWidth: 1))
    }

    private func drawPoints(_ points: [CGPoint], color: Color, context: inout GraphicsContext, size: CGSize) {
        for point in points {
            let center = CGPoint(x: point.x * size.width, y: point.y * size.height)
            let rect = CGRect(x: center.x - 6, y: center.y - 6, width: 12, height: 12)
            context.fill(Path(ellipseIn: rect), with: .color(color))
            context.stroke(Path(ellipseIn: rect.insetBy(dx: -2, dy: -2)), with: .color(.white), lineWidth: 1)
        }
    }

    private func drawArrow(from: CGPoint, to: CGPoint, color: Color, context: inout GraphicsContext, size: CGSize) {
        let start = CGPoint(x: from.x * size.width, y: from.y * size.height)
        let end = CGPoint(x: to.x * size.width, y: to.y * size.height)
        var path = Path()
        path.move(to: start)
        path.addQuadCurve(to: end, control: CGPoint(x: (start.x + end.x) / 2, y: min(start.y, end.y) - 24))
        context.stroke(path, with: .color(color.opacity(0.9)), style: StrokeStyle(lineWidth: 2.2, lineCap: .round, dash: [5, 4]))
        context.fill(Path(ellipseIn: CGRect(x: end.x - 3, y: end.y - 3, width: 6, height: 6)), with: .color(color))
    }
}
