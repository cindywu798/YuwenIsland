import SwiftUI

extension Color {
    init(hex: UInt, alpha: Double = 1.0) {
        let r = Double((hex >> 16) & 0xFF) / 255.0
        let g = Double((hex >> 8) & 0xFF) / 255.0
        let b = Double(hex & 0xFF) / 255.0
        self.init(.sRGB, red: r, green: g, blue: b, opacity: alpha)
    }
}

/// 清新国风童趣色彩与排版规范（宣纸暖白 × 竹青 × 丹朱 × 琉璃琥珀 × 徽墨）
enum YuwenTheme {
    static let paperCanvas = Color(hex: 0xFAF6EE)
    static let paperWarm = Color(hex: 0xF3ECDD)
    static let card = Color.white
    static let border = Color(hex: 0xE6DEC8)
    static let inkPrimary = Color(hex: 0x1F2933)
    static let inkSecondary = Color(hex: 0x616E7C)

    static let bamboo = Color(hex: 0x2E9E6B)
    static let bambooDeep = Color(hex: 0x1F754E)
    static let vermilion = Color(hex: 0xC94A4A)
    static let vermilionDeep = Color(hex: 0x992E2E)
    static let apricot = Color(hex: 0xE86F3A)
    static let apricotDeep = Color(hex: 0xBE4D1E)
    static let celadon = Color(hex: 0x2D8CB8)
    static let celadonDeep = Color(hex: 0x1D668A)
    static let amber = Color(hex: 0xD48A1E)
    static let amberDeep = Color(hex: 0xA4650E)
    static let wisteria = Color(hex: 0x7D5BA6)
    static let wisteriaDeep = Color(hex: 0x5B3D82)
    static let gold = Color(hex: 0xF5B700)
}

/// 温润立体触感按钮（适配小朋友手指点击反馈）
struct ChunkySealButtonStyle: ButtonStyle {
    let fill: Color
    let shadow: Color
    var foreground: Color = .white
    var cornerRadius: CGFloat = 18
    var depth: CGFloat = 5

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 16, weight: .bold, design: .rounded))
            .foregroundColor(foreground)
            .padding(.vertical, 13)
            .padding(.horizontal, 18)
            .background(
                ZStack {
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .fill(shadow)
                        .offset(y: configuration.isPressed ? 1 : depth)
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .fill(fill)
                        .offset(y: configuration.isPressed ? depth - 1 : 0)
                }
            )
            .padding(.bottom, depth)
            .animation(.easeOut(duration: 0.1), value: configuration.isPressed)
    }
}

/// 宣纸质感圆角卡片修饰器
struct PaperCardModifier: ViewModifier {
    var cornerRadius: CGFloat = 22
    var padding: CGFloat = 16
    var fill: Color = YuwenTheme.card

    func body(content: Content) -> some View {
        content
            .padding(padding)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(fill)
                    .overlay(
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .stroke(YuwenTheme.border, lineWidth: 1.4)
                    )
                    .shadow(color: Color(hex: 0x5B4B32).opacity(0.06), radius: 10, x: 0, y: 4)
            )
    }
}

extension View {
    func paperCard(cornerRadius: CGFloat = 22, padding: CGFloat = 16, fill: Color = YuwenTheme.card) -> some View {
        modifier(PaperCardModifier(cornerRadius: cornerRadius, padding: padding, fill: fill))
    }
}

/// 小巧国风朱红/竹青印章标签
struct SealTagView: View {
    let text: String
    var color: Color = YuwenTheme.vermilion

    var body: some View {
        Text(text)
            .font(.system(size: 11, weight: .bold, design: .rounded))
            .foregroundColor(color)
            .padding(.horizontal, 9)
            .padding(.vertical, 4)
            .background(
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(color.opacity(0.11))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .stroke(color.opacity(0.35), lineWidth: 1)
                    )
            )
    }
}

/// 宣纸微暖底纹与淡青远山背景
struct PaperBackgroundView: View {
    var accentHex: UInt = 0x2E9E6B

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(hex: accentHex).opacity(0.08),
                    YuwenTheme.paperCanvas,
                    YuwenTheme.paperWarm.opacity(0.6)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            // 顶部极淡国风山峦剪影
            VStack {
                ZStack(alignment: .topTrailing) {
                    Circle()
                        .fill(Color(hex: accentHex).opacity(0.06))
                        .frame(width: 240, height: 240)
                        .offset(x: 90, y: -90)
                    Circle()
                        .fill(YuwenTheme.amber.opacity(0.05))
                        .frame(width: 170, height: 170)
                        .offset(x: -140, y: -60)
                }
                Spacer()
            }
            .ignoresSafeArea()
        }
    }
}
