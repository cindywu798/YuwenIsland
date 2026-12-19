# 文墨岛 · 小学语文大冒险 (YuwenIsland)

一款使用纯原生 **SwiftUI** 开发的面向小学 1–6 年级（同步中国 2022 义务教育语文新课标 / 统编版）的清新国风游戏化语文学习 iOS App（零第三方依赖，支持 iPhone 与 iPad，iOS 16.0+，完全离线可用，已配齐 **Xcode Cloud / TestFlight** 归档配置与 Apple 隐私清单）。

- **显示名称**: `文墨岛`
- **Bundle Identifier**: `com.cindy.YuwenIsland`
- **Apple Team ID**: `G52H23284U`
- **目标设备**: iPhone & iPad (`iOS 16.0+`)
- **主入口**: `YuwenIsland.xcodeproj`（Scheme: `YuwenIsland`）

## 核心亮点

- **全小学 1–6 年级 24 单元 · 72 关国风岛屿冒险**：
  - **一年级（竹韵拼音岛）**：拼音声韵标调与整体认读、象形字源与笔顺规则、量词反义词叠词、启蒙童诗与标点。
  - **二年级（杏花识字岛）**：形声偏旁表义与部首查字、形近/同音双胞胎辨析、多音字迷宫、必背古诗与连词成句。
  - **三年级（青瓷成语岛）**：寓言成语典故、近反义词与 AABC/AABB 叠词、比喻拟人排比修辞、三年级秋韵微阅读。
  - **四年级（琥珀诗画岛）**：病句小医生八大病因、关联词桥梁、边塞山水古诗、说明方法与科普微阅读。
  - **五年级（紫藤词林岛）**：高年级高频难点多音字、四大名著与古白话、小学小古文启蒙（《自相矛盾》《杨氏之子》《古人谈读书》）、爱国名篇精读。
  - **六年级（丹青文宗岛）**：小升初易错成语字形、反问转述与分号综合修辞、托物言志与诗词飞花令、《伯牙鼓琴》《学弈》《两小儿辩日》思辨阅读。
- **6 大国风可视化语文图解卡片**：内置拼音声调山坡卡、汉字偏旁构字拆解卡、红印宣纸古诗卷轴、四方印章成语卡、句脉病句诊室、线装微阅读书页，搭配「墨墨锦囊」提示与普通话语音读题/听解析。
- **互动田字格 / 米字格毛笔描红练字坊**：
  - 精选 1–6 年级 36 个必写高频汉字，完整附带拼音、部首、结构、标准笔顺、高频组词、例句与书写秘诀。
  - 纯原生 `SwiftUI Canvas` 速度感应毛笔笔锋模拟（慢行浑厚、快行秀逸），支持田字格/米字格切换、描红底字开关、徽墨/朱砂/竹青三色笔墨、撤销清空与打卡盖章奖励。
- **诗听乐园（古诗词阁 · 语音报听写 · 飞花令 · 错题消除营）**：
  - **必背古诗词阁**：收录 1–6 年级 24 首统编版必背古诗，支持带拼音展示、原生 `AVSpeechSynthesizer` 普通话**逐句同步高亮范读**、一键**遮字背诵**、译文赏析与背诵打卡。
  - **语音报听写**：真实模拟家长/老师报听写，慢速朗读两遍词语 + 播报造句例句，内置手写听写默写板、核对标准字形与易错点提醒，错词一键转入错题营。
  - **诗词飞花令 & 60 秒字词快答**：支持「春、月、花、山、水、风」六大飞花令与按年级 60 秒极速字词挑战。
  - **智能错题消除营**：自动收录闯关、快答与听写错题，答对立即消灭并免费恢复红心。
- **国风萌宠小熊猫「墨墨」养成与衣橱**：手绘 SwiftUI 矢量动画小熊猫，支持 5 阶成长进化（竹芽萌宝 → 文墨大儒）、鲜嫩春竹笋喂养、点击抚摸吟诵励志名言与 6 件实时可穿戴国风装扮（书生圆眼镜、青竹小斗笠、状元玉莲冠、朱红中国结、青竹毛笔袋、祥云文墨披风）。
- **五大核心素养成长档案 & 12 枚国风印章勋章**：实时追踪识字拼音、词语成语、句式修辞、诗词古文、阅读思辨五大维度，近 7 天学习柱状图、朗读语速调节与家长每日目标设置。
- **离线音频与合规配置**：内置 `AVAudioEngine` 五声音阶（宫商角徵羽）合成音效、`AVSpeechSynthesizer` 离线中文朗读、`UIKit` 震动触感；完整配置 `PrivacyInfo.xcprivacy`（`UserDefaults` `CA92.1`）、`ITSAppUsesNonExemptEncryption = false` 与 1024×1024 不透明国风 AppIcon。

## 网页交互预览

仓库内置 [`WebPreview/index.html`](WebPreview/index.html)，直接在浏览器打开即可体验 1–6 年级闯关、互动田字格描红练字、必背古诗逐句朗读与遮字背诵、语音报听写、飞花令与小熊猫「墨墨」装扮养成。

## 通过 Xcode Cloud 直出 TestFlight（无需 Mac）

1. 在 [Apple Developer Identifiers](https://developer.apple.com/account/resources/identifiers/list) 注册 App ID：`com.cindy.YuwenIsland`。
2. 在 [App Store Connect](https://appstoreconnect.apple.com) 新建 iOS App，选择上述 Bundle ID（`com.cindy.YuwenIsland`）。
3. 进入该 App 的 **Xcode Cloud** 标签页，点击 **Get Started**，授权并绑定本 GitHub 仓库（`cindywu798/YuwenIsland`）。
4. 在 Workflow 配置中确认：
   - **Scheme**: `YuwenIsland`
   - **Action**: `Archive - iOS`（Deployment Preparation 选择 **TestFlight and App Store**）
   - **Post-Actions**: 添加 **TestFlight Internal Testing**，选中内部测试组。
5. 点击 **Start Build**，等待云端 macOS 编译归档完成后，即可在 iPhone / iPad 的 **TestFlight** 中直接安装体验！

## 通过 Mac 的 Xcode 本地运行或打包

1. 克隆本仓库并用 Xcode 15+ 打开 `YuwenIsland.xcodeproj`。
2. 在 **Signing & Capabilities** 中确认你的 Apple Developer Team。
3. 选择 iPhone / iPad 模拟器运行，或选择 **Any iOS Device (arm64)** 点击 **Product → Archive** 上传 TestFlight。
