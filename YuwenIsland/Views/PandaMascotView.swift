import SwiftUI

enum PandaMood {
    case idle
    case happy
    case thinking
    case cheering
    case writing
}

/// 纯原生 SwiftUI 矢量手绘国风小熊猫「墨墨」（支持 5 阶成长光环与 6 件实时国风装扮）
struct PandaMascotView: View {
    let stage: PandaStage
    let headAccessory: PandaAccessory
    let neckAccessory: PandaAccessory
    var mood: PandaMood = .idle
    var size: CGFloat = 128

    @State private var isFloating = false

    var body: some View {
        ZStack {
            // 成长光环宣纸圆轮
            Circle()
                .fill(
                    RadialGradient(
                        colors: [Color(hex: stage.auraHex), Color(hex: stage.auraHex).opacity(0.25)],
                        center: .center,
                        startRadius: size * 0.1,
                        endRadius: size * 0.5
                    )
                )
                .frame(width: size * 0.96, height: size * 0.96)
                .overlay(
                    Circle()
                        .stroke(YuwenTheme.border, style: StrokeStyle(lineWidth: 1.5, dash: [5, 4]))
                        .frame(width: size * 0.96, height: size * 0.96)
                )

            // 高阶星光点缀
            if stage.rawValue >= 2 {
                Image(systemName: "sparkle")
                    .font(.system(size: size * 0.12, weight: .bold))
                    .foregroundColor(YuwenTheme.gold)
                    .offset(x: -size * 0.37, y: -size * 0.30)
                Image(systemName: "leaf.fill")
                    .font(.system(size: size * 0.11, weight: .bold))
                    .foregroundColor(YuwenTheme.bamboo)
                    .offset(x: size * 0.37, y: -size * 0.25)
            }

            // 祥云文墨披风（位于身体后方）
            if neckAccessory == .cloudCape {
                cloudCapeLayer
            }

            // 熊猫主体
            VStack(spacing: 0) {
                pandaHeadLayer
                pandaBodyLayer
                    .offset(y: -size * 0.08)
            }
            .offset(y: isFloating ? -size * 0.025 : size * 0.015)

            // 颈部/佩饰层（位于胸前）
            if neckAccessory == .redKnot {
                redKnotLayer
                    .offset(y: size * 0.14 + (isFloating ? -size * 0.025 : size * 0.015))
            } else if neckAccessory == .brushPouch {
                brushPouchLayer
                    .offset(x: size * 0.16, y: size * 0.18 + (isFloating ? -size * 0.025 : size * 0.015))
            }

            // 头部国风装扮层
            headAccessoryLayer
                .offset(y: isFloating ? -size * 0.025 : size * 0.015)
        }
        .frame(width: size, height: size)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.8).repeatForever(autoreverses: true)) {
                isFloating = true
            }
        }
    }

    // MARK: - 头部绘制

    private var pandaHeadLayer: some View {
        ZStack {
            // 双圆墨耳
            HStack(spacing: size * 0.32) {
                Circle()
                    .fill(Color(hex: 0x262C34))
                    .frame(width: size * 0.20, height: size * 0.20)
                Circle()
                    .fill(Color(hex: 0x262C34))
                    .frame(width: size * 0.20, height: size * 0.20)
            }
            .offset(y: -size * 0.21)

            // 软糯白脸蛋
            Ellipse()
                .fill(Color(hex: 0xFFFDF9))
                .frame(width: size * 0.56, height: size * 0.47)
                .overlay(
                    Ellipse()
                        .stroke(Color(hex: 0x262C34), lineWidth: max(1.6, size * 0.018))
                )

            // 经典黑眼圈 + 灵动眸子
            HStack(spacing: size * 0.11) {
                eyePatch(isLeft: true)
                eyePatch(isLeft: false)
            }
            .offset(y: -size * 0.01)

            // 粉嫩腮红
            HStack(spacing: size * 0.29) {
                Ellipse()
                    .fill(Color(hex: 0xFF9AA2).opacity(0.65))
                    .frame(width: size * 0.09, height: size * 0.05)
                Ellipse()
                    .fill(Color(hex: 0xFF9AA2).opacity(0.65))
                    .frame(width: size * 0.09, height: size * 0.05)
            }
            .offset(y: size * 0.085)

            // 小黑鼻与微笑嘴
            VStack(spacing: size * 0.015) {
                Ellipse()
                    .fill(Color(hex: 0x262C34))
                    .frame(width: size * 0.075, height: size * 0.048)
                mouthShape
            }
            .offset(y: size * 0.09)
        }
    }

    private func eyePatch(isLeft: Bool) -> some View {
        ZStack {
            Ellipse()
                .fill(Color(hex: 0x262C34))
                .frame(width: size * 0.155, height: size * 0.125)
                .rotationEffect(.degrees(isLeft ? -16 : 16))

            if mood == .happy || mood == .cheering {
                // 弯弯笑眼
                Path { path in
                    let w = size * 0.065
                    let h = size * 0.032
                    path.move(to: CGPoint(x: 0, y: h))
                    path.addQuadCurve(to: CGPoint(x: w, y: h), control: CGPoint(x: w * 0.5, y: -h * 0.4))
                }
                .stroke(Color.white, style: StrokeStyle(lineWidth: max(1.8, size * 0.02), lineCap: .round))
                .frame(width: size * 0.065, height: size * 0.035)
            } else {
                // 圆亮星眸
                Circle()
                    .fill(Color.white)
                    .frame(width: size * 0.055, height: size * 0.055)
                    .offset(x: isLeft ? size * 0.01 : -size * 0.01, y: mood == .thinking ? -size * 0.012 : 0)
                Circle()
                    .fill(Color(hex: 0x1A2028))
                    .frame(width: size * 0.028, height: size * 0.028)
                    .offset(x: isLeft ? size * 0.015 : -size * 0.015, y: mood == .thinking ? -size * 0.015 : 0)
                Circle()
                    .fill(Color.white)
                    .frame(width: size * 0.016, height: size * 0.016)
                    .offset(x: isLeft ? size * 0.005 : -size * 0.005, y: -size * 0.012)
            }
        }
    }

    private var mouthShape: some View {
        Group {
            if mood == .cheering {
                Capsule()
                    .fill(Color(hex: 0xE56B6F))
                    .frame(width: size * 0.085, height: size * 0.055)
                    .overlay(
                        Capsule().stroke(Color(hex: 0x262C34), lineWidth: max(1.2, size * 0.012))
                    )
            } else if mood == .thinking {
                Circle()
                    .stroke(Color(hex: 0x262C34), lineWidth: max(1.4, size * 0.014))
                    .frame(width: size * 0.045, height: size * 0.045)
            } else {
                Path { path in
                    let w = size * 0.11
                    let h = size * 0.042
                    path.move(to: CGPoint(x: 0, y: 0))
                    path.addQuadCurve(to: CGPoint(x: w * 0.5, y: h * 0.2), control: CGPoint(x: w * 0.25, y: h))
                    path.addQuadCurve(to: CGPoint(x: w, y: 0), control: CGPoint(x: w * 0.75, y: h))
                }
                .stroke(Color(hex: 0x262C34), style: StrokeStyle(lineWidth: max(1.4, size * 0.014), lineCap: .round))
                .frame(width: size * 0.11, height: size * 0.042)
            }
        }
    }

    // MARK: - 身体与小竹叶

    private var pandaBodyLayer: some View {
        ZStack {
            // 黑色圆肩与手臂
            HStack(spacing: size * 0.23) {
                Capsule()
                    .fill(Color(hex: 0x262C34))
                    .frame(width: size * 0.14, height: size * 0.24)
                    .rotationEffect(.degrees(mood == .cheering ? 38 : 22))
                Capsule()
                    .fill(Color(hex: 0x262C34))
                    .frame(width: size * 0.14, height: size * 0.24)
                    .rotationEffect(.degrees(mood == .cheering ? -38 : -22))
            }
            .offset(y: -size * 0.02)

            // 白胖肚肚
            Ellipse()
                .fill(Color(hex: 0xFFFDF9))
                .frame(width: size * 0.42, height: size * 0.30)
                .overlay(
                    Ellipse()
                        .stroke(Color(hex: 0x262C34), lineWidth: max(1.6, size * 0.016))
                )

            // 怀中翠绿竹枝或毛笔
            if mood == .writing {
                Image(systemName: "paintbrush.pointed.fill")
                    .font(.system(size: size * 0.15, weight: .bold))
                    .foregroundColor(YuwenTheme.vermilion)
                    .rotationEffect(.degrees(-25))
                    .offset(x: size * 0.22, y: -size * 0.04)
            } else {
                Image(systemName: "leaf.fill")
                    .font(.system(size: size * 0.13, weight: .bold))
                    .foregroundColor(YuwenTheme.bamboo)
                    .rotationEffect(.degrees(20))
                    .offset(x: -size * 0.21, y: size * 0.02)
            }
        }
    }

    // MARK: - 国风装扮矢量绘制

    private var cloudCapeLayer: some View {
        Path { path in
            let w = size * 0.66
            let h = size * 0.34
            path.move(to: CGPoint(x: w * 0.24, y: 0))
            path.addLine(to: CGPoint(x: w * 0.76, y: 0))
            path.addQuadCurve(to: CGPoint(x: w, y: h), control: CGPoint(x: w * 0.96, y: h * 0.55))
            path.addQuadCurve(to: CGPoint(x: 0, y: h), control: CGPoint(x: w * 0.5, y: h * 1.12))
            path.addQuadCurve(to: CGPoint(x: w * 0.24, y: 0), control: CGPoint(x: w * 0.04, y: h * 0.55))
        }
        .fill(
            LinearGradient(
                colors: [YuwenTheme.celadon, YuwenTheme.wisteria],
                startPoint: .top,
                endPoint: .bottom
            )
        )
        .overlay(
            Path { path in
                let w = size * 0.66
                let h = size * 0.34
                path.move(to: CGPoint(x: w * 0.14, y: h * 0.85))
                path.addQuadCurve(to: CGPoint(x: w * 0.86, y: h * 0.85), control: CGPoint(x: w * 0.5, y: h * 1.02))
            }
            .stroke(YuwenTheme.gold, lineWidth: max(1.5, size * 0.018))
        )
        .frame(width: size * 0.66, height: size * 0.34)
        .offset(y: size * 0.21)
    }

    private var redKnotLayer: some View {
        VStack(spacing: 1) {
            RoundedRectangle(cornerRadius: 3)
                .fill(YuwenTheme.vermilion)
                .frame(width: size * 0.11, height: size * 0.11)
                .rotationEffect(.degrees(45))
                .overlay(
                    RoundedRectangle(cornerRadius: 2)
                        .stroke(YuwenTheme.gold, lineWidth: max(1.2, size * 0.012))
                        .frame(width: size * 0.065, height: size * 0.065)
                        .rotationEffect(.degrees(45))
                )
            HStack(spacing: size * 0.025) {
                Capsule().fill(YuwenTheme.vermilion).frame(width: max(2, size * 0.022), height: size * 0.075)
                Capsule().fill(YuwenTheme.vermilion).frame(width: max(2, size * 0.022), height: size * 0.075)
            }
        }
    }

    private var brushPouchLayer: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.04, style: .continuous)
                .fill(YuwenTheme.bamboo)
                .frame(width: size * 0.14, height: size * 0.16)
                .overlay(
                    RoundedRectangle(cornerRadius: size * 0.04, style: .continuous)
                        .stroke(YuwenTheme.bambooDeep, lineWidth: 1.5)
                )
            Image(systemName: "pencil.tip")
                .font(.system(size: size * 0.08, weight: .bold))
                .foregroundColor(YuwenTheme.gold)
                .offset(y: -size * 0.06)
        }
    }

    @ViewBuilder
    private var headAccessoryLayer: some View {
        switch headAccessory {
        case .roundGlasses:
            HStack(spacing: size * 0.05) {
                Circle()
                    .stroke(YuwenTheme.amberDeep, lineWidth: max(1.8, size * 0.022))
                    .frame(width: size * 0.18, height: size * 0.18)
                Rectangle()
                    .fill(YuwenTheme.amberDeep)
                    .frame(width: size * 0.05, height: max(1.6, size * 0.018))
                Circle()
                    .stroke(YuwenTheme.amberDeep, lineWidth: max(1.8, size * 0.022))
                    .frame(width: size * 0.18, height: size * 0.18)
            }
            .offset(y: -size * 0.12)

        case .bambooHat:
            ZStack {
                Path { path in
                    let w = size * 0.72
                    let h = size * 0.22
                    path.move(to: CGPoint(x: w * 0.5, y: 0))
                    path.addLine(to: CGPoint(x: w, y: h))
                    path.addQuadCurve(to: CGPoint(x: 0, y: h), control: CGPoint(x: w * 0.5, y: h * 0.76))
                    path.closeSubpath()
                }
                .fill(
                    LinearGradient(
                        colors: [Color(hex: 0xD9B56F), Color(hex: 0xB88B44)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .overlay(
                    Path { path in
                        let w = size * 0.72
                        let h = size * 0.22
                        path.move(to: CGPoint(x: w * 0.5, y: 0))
                        path.addLine(to: CGPoint(x: w, y: h))
                        path.addQuadCurve(to: CGPoint(x: 0, y: h), control: CGPoint(x: w * 0.5, y: h * 0.76))
                        path.closeSubpath()
                    }
                    .stroke(Color(hex: 0x8A6228), lineWidth: 1.5)
                )
                .frame(width: size * 0.72, height: size * 0.22)

                Circle()
                    .fill(YuwenTheme.bamboo)
                    .frame(width: size * 0.07, height: size * 0.07)
                    .offset(y: -size * 0.09)
            }
            .offset(y: -size * 0.37)

        case .scholarCrown:
            ZStack {
                Path { path in
                    let w = size * 0.36
                    let h = size * 0.17
                    path.move(to: CGPoint(x: w * 0.12, y: h))
                    path.addLine(to: CGPoint(x: 0, y: h * 0.25))
                    path.addLine(to: CGPoint(x: w * 0.28, y: h * 0.58))
                    path.addLine(to: CGPoint(x: w * 0.5, y: 0))
                    path.addLine(to: CGPoint(x: w * 0.72, y: h * 0.58))
                    path.addLine(to: CGPoint(x: w, y: h * 0.25))
                    path.addLine(to: CGPoint(x: w * 0.88, y: h))
                    path.closeSubpath()
                }
                .fill(
                    LinearGradient(
                        colors: [Color(hex: 0xFFE066), YuwenTheme.amber],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .overlay(
                    Circle()
                        .fill(YuwenTheme.vermilion)
                        .frame(width: size * 0.06, height: size * 0.06)
                        .offset(y: size * 0.03)
                )
                .frame(width: size * 0.36, height: size * 0.17)
            }
            .offset(y: -size * 0.38)

        default:
            EmptyView()
        }
    }
}
