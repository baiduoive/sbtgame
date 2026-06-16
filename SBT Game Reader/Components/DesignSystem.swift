import SwiftUI

enum SBT {
    static let red = Color(red: 232 / 255, green: 16 / 255, blue: 23 / 255)
    static let deepRed = Color(red: 185 / 255, green: 5 / 255, blue: 16 / 255)
    static let blue = Color(red: 5 / 255, green: 70 / 255, blue: 185 / 255)
    static let ink = Color(red: 9 / 255, green: 13 / 255, blue: 22 / 255)
    static let muted = Color(red: 99 / 255, green: 104 / 255, blue: 116 / 255)
    static let soft = Color(red: 247 / 255, green: 248 / 255, blue: 250 / 255)
    static let line = Color(red: 226 / 255, green: 229 / 255, blue: 235 / 255)
    static let grass = Color(red: 33 / 255, green: 151 / 255, blue: 61 / 255)
}

struct SBTLogo: View {
    var compact = false

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: compact ? 9 : 14, style: .continuous)
                .fill(LinearGradient(colors: [SBT.red, SBT.deepRed], startPoint: .topLeading, endPoint: .bottomTrailing))
            VStack(spacing: compact ? -2 : -4) {
                Image(systemName: "crown.fill")
                    .font(.system(size: compact ? 9 : 13, weight: .black))
                    .foregroundStyle(.white)
                Text("SBT")
                    .font(.system(size: compact ? 18 : 29, weight: .black, design: .rounded))
                    .foregroundStyle(.white)
            }
        }
        .frame(width: compact ? 42 : 64, height: compact ? 42 : 64)
        .shadow(color: SBT.red.opacity(0.22), radius: 10, y: 5)
    }
}

struct ScreenHeader: View {
    let title: String
    var subtitle: String?
    var trailing: AnyView?

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            SBTLogo(compact: true)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 22, weight: .black, design: .rounded))
                    .foregroundStyle(SBT.ink)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                if let subtitle {
                    Text(subtitle)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(SBT.muted)
                }
            }
            Spacer()
            trailing
        }
    }
}

struct PrimaryButton: View {
    let title: String
    var icon = "arrow.right"
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 9) {
                Text(title)
                Image(systemName: icon)
            }
            .font(.headline.weight(.black))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 54)
            .background(LinearGradient(colors: [SBT.red, SBT.deepRed], startPoint: .leading, endPoint: .trailing))
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

struct SectionTitle: View {
    let title: String
    var subtitle: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title.uppercased())
                .font(.caption.weight(.black))
                .foregroundStyle(SBT.ink)
            if let subtitle {
                Text(subtitle)
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(SBT.muted)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct MeterCard: View {
    let meter: SBTReadGauge

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(meter.title)
                .font(.caption.weight(.bold))
                .foregroundStyle(SBT.ink)
                .lineLimit(1)
                .minimumScaleFactor(0.72)
            Text("\(meter.value)%")
                .font(.system(size: 22, weight: .black, design: .rounded))
                .foregroundStyle(SBT.ink)
            ProgressView(value: Double(meter.value), total: 100)
                .tint(meter.tint.color)
                .scaleEffect(x: 1, y: 1.8, anchor: .center)
        }
        .padding(12)
        .frame(maxWidth: .infinity, minHeight: 92, alignment: .leading)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 8).stroke(SBT.line, lineWidth: 1))
    }
}

struct EmptyBackButton: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Button(action: { dismiss() }) {
            Image(systemName: "chevron.left")
                .font(.headline.weight(.bold))
                .foregroundStyle(SBT.ink)
                .frame(width: 36, height: 36)
        }
        .buttonStyle(.plain)
    }
}

struct CapsuleTab: View {
    let title: String
    let isSelected: Bool

    var body: some View {
        Text(title)
            .font(.caption.weight(.black))
            .foregroundStyle(isSelected ? SBT.red : SBT.ink)
            .padding(.vertical, 9)
            .overlay(alignment: .bottom) {
                Rectangle()
                    .fill(isSelected ? SBT.red : .clear)
                    .frame(height: 2)
            }
    }
}
