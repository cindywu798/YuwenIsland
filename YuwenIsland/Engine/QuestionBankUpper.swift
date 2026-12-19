import Foundation

/// 小学 4–6 年级统编版语文核心题库（琥珀诗画岛 / 紫藤词林岛 / 丹青文宗岛）
enum QuestionBankUpper {

    static func questions(for topic: UnitTopic) -> [YuwenQuestion] {
        switch topic {
        case .g4SentenceClinic: return g4SentenceClinic()
        case .g4ConjunctionBridge: return g4ConjunctionBridge()
        case .g4LandscapePoetry: return g4LandscapePoetry()
        case .g4ScienceReading: return g4ScienceReading()
        case .g5PolyphonePro: return g5PolyphonePro()
        case .g5FourClassics: return g5FourClassics()
        case .g5ClassicalChinese: return g5ClassicalChinese()
        case .g5DeepReading: return g5DeepReading()
        case .g6ConfusableMaster: return g6ConfusableMaster()
        case .g6GrammarRhetoric: return g6GrammarRhetoric()
        case .g6PoetryFeihua: return g6PoetryFeihua()
        case .g6WisdomClassic: return g6WisdomClassic()
        default: return []
        }
    }

    // MARK: - 四年级：琥珀诗画岛

    private static func g4SentenceClinic() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade4, topic: .g4SentenceClinic, badge: "病句诊疗",
                prompt: "“通过这次语文朗诵比赛，使我更加自信了。”这个病句的病因是什么？",
                speechText: "通过这次语文朗诵比赛，使我更加自信了，病因是什么？",
                options: ["缺少主语（删去“通过”或“使”）", "词序颠倒", "前后矛盾", "用词重复"],
                correctAnswer: "缺少主语（删去“通过”或“使”）",
                hint: "“通过……使……”同时出现，把主语“我”藏起来啦！",
                explanation: "介词“通过”与动词“使”连用造成主语残缺，删掉其中一个即可。",
                visualAid: .sentenceClinic(tag: "病句小医生", sentence: "通过这次语文朗诵比赛，使我更加自信了。", highlight: "通过……使……")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4SentenceClinic, badge: "病句诊疗",
                prompt: "“公园里开满了五颜六色的红花。”这句话有什么毛病？",
                speechText: "公园里开满了五颜六色的红花，有什么毛病？",
                options: ["前后矛盾（“五颜六色”与“红”矛盾）", "缺少主语", "缺少谓语", "标点错误"],
                correctAnswer: "前后矛盾（“五颜六色”与“红”矛盾）",
                hint: "既然已经是五颜六色，怎么又全都是红花呢？",
                explanation: "“五颜六色”指颜色繁多，“红花”只限定红色，前后语义矛盾，应删去“五颜六色的”或将“红花”改为“鲜花”。",
                visualAid: .sentenceClinic(tag: "病句小医生", sentence: "公园里开满了五颜六色的红花。", highlight: "五颜六色 vs 红花")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4SentenceClinic, badge: "病句诊疗",
                prompt: "“我忍不住情不自禁地笑出声来。”最恰当的修改方法是？",
                speechText: "我忍不住情不自禁地笑出声来，怎么修改？",
                options: ["删去“忍不住”或“情不自禁地”", "把“笑出声来”改成“哭出来”", "在句首加上“因为”", "把“地”改成“的”"],
                correctAnswer: "删去“忍不住”或“情不自禁地”",
                hint: "“忍不住”和“情不自禁”表达的是同一个意思哦！",
                explanation: "语义重复赘余，保留其中一个即可让句子简洁精准。",
                visualAid: .sentenceClinic(tag: "病句小医生", sentence: "我忍不住情不自禁地笑出声来。", highlight: "语义重复")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4SentenceClinic, badge: "病句诊疗",
                prompt: "“秋天的田野里，到处可以听到稻穗的金黄和蛙声。”应该怎样修改？",
                speechText: "到处可以听到稻穗的金黄和蛙声，怎么修改？",
                options: ["把“听到”后改为“看到金黄的稻穗，听到欢快的蛙声”", "删去“秋天的”", "把“稻穗”改成“麦子”", "句末改感叹号"],
                correctAnswer: "把“听到”后改为“看到金黄的稻穗，听到欢快的蛙声”",
                hint: "眼睛才能“看到”金黄的稻穗，耳朵是“听”不到颜色的！",
                explanation: "典型的动宾搭配不当：“听到”不能搭配“稻穗的金黄”。",
                visualAid: .sentenceClinic(tag: "病句小医生", sentence: "到处可以听到稻穗的金黄和蛙声。", highlight: "搭配不当")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4SentenceClinic, badge: "病句诊疗",
                prompt: "“语文老师表扬了我们班几乎所有的全体同学。”病因是？",
                speechText: "几乎所有的全体同学，病因是什么？",
                options: ["前后矛盾（“几乎所有”与“全体”矛盾）", "缺少宾语", "指代不明", "分类不当"],
                correctAnswer: "前后矛盾（“几乎所有”与“全体”矛盾）",
                hint: "“几乎所有”表示绝大部分，“全体”表示百分之百，两者打架啦！",
                explanation: "应删去“几乎所有的”或“全体”，避免自相矛盾。",
                visualAid: .sentenceClinic(tag: "病句小医生", sentence: "表扬了我们班几乎所有的全体同学。", highlight: "几乎所有 vs 全体")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4SentenceClinic, badge: "病句诊疗",
                prompt: "“菜市场里有白菜、萝卜、西红柿和蔬菜。”这句话属于哪种语病？",
                speechText: "白菜、萝卜、西红柿和蔬菜，是什么语病？",
                options: ["归类不当（蔬菜包含前面三种）", "缺少主语", "词序颠倒", "关联词误用"],
                correctAnswer: "归类不当（蔬菜包含前面三种）",
                hint: "白菜、萝卜、西红柿本来就都属于“蔬菜”！",
                explanation: "大概念“蔬菜”不能和小概念并列，可改为“……等蔬菜”。",
                visualAid: .sentenceClinic(tag: "病句小医生", sentence: "菜市场里有白菜、萝卜、西红柿和蔬菜。", highlight: "归类不当")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4SentenceClinic, badge: "无病句识别",
                prompt: "下面四个句子中，**没有语病**的一句是？",
                speechText: "选出没有语病的一句",
                options: ["清晨，校园里传出同学们朗朗的读书声。", "我们要养成认真写作业和检查。", "他穿着一件蓝外套和一顶小红帽。", "阅读课外书可以增长我们的写作水平。"],
                correctAnswer: "清晨，校园里传出同学们朗朗的读书声。",
                hint: "逐一检查：养成+好习惯（缺宾语）；穿着+小红帽（搭配不当）；增长+水平（应为提高水平）。",
                explanation: "只有第一句主谓宾完整、搭配准确无误。",
                visualAid: .sentenceClinic(tag: "综合诊断", sentence: "穿外套、戴帽子；提高水平、增长见识", highlight: "精准搭配")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4SentenceClinic, badge: "语序调整",
                prompt: "“我们讨论并听取了班长关于春季研学的建议。”应该怎么改更合乎逻辑？",
                speechText: "讨论并听取了班长的建议，顺序对吗？",
                options: ["改为“听取并讨论了”", "删去“班长”", "改为“反对并听取了”", "不需要修改"],
                correctAnswer: "改为“听取并讨论了”",
                hint: "先听到建议的内容，然后大家才能展开讨论呀！",
                explanation: "动作先后逻辑语序不当，应先“听取”后“讨论”。",
                visualAid: .sentenceClinic(tag: "病句小医生", sentence: "我们讨论并听取了班长的建议。", highlight: "先听取 → 后讨论")
            )
        ]
    }

    private static func g4ConjunctionBridge() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade4, topic: .g4ConjunctionBridge, badge: "转折关系",
                prompt: "“（ ）外面下着倾盆大雨，（ ）同学们依然准时到达了学校。”填入最恰当的关联词？",
                speechText: "虽然下着大雨，但是同学们依然准时到达",
                options: ["虽然……但是……", "因为……所以……", "只要……就……", "不是……而是……"],
                correctAnswer: "虽然……但是……",
                hint: "前后意思发生了转折，用转折关联词！",
                explanation: "前句交代不利天气，后句强调依然准时，构成转折关系，选“虽然……但是……”。",
                visualAid: .sentenceClinic(tag: "关联词桥梁", sentence: "（ ）外面下着大雨，（ ）同学们依然准时到校。", highlight: "转折关系")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4ConjunctionBridge, badge: "递进关系",
                prompt: "“这座古老的石桥（ ）设计精巧，（ ）十分坚固耐用。”应填入？",
                speechText: "石桥不仅设计精巧，而且十分坚固耐用",
                options: ["不仅……而且……", "虽然……但是……", "如果……就……", "宁可……也不……"],
                correctAnswer: "不仅……而且……",
                hint: "后半句的意思比前半句更进一层！",
                explanation: "“不仅……而且……”表递进关系，强调石桥兼具美观与坚固。",
                visualAid: .sentenceClinic(tag: "关联词桥梁", sentence: "石桥（ ）设计精巧，（ ）十分坚固耐用。", highlight: "递进关系")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4ConjunctionBridge, badge: "条件关系",
                prompt: "“（ ）每天坚持积累好词佳句，写作水平（ ）会稳步提升。”应填入？",
                speechText: "只有每天坚持积累，写作水平才会稳步提升",
                options: ["只有……才……", "即使……也……", "因为……所以……", "一边……一边……"],
                correctAnswer: "只有……才……",
                hint: "前面是必要条件，后面是对应的结果，“只有”常与“才”搭配。",
                explanation: "“只有……才……”表示唯一/必要条件关系。",
                visualAid: .sentenceClinic(tag: "关联词桥梁", sentence: "（ ）每天坚持积累，写作水平（ ）会稳步提升。", highlight: "必要条件：只有…才…")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4ConjunctionBridge, badge: "假设让步",
                prompt: "“（ ）一根极细的电线，蝙蝠（ ）能灵巧地避开。”出自《夜间飞行的秘密》，应填入？",
                speechText: "即使一根极细的电线，蝙蝠也能灵巧地避开",
                options: ["即使……也……", "因为……所以……", "既然……就……", "与其……不如……"],
                correctAnswer: "即使……也……",
                hint: "先假设一个极端情况，后面依然成立，用“即使……也……”。",
                explanation: "统编版四上《夜间飞行的秘密》原句，运用假设让步关联词突出蝙蝠探路精准。",
                visualAid: .sentenceClinic(tag: "课文原句", sentence: "（ ）一根极细的电线，蝙蝠（ ）能灵巧地避开。", highlight: "假设让步")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4ConjunctionBridge, badge: "因果关系",
                prompt: "“（ ）蟋蟀慎重选择住址且自己挖掘洞穴，（ ）它的住宅堪称伟大的工程。”应填？",
                speechText: "因为蟋蟀慎重选择住址，所以住宅堪称伟大工程",
                options: ["因为……所以……", "虽然……但是……", "不管……总……", "不是……就是……"],
                correctAnswer: "因为……所以……",
                hint: "前因后果非常清楚！",
                explanation: "前句交代原因，后句得出结论，使用因果关联词“因为……所以……”。",
                visualAid: .sentenceClinic(tag: "关联词桥梁", sentence: "前因：慎重选址自挖洞穴 → 后果：堪称伟大工程", highlight: "因果关系")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4ConjunctionBridge, badge: "选择关系",
                prompt: "“周末的课外实践，我们（ ）去科技馆探索，（ ）去博物馆赏青瓷呢？”应填？",
                speechText: "我们是去科技馆，还是去博物馆呢？",
                options: ["是……还是……", "不但……而且……", "无论……都……", "之所以……是因为……"],
                correctAnswer: "是……还是……",
                hint: "在两个去处之间做选择并提出疑问！",
                explanation: "疑问句中的选择关系最常用“是……还是……”。",
                visualAid: .sentenceClinic(tag: "关联词桥梁", sentence: "科技馆 vs 博物馆 二选一发问", highlight: "选择关系")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4ConjunctionBridge, badge: "并列关系",
                prompt: "“普罗米修斯（ ）屈服于宙斯的惩罚，（ ）坚定地守护着人间的火种。”应填？",
                speechText: "不是屈服，而是坚定地守护",
                options: ["不是……而是……", "如果……就……", "只要……就……", "即使……也……"],
                correctAnswer: "不是……而是……",
                hint: "否定前面、肯定后面，构成对照并列！",
                explanation: "“不是……而是……”否定前者、肯定后者，鲜明凸显普罗米修斯的坚毅。",
                visualAid: .sentenceClinic(tag: "关联词桥梁", sentence: "（ ）屈服于惩罚，（ ）坚定守护人间火种。", highlight: "否定前、肯定后")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4ConjunctionBridge, badge: "关联纠错",
                prompt: "下面哪一句话的关联词**搭配有误**？",
                speechText: "选出关联词搭配有误的一句",
                options: ["只要明天不下雨，我们才去植物园秋游。", "只要坚持晨读，语感就会越来越好。", "无论遇到多大困难，他都不轻言放弃。", "虽然这道题有点难，但是我还是解出来了。"],
                correctAnswer: "只要明天不下雨，我们才去植物园秋游。",
                hint: "“只要”要配“就”，“只有”才配“才”哦！不能混搭！",
                explanation: "“只要……就……”与“只有……才……”是固定搭档，不可错配成“只要……才……”。",
                visualAid: .sentenceClinic(tag: "固定搭档", sentence: "只要 → 就   |   只有 → 才", highlight: "切莫混搭")
            )
        ]
    }

    private static func g4LandscapePoetry() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade4, topic: .g4LandscapePoetry, badge: "古诗哲理",
                prompt: "苏轼《题西林壁》“不识庐山真面目，只缘身在此山中”中的“缘”意为？",
                speechText: "只缘身在此山中，缘是什么意思？",
                options: ["因为", "边缘", "缘分", "沿着"],
                correctAnswer: "因为",
                hint: "只“因为”自己身处在这座山里面，所以看不清全貌。",
                explanation: "“缘”意为“因为”，这句诗成为“当局者迷，旁观者清”的千古写照。",
                visualAid: .poemScroll(title: "题西林壁", author: "宋 · 苏轼", line1: "不识庐山真面目，", line2: "只缘身在此山中。")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4LandscapePoetry, badge: "古诗字义",
                prompt: "白居易《暮江吟》“可怜九月初三夜，露似真珠月似弓”中，“可怜”的意思是？",
                speechText: "可怜九月初三夜的可怜是什么意思？",
                options: ["可爱", "值得同情", "很冷清", "可怜巴巴"],
                correctAnswer: "可爱",
                hint: "古今异义词！诗人陶醉在美丽的秋夜江景中，赞叹夜晚多么“可爱”！",
                explanation: "唐诗中“可怜”多作“可爱”解，露如珍珠、月如弯弓，画面极为柔美。",
                visualAid: .poemScroll(title: "暮江吟", author: "唐 · 白居易", line1: "可怜九月初三夜，", line2: "露似真珠月似弓。")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4LandscapePoetry, badge: "边塞名句",
                prompt: "王昌龄《出塞》：“但使龙城飞将在，______。”下一句是？",
                speechText: "但使龙城飞将在，下一句是什么？",
                options: ["不教胡马度阴山", "万里长征人未还", "古来征战几人回", "一片冰心在玉壶"],
                correctAnswer: "不教胡马度阴山",
                hint: "只要有飞将军李广坐镇，绝不让敌人的战马越过阴山！",
                explanation: "“但使龙城飞将在，不教胡马度阴山”表达了盼望良将守边、安宁家国的豪情。",
                visualAid: .poemScroll(title: "出塞", author: "唐 · 王昌龄", line1: "但使龙城飞将在，", line2: "__________。")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4LandscapePoetry, badge: "品格名句",
                prompt: "“洛阳亲友如相问，一片冰心在玉壶。”表达了诗人王昌龄怎样的品格？",
                speechText: "一片冰心在玉壶表达了怎样的品格？",
                options: ["冰清玉洁、坚守正直清白的初心", "喜欢冬天收集冰块", "擅长制作玉壶工艺品", "希望朋友早点来洛阳旅游"],
                correctAnswer: "冰清玉洁、坚守正直清白的初心",
                hint: "以晶莹的“玉壶”和澄澈的“冰心”比喻自己纯洁无瑕的内心。",
                explanation: "出自《芙蓉楼送辛渐》，以冰心玉壶自喻高洁清白、不染尘俗的操守。",
                visualAid: .poemScroll(title: "芙蓉楼送辛渐", author: "唐 · 王昌龄", line1: "洛阳亲友如相问，", line2: "一片冰心在玉壶。")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4LandscapePoetry, badge: "边塞古诗",
                prompt: "王翰《凉州词》“醉卧沙场君莫笑，古来征战几人回”中，“沙场”指的是？",
                speechText: "醉卧沙场君莫笑的沙场指的是？",
                options: ["战场", "海边沙滩", "建筑工地", "操场沙坑"],
                correctAnswer: "战场",
                hint: "古代西北边疆多沙漠戈壁，所以常称战场为“沙场”。",
                explanation: "“沙场”指战场，全诗展现出边塞将士视死如归的豪迈旷达。",
                visualAid: .poemScroll(title: "凉州词", author: "唐 · 王翰", line1: "醉卧沙场君莫笑，", line2: "古来征战几人回？")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4LandscapePoetry, badge: "古诗赏析",
                prompt: "《暮江吟》第一句“一道残阳铺水中”，诗人用“铺”而不用“照”，妙在哪里？",
                speechText: "一道残阳铺水中，用铺字妙在哪里？",
                options: ["表现夕阳贴近江面斜射、光线柔和宽广的动人质感", "说明夕阳像地毯一样很重", "表示太阳正午在头顶直射", "说明江水已经干涸了"],
                correctAnswer: "表现夕阳贴近江面斜射、光线柔和宽广的动人质感",
                hint: "黄昏太阳低悬，柔和的金红余晖轻轻平铺在水面上。",
                explanation: "一字传神，“铺”既写出了残阳的角度低平，又营造了温柔宁静的秋江意境。",
                visualAid: .poemScroll(title: "暮江吟", author: "唐 · 白居易", line1: "一道残阳铺水中，", line2: "半江瑟瑟半江红。")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4LandscapePoetry, badge: "词作常识",
                prompt: "《忆江南》“日出江花红胜火，春来江水绿如蓝”的作者是唐代哪位诗人？",
                speechText: "日出江花红胜火的作者是谁？",
                options: ["白居易", "李白", "王维", "辛弃疾"],
                correctAnswer: "白居易",
                hint: "就是写《暮江吟》和《赋得古原草送别》的“诗魔”哦！",
                explanation: "唐代白居易《忆江南》描绘出江南春天绚烂明丽的画卷，“蓝”指蓝草。",
                visualAid: .poemScroll(title: "忆江南", author: "唐 · 白居易", line1: "日出江花红胜火，", line2: "春来江水绿如蓝。")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4LandscapePoetry, badge: "古诗情感",
                prompt: "李清照《夏日绝句》“生当作人杰，死亦为鬼雄”中，后两句追思了哪位历史人物？",
                speechText: "生当作人杰的下一句追思了哪位历史人物？",
                options: ["项羽", "诸葛亮", "岳飞", "司马光"],
                correctAnswer: "项羽",
                hint: "“至今思项羽，不肯过江东”！",
                explanation: "南宋女词人李清照借赞颂西楚霸王项羽的气节，抒发强烈的爱国情怀。",
                visualAid: .poemScroll(title: "夏日绝句", author: "宋 · 李清照", line1: "生当作人杰，死亦为鬼雄。", line2: "至今思项羽，不肯过江东。")
            )
        ]
    }

    private static func g4ScienceReading() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade4, topic: .g4ScienceReading, badge: "说明方法",
                prompt: "“目前已知最大的鲸约有一百六十吨重，我国发现过一头近四十吨重的鲸，约十八米长。”主要运用了什么说明方法？",
                speechText: "鲸约有一百六十吨重，约十八米长，用了什么说明方法？",
                options: ["列数字", "打比方", "下定义", "引用"],
                correctAnswer: "列数字",
                hint: "“一百六十吨”“四十吨”“十八米”都是精确具体的数字！",
                explanation: "列数字能让科普说明更准确、直观，凸显鲸的体型庞大。",
                visualAid: .sentenceClinic(tag: "说明方法", sentence: "约一百六十吨重，近四十吨重，约十八米长。", highlight: "列数字")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4ScienceReading, badge: "说明方法",
                prompt: "“太阳会发光，会发热，是个大火球。”运用了哪种说明方法？",
                speechText: "太阳是个大火球，运用了哪种说明方法？",
                options: ["打比方", "作比较", "列数字", "分类别"],
                correctAnswer: "打比方",
                hint: "把太阳比作“大火球”，在说明文中叫做“打比方”！",
                explanation: "记叙文中叫比喻，说明文中对应的说明方法称为“打比方”。",
                visualAid: .sentenceClinic(tag: "说明方法", sentence: "太阳会发光，会发热，是个大火球。", highlight: "打比方")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4ScienceReading, badge: "说明方法",
                prompt: "“约一百三十万个地球的体积才能抵得上一个太阳。”除了列数字，还运用了？",
                speechText: "一百三十万个地球才能抵得上一个太阳，还用了什么说明方法？",
                options: ["作比较", "举例子", "打比方", "摹状貌"],
                correctAnswer: "作比较",
                hint: "拿大家熟悉的“地球”和“太阳”比大小！",
                explanation: "把太阳与地球作比较，使读者立刻感受到太阳体积之巨大。",
                visualAid: .sentenceClinic(tag: "说明方法", sentence: "130万个地球 vs 1个太阳", highlight: "列数字 + 作比较")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4ScienceReading, badge: "句子缩句",
                prompt: "把“深蓝的天空中挂着一轮金黄的圆月。”缩成最简主干句，正确的是？",
                speechText: "深蓝的天空中挂着一轮金黄的圆月，怎么缩句？",
                options: ["天空中挂着圆月。", "深蓝的天空挂着。", "天空中挂着金黄的圆月。", "一轮圆月挂着。"],
                correctAnswer: "天空中挂着圆月。",
                hint: "删去修饰语“深蓝的”“一轮金黄的”，保留“着、了、过”与主谓宾！",
                explanation: "缩句须删去定状补修饰成分，保留核心主干与时态助词“着”：天空中挂着圆月。",
                visualAid: .sentenceClinic(tag: "缩句技巧", sentence: "（深蓝的）天空中挂着（一轮金黄的）圆月。", highlight: "留主干 · 保“着了过”")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4ScienceReading, badge: "科普微阅读",
                prompt: "阅读短文：大熊猫每天花十几个小时吃竹子，主要原因是什么？",
                speechText: "阅读短文，大熊猫为什么每天花十几个小时吃竹子？",
                options: ["竹子含有的营养和热量很低，必须大量进食补充能量", "大熊猫特别嘴馋一刻也停不下来", "竹子很难找到", "大熊猫从来不睡觉"],
                correctAnswer: "竹子含有的营养和热量很低，必须大量进食补充能量",
                hint: "去短文里找带有“因为”的句子！",
                explanation: "短文明确说明竹子纤维多、热量低，所以大熊猫要靠长时间进食维持体力。",
                visualAid: .readingPassage(
                    title: "竹林食客大熊猫",
                    body: "憨态可掬的大熊猫看似圆滚滚的，其实每天要花 10 到 14 个小时专心吃竹子。这是因为竹子纤维粗糙、所含热量较低，大熊猫必须吃掉十几公斤鲜嫩竹笋或竹叶，才能获得足够能量。此外，大熊猫的前掌演化出了一根神奇的“伪拇指”，能像灵巧的手指一样稳稳握住竹竿！"
                )
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4ScienceReading, badge: "科普微阅读",
                prompt: "阅读短文：大熊猫前掌上的“伪拇指”有什么独特本领？",
                speechText: "大熊猫的伪拇指有什么本领？",
                options: ["能像灵巧的手指一样稳稳握住竹竿", "能帮它在冰面上滑冰", "能发出超声波探路", "能用来挖掘深水井"],
                correctAnswer: "能像灵巧的手指一样稳稳握住竹竿",
                hint: "看短文的最后一句！",
                explanation: "短文末句运用打比方介绍了大熊猫“伪拇指”握竹竿的神奇进化。",
                visualAid: .readingPassage(
                    title: "竹林食客大熊猫",
                    body: "此外，大熊猫的前掌演化出了一根神奇的“伪拇指”，能像灵巧的手指一样稳稳握住竹竿！"
                )
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4ScienceReading, badge: "说明文严谨性",
                prompt: "“目前已知最大的鲸约有一百六十吨重”中，“约”字能否删去？为什么？",
                speechText: "约有一百六十吨重的约字能删去吗？",
                options: ["不能，删去后变成绝对精确的数字，不符合事实，“约”体现了说明文语言的准确性", "可以，因为删去以后句子更短更好读", "可以，“约”字没有任何意思", "不能，因为去掉以后就不是比喻句了"],
                correctAnswer: "不能，删去后变成绝对精确的数字，不符合事实，“约”体现了说明文语言的准确性",
                hint: "这是四五年级阅读理解超高频满分答题模板！",
                explanation: "“约”表示估计、大约，体现了科普说明文语言准确、严谨的科学态度。",
                visualAid: .sentenceClinic(tag: "阅读满分模板", sentence: "“约 / 大约 / 目前已知” → 体现说明文语言的准确性与严谨性", highlight: "不能删去")
            ),
            YuwenQuestion(
                grade: .grade4, topic: .g4ScienceReading, badge: "说明方法",
                prompt: "“纳米技术就在我们身边。例如，冰箱里使用一种纳米涂层，就具有杀菌和除臭功能。”运用了？",
                speechText: "例如冰箱里的纳米涂层，运用了什么说明方法？",
                options: ["举例子", "列数字", "打比方", "作比较"],
                correctAnswer: "举例子",
                hint: "标志词“例如”一下子就亮出了答案！",
                explanation: "通过举出冰箱纳米涂层的具体事例，让抽象的高科技变得通俗易懂。",
                visualAid: .sentenceClinic(tag: "说明方法", sentence: "例如，冰箱里使用一种纳米涂层……", highlight: "举例子")
            )
        ]
    }

    // MARK: - 五年级：紫藤词林岛

    private static func g5PolyphonePro() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade5, topic: .g5PolyphonePro, badge: "高阶多音字",
                prompt: "统编版五上《将相和》中，“勉强”和“倔强”的“强”依次读什么？",
                speechText: "勉强和倔强的强怎么读？",
                options: ["qiǎng · jiàng", "qiáng · qiǎng", "jiàng · qiáng", "qiǎng · qiáng"],
                correctAnswer: "qiǎng · jiàng",
                hint: "“强”有三个读音：强大(qiáng)、勉强/强迫(qiǎng)、倔强(jiàng)！",
                explanation: "勉强（miǎn qiǎng）表示硬要、凑合；倔强（jué jiàng）表示性情固执刚强。",
                visualAid: .pinyinTone(character: "强", pinyinDisplay: "qiáng / qiǎng / jiàng", tone: 3, breakdown: "勉强 qiǎng · 倔强 jiàng")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5PolyphonePro, badge: "高阶多音字",
                prompt: "五上《猎豹》一课中，“夺冠”的“冠”和“桂冠”的“冠”依次读？",
                speechText: "夺冠和桂冠的冠依次怎么读？",
                options: ["guàn · guān", "guān · guàn", "guàn · guàn", "guān · guān"],
                correctAnswer: "guàn · guān",
                hint: "表示第一名（冠军、夺冠）读第四声 guàn；表示帽子（皇冠、桂冠、鸡冠）读第一声 guān。",
                explanation: "冠军、夺冠读 guàn；衣冠、桂冠、皇冠读 guān。",
                visualAid: .pinyinTone(character: "冠", pinyinDisplay: "guàn / guān", tone: 4, breakdown: "第一读 guàn · 帽子读 guān")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5PolyphonePro, badge: "高阶多音字",
                prompt: "“间隔”与“中间”中的“间”依次怎么读？",
                speechText: "间隔和中间的间依次怎么读？",
                options: ["jiàn · jiān", "jiān · jiàn", "jiàn · jiàn", "jiān · jiān"],
                correctAnswer: "jiàn · jiān",
                hint: "《搭石》高频考点：表示隔开、空隙（间隔、黑白相间）读第四声 jiàn！",
                explanation: "间隔（jiàn gé）、一水间（jiàn）；中间（zhōng jiān）、时间（shí jiān）。",
                visualAid: .pinyinTone(character: "间", pinyinDisplay: "jiàn / jiān", tone: 4, breakdown: "隔开空隙读 jiàn")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5PolyphonePro, badge: "高阶多音字",
                prompt: "“削弱”和“削苹果”中的“削”依次读什么？",
                speechText: "削弱和削苹果的削怎么读？",
                options: ["xuē · xiāo", "xiāo · xuē", "xuē · xuē", "xiāo · xiāo"],
                correctAnswer: "xuē · xiāo",
                hint: "书面双音节词（削弱、剥削、削减）读 xuē；口语单用切去表皮（削皮、削铅笔）读 xiāo。",
                explanation: "削弱（xuē ruò），削苹果（xiāo píng guǒ），五年级期中期末常考！",
                visualAid: .pinyinTone(character: "削", pinyinDisplay: "xuē / xiāo", tone: 1, breakdown: "书面削弱 xuē · 削皮 xiāo")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5PolyphonePro, badge: "高阶多音字",
                prompt: "“停泊”和“湖泊”中的“泊”依次读？",
                speechText: "停泊和湖泊的泊怎么读？",
                options: ["bó · pō", "pō · bó", "bó · bó", "pō · pō"],
                correctAnswer: "bó · pō",
                hint: "《枫桥夜泊》船靠岸停驻读 bó；大水塘湖泽（湖泊、血泊）读 pō。",
                explanation: "停泊（tíng bó）、泊船瓜洲；湖泊（hú pō）、梁山泊。",
                visualAid: .pinyinTone(character: "泊", pinyinDisplay: "bó / pō", tone: 2, breakdown: "停船读 bó · 湖泽读 pō")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5PolyphonePro, badge: "高阶多音字",
                prompt: "五下《水浒传》人物故事常考：“传记”和“传说”中的“传”依次读？",
                speechText: "传记和传说的传依次怎么读？",
                options: ["zhuàn · chuán", "chuán · zhuàn", "zhuàn · zhuàn", "chuán · chuán"],
                correctAnswer: "zhuàn · chuán",
                hint: "记载人物生平的书（水浒传、传记、自传）读 zhuàn；传播传递读 chuán。",
                explanation: "《水浒传》《人物传记》读 zhuàn；传说、传递读 chuán。",
                visualAid: .pinyinTone(character: "传", pinyinDisplay: "zhuàn / chuán", tone: 4, breakdown: "史传读 zhuàn · 传递读 chuán")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5PolyphonePro, badge: "高阶多音字",
                prompt: "“提供”与“供奉”中的“供”依次读音正确的是？",
                speechText: "提供和供奉的供怎么读？",
                options: ["gōng · gòng", "gòng · gōng", "gōng · gōng", "gòng · gòng"],
                correctAnswer: "gōng · gòng",
                hint: "供给、提供（给予所需）读第一声 gōng；供品、供奉、口供读第四声 gòng。",
                explanation: "提供（tí gōng），供奉（gòng fèng），语境不同声调有别。",
                visualAid: .pinyinTone(character: "供", pinyinDisplay: "gōng / gòng", tone: 1, breakdown: "提供 gōng · 供奉 gòng")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5PolyphonePro, badge: "高阶多音字",
                prompt: "“划船”与“计划”中的“划”依次读什么？",
                speechText: "划船和计划的划怎么读？",
                options: ["huá · huà", "huà · huá", "huá · huá", "huà · huà"],
                correctAnswer: "huá · huà",
                hint: "拨水前进或合算（划船、划算）读 huá；筹谋分界（计划、划分）读 huà。",
                explanation: "划船（huá chuán），计划（jì huà）。",
                visualAid: .pinyinTone(character: "划", pinyinDisplay: "huá / huà", tone: 2, breakdown: "拨水读 huá · 筹谋读 huà")
            )
        ]
    }

    private static func g5FourClassics() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade5, topic: .g5FourClassics, badge: "四大名著",
                prompt: "统编版五下《草船借箭》出自我国哪部古典长篇小说？作者是谁？",
                speechText: "草船借箭出自哪部名著，作者是谁？",
                options: ["《三国演义》· 罗贯中", "《水浒传》· 施耐庵", "《西游记》· 吴承恩", "《红楼梦》· 曹雪芹"],
                correctAnswer: "《三国演义》· 罗贯中",
                hint: "足智多谋的诸葛亮巧借大雾向曹操“借”来十万支箭！",
                explanation: "《草船借箭》改写自元末明初罗贯中所著《三国演义》第四十六回。",
                visualAid: .idiomTiles(chars: ["草", "船", "借", "箭"], originNote: "《三国演义》· 诸葛亮")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5FourClassics, badge: "四大名著",
                prompt: "“景阳冈打虎”的英雄人物是谁？出自哪部名著？",
                speechText: "景阳冈打虎的英雄是谁，出自哪部名著？",
                options: ["武松 · 《水浒传》", "林冲 · 《水浒传》", "张飞 · 《三国演义》", "孙悟空 · 《西游记》"],
                correctAnswer: "武松 · 《水浒传》",
                hint: "“三碗不过冈”，赤手空拳打死吊睛白额大虫的豪杰！",
                explanation: "《景阳冈》节选自施耐庵《水浒传》，塑造了豪爽英勇的打虎英雄武松。",
                visualAid: .idiomTiles(chars: ["景", "阳", "打", "虎"], originNote: "《水浒传》· 行者武松")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5FourClassics, badge: "四大名著",
                prompt: "《猴王出世》选自明代吴承恩的《西游记》，花果山石猴因率先跳入何处而被尊为“美猴王”？",
                speechText: "石猴率先跳入何处被尊为美猴王？",
                options: ["水帘洞", "火焰山", "盘丝洞", "东海龙宫"],
                correctAnswer: "水帘洞",
                hint: "瀑布飞泉后面藏着一座石房铁板桥的福地洞天！",
                explanation: "石猴胆大无畏跳进瀑布发现“花果山福地，水帘洞洞天”，被众猴拜为美猴王。",
                visualAid: .idiomTiles(chars: ["花", "果", "水", "帘"], originNote: "《西游记》· 吴承恩")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5FourClassics, badge: "名著歇后语",
                prompt: "名著趣味歇后语：“周瑜打黄盖——（ ）”后半句是？",
                speechText: "周瑜打黄盖，下一句是什么？",
                options: ["一个愿打，一个愿挨", "照旧（舅）", "里外不是人", "粗中有细"],
                correctAnswer: "一个愿打，一个愿挨",
                hint: "赤壁之战前，黄盖自愿挨打施展“苦肉计”诈降曹操！",
                explanation: "“周瑜打黄盖——一个愿打，一个愿挨”出自《三国演义》苦肉计典故。",
                visualAid: .sentenceClinic(tag: "三国歇后语", sentence: "周瑜打黄盖 —— 一个愿打，一个愿挨", highlight: "苦肉计典故")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5FourClassics, badge: "四大名著",
                prompt: "《红楼春趣》选自清代曹雪芹的《红楼梦》，文中宝玉、黛玉等人在大观园里一起玩什么春日活动？",
                speechText: "红楼春趣里大家在大观园里玩什么？",
                options: ["放风筝", "荡秋千", "赛龙舟", "猜灯谜"],
                correctAnswer: "放风筝",
                hint: "紫鹃拾到一只美人风筝，宝玉取出大螃蟹风筝，把晦气随风放走！",
                explanation: "《红楼春趣》生动展现了大观园众人春日放风筝的欢快场景。",
                visualAid: .idiomTiles(chars: ["红", "楼", "春", "趣"], originNote: "《红楼梦》· 曹雪芹")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5FourClassics, badge: "古代词语",
                prompt: "读古典名著要懂古白话！《水浒传》中的“客官、店家、榜文”分别指现在的？",
                speechText: "客官、店家、榜文分别指什么？",
                options: ["顾客 · 店主 · 官府告示", "客人 · 厨师 · 作文", "官员 · 商家 · 奖状", "朋友 · 伙计 · 地图"],
                correctAnswer: "顾客 · 店主 · 官府告示",
                hint: "统编版五下第二单元语文园地必考古典词语猜测！",
                explanation: "客官＝顾客，店家＝客栈店主，榜文＝官方张贴的公告。",
                visualAid: .sentenceClinic(tag: "古白话词典", sentence: "客官（顾客） · 店家（店主） · 榜文（告示）", highlight: "五下语文园地必考")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5FourClassics, badge: "人物对应",
                prompt: "下面“名著人物—经典故事”搭配**错误**的一项是？",
                speechText: "哪一组名著人物和故事搭配错了？",
                options: ["林黛玉 —— 三打白骨精", "诸葛亮 —— 三顾茅庐", "鲁智深 —— 倒拔垂杨柳", "孙悟空 —— 三借芭蕉扇"],
                correctAnswer: "林黛玉 —— 三打白骨精",
                hint: "“三打白骨精”可是齐天大圣孙悟空的经典故事呀！",
                explanation: "林黛玉是《红楼梦》人物（代表情节如黛玉葬花），“三打白骨精”属于《西游记》孙悟空。",
                visualAid: .sentenceClinic(tag: "名著连连看", sentence: "三顾茅庐（三国）· 倒拔垂杨柳（水浒）· 三借芭蕉扇（西游）", highlight: "识别张冠李戴")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5FourClassics, badge: "名著人物",
                prompt: "《三国演义》中，“桃园三结义”的三位英雄分别是？",
                speechText: "桃园三结义是哪三位英雄？",
                options: ["刘备、关羽、张飞", "曹操、孙权、周瑜", "诸葛亮、赵云、黄忠", "宋江、吴用、武松"],
                correctAnswer: "刘备、关羽、张飞",
                hint: "“不求同年同月同日生，但愿同年同月同日死！”",
                explanation: "《三国演义》开篇第一回，刘备、关羽、张飞在桃园义结金兰。",
                visualAid: .idiomTiles(chars: ["桃", "园", "结", "义"], originNote: "刘关张 · 《三国演义》")
            )
        ]
    }

    private static func g5ClassicalChinese() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade5, topic: .g5ClassicalChinese, badge: "小古文实词",
                prompt: "《自相矛盾》：“楚人有鬻盾与矛者，誉之曰……”中，“鬻”和“誉”分别意为？",
                speechText: "楚人有鬻盾与矛者，誉之曰，鬻和誉是什么意思？",
                options: ["卖 · 称赞夸耀", "买 · 荣誉", "制作 · 批评", "修理 · 询问"],
                correctAnswer: "卖 · 称赞夸耀",
                hint: "楚国有个在集市上“卖”盾和矛的人，大声“夸耀”自己的兵器！",
                explanation: "“鬻（yù）”意为卖；“誉”意为称赞、夸耀。",
                visualAid: .poemScroll(title: "自相矛盾", author: "先秦 · 韩非子", line1: "楚人有鬻盾与矛者，", line2: "誉之曰：吾盾之坚，物莫能陷也。")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5ClassicalChinese, badge: "小古文理解",
                prompt: "《自相矛盾》中，围观路人反问“以子之矛陷子之盾，何如？”，卖兵器的人为什么“弗能应也”？",
                speechText: "为什么卖兵器的人弗能应也？",
                options: ["他把矛和盾都吹得绝对无敌，彼此冲突无法自圆其说", "他没有听懂路人的话", "他的矛刚好忘带在家里了", "他嗓子哑了说不出话"],
                correctAnswer: "他把矛和盾都吹得绝对无敌，彼此冲突无法自圆其说",
                hint: "“夫不可陷之盾与无不陷之矛，不可同世而立。”",
                explanation: "说话做事要实事求是、前后一致，不能夸大其词以致自相矛盾。",
                visualAid: .poemScroll(title: "自相矛盾", author: "先秦 · 韩非子", line1: "以子之矛陷子之盾，何如？", line2: "其人弗能应也。")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5ClassicalChinese, badge: "小古文机智",
                prompt: "五下《杨氏之子》中，孔君平指着杨梅逗九岁孩童“此是君家果”，孩子怎么机智应答？",
                speechText: "杨氏之子怎么回答孔君平？",
                options: ["未闻孔雀是夫子家禽。", "我家院里确实种了杨梅。", "这杨梅甜得很，请您尝尝。", "孔雀不是飞鸟吗？"],
                correctAnswer: "未闻孔雀是夫子家禽。",
                hint: "孔君平姓“孔”，孩子立刻联想到“孔雀”，还用了委婉礼貌的“未闻”！",
                explanation: "“未闻孔雀是夫子家禽”既妙用姓氏回应，又婉转敬称长辈“夫子”，尽显聪慧礼貌。",
                visualAid: .poemScroll(title: "杨氏之子", author: "南朝 · 《世说新语》", line1: "孔指以示儿曰：“此是君家果。”", line2: "儿应声答曰：“未闻孔雀是夫子家禽。”")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5ClassicalChinese, badge: "古今异义",
                prompt: "“未闻孔雀是夫子家禽”中的“家禽”在古代是什么意思？",
                speechText: "夫子家禽中的家禽在古代是什么意思？",
                options: ["您家的鸟（“家”和“禽”两个词）", "家里养的鸡鸭鹅", "动物园里的鸟", "森林里的野兽"],
                correctAnswer: "您家的鸟（“家”和“禽”两个词）",
                hint: "文言文朗读停顿是“未闻/孔雀/是夫子家/禽”哦！",
                explanation: "这里“家”与“禽”并非现代合成词，意为“夫子家的鸟”。",
                visualAid: .sentenceClinic(tag: "文言朗读停顿", sentence: "未闻 / 孔雀 / 是夫子家 / 禽。", highlight: "夫子家 · 禽（鸟）")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5ClassicalChinese, badge: "古人谈读书",
                prompt: "《论语》“敏而好学，不耻下问”中的“不耻下问”意思是？",
                speechText: "敏而好学，不耻下问是什么意思？",
                options: ["不以向地位、学问不如自己的人请教为耻辱", "不好意思向老师提问", "不要低下头看书学习", "只问最简单的问题"],
                correctAnswer: "不以向地位、学问不如自己的人请教为耻辱",
                hint: "“耻”作动词“以……为耻”，鼓励我们虚心向所有人学习。",
                explanation: "统编版五上《古人谈读书》名句：聪敏又勤学，不羞于向不如自己的人请教。",
                visualAid: .poemScroll(title: "古人谈读书", author: "春秋 · 《论语》", line1: "敏而好学，不耻下问。", line2: "知之为知之，不知为不知，是知也。")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5ClassicalChinese, badge: "古人谈读书",
                prompt: "宋代朱熹说“读书有三到”，这“三到”指的是哪三到？",
                speechText: "朱熹说的读书有三到是哪三到？",
                options: ["心到、眼到、口到", "手到、脚到、耳到", "笔到、墨到、纸到", "早到、晚到、常到"],
                correctAnswer: "心到、眼到、口到",
                hint: "朱熹特别强调：“三到之中，心到最急！”",
                explanation: "读书须专心致志，心到、眼到、口到，其中用心思考最为关键。",
                visualAid: .poemScroll(title: "古人谈读书", author: "宋 · 朱熹", line1: "余尝谓读书有三到，", line2: "谓心到、眼到、口到。")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5ClassicalChinese, badge: "通假字",
                prompt: "“知之为知之，不知为不知，是知也”中，最后一个“知”通“智”，意思是？",
                speechText: "是知也中的知是什么意思？",
                options: ["智慧、聪明", "知道", "知识", "朋友"],
                correctAnswer: "智慧、聪明",
                hint: "读音也要变哦：通“智”，读 zhì！",
                explanation: "最后一个“知”是通假字，同“智”，说明实事求是的求学态度才是真智慧。",
                visualAid: .pinyinTone(character: "知", pinyinDisplay: "同“智”(zhì)", tone: 4, breakdown: "文言通假字 · 智慧")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5ClassicalChinese, badge: "小古文字义",
                prompt: "《杨氏之子》“梁国杨氏子九岁，甚聪惠”中，“甚”和“惠”分别是？",
                speechText: "甚聪惠是什么意思？",
                options: ["非常 · 同“慧”（智慧）", "什么 · 实惠", "甚至 · 优惠", "稍微 · 善良"],
                correctAnswer: "非常 · 同“慧”（智慧）",
                hint: "夸奖这位九岁的孩子非常聪明有智慧！",
                explanation: "“甚”意为很、非常；“惠”通“慧”，意为智慧。",
                visualAid: .poemScroll(title: "杨氏之子", author: "南朝 · 《世说新语》", line1: "梁国杨氏子九岁，", line2: "甚聪惠。")
            )
        ]
    }

    private static func g5DeepReading() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade5, topic: .g5DeepReading, badge: "爱国诗篇",
                prompt: "陆游《示儿》“王师北定中原日，家祭无忘告乃翁”中的“乃翁”指谁？",
                speechText: "家祭无忘告乃翁中的乃翁指谁？",
                options: ["你们的父亲（陆游自己）", "邻居老爷爷", "一位大将军", "古代的诗人"],
                correctAnswer: "你们的父亲（陆游自己）",
                hint: "诗题叫《示儿》，是陆游临终前留给儿子们的遗嘱诗！",
                explanation: "“乃”意为你的/你们的，“翁”指父亲。全诗凝聚深沉炽热的爱国之情。",
                visualAid: .poemScroll(title: "示儿", author: "宋 · 陆游", line1: "王师北定中原日，", line2: "家祭无忘告乃翁。")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5DeepReading, badge: "描写手法",
                prompt: "张继《枫桥夜泊》“姑苏城外寒山寺，夜半钟声到客船”用悠远钟声烘托秋夜寂静，这叫？",
                speechText: "夜半钟声衬托秋夜寂静，是什么手法？",
                options: ["以动衬静（动态衬托静态）", "正面夸张", "借物讽刺", "前后照应"],
                correctAnswer: "以动衬静（动态衬托静态）",
                hint: "正因为夜半万籁俱寂，远处的钟声才显得格外清晰悠扬！",
                explanation: "“以动衬静”是五年级精读单元核心写景手法，如“蝉噪林逾静，鸟鸣山更幽”。",
                visualAid: .poemScroll(title: "枫桥夜泊", author: "唐 · 张继", line1: "姑苏城外寒山寺，", line2: "夜半钟声到客船。")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5DeepReading, badge: "古诗理解",
                prompt: "清代龚自珍《己亥杂诗》“我劝天公重抖擞，不拘一格降人材”表达了怎样的愿望？",
                speechText: "不拘一格降人材表达了什么愿望？",
                options: ["希望打破陈规、广纳各方面优秀人才振兴国家", "希望老天爷赶紧下一场大雨", "希望人们都去考状元", "希望春天早日到来"],
                correctAnswer: "希望打破陈规、广纳各方面优秀人才振兴国家",
                hint: "“不拘一格”指不局限于单一规格标准选拔人才。",
                explanation: "诗人渴望变革风雷唤醒沉闷社会，期盼各方英才涌现报效国家。",
                visualAid: .poemScroll(title: "己亥杂诗", author: "清 · 龚自珍", line1: "我劝天公重抖擞，", line2: "不拘一格降人材。")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5DeepReading, badge: "微阅读情感",
                prompt: "阅读短文：老木匠为什么宁愿多花三天，也要把椅背背面看不见的地方打磨光滑？",
                speechText: "阅读短文，老木匠为什么打磨看不见的背面？",
                options: ["他恪守匠心，认为手艺人的品质不该因别人看不见而打折扣", "顾客给了双倍加急费", "背面有裂痕怕椅子散架", "他找不到别的活儿干"],
                correctAnswer: "他恪守匠心，认为手艺人的品质不该因别人看不见而打折扣",
                hint: "细读老木匠最后回答小徒弟的那句话！",
                explanation: "通过人物语言描写，赞美了老木匠精益求精、诚实自律的工匠精神。",
                visualAid: .readingPassage(
                    title: "看不见的背面",
                    body: "老木匠雕好一把紫檀木椅，已经光亮如镜，却仍拿着细砂纸，俯身打磨椅背最靠墙的背面。小徒弟不解地问：“师父，这里贴着墙，谁也看不见，何必费功夫？”老木匠抬起头，微笑着摸了摸光滑的木纹说：“别人看不见，可木头知道，我的手艺和良心也知道呀。”"
                )
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5DeepReading, badge: "微阅读手法",
                prompt: "短文主要通过什么描写方法来刻画老木匠的人物形象？",
                speechText: "短文主要通过什么描写刻画老木匠？",
                options: ["动作、神态与语言描写", "环境暴风雨描写", "纯粹的外貌衣着描写", "大量数字统计"],
                correctAnswer: "动作、神态与语言描写",
                hint: "找找“俯身打磨”“微笑着摸了摸”“说”这些细节！",
                explanation: "细腻的动作、神态和质朴的语言描写，让老木匠专注平和的形象跃然纸上。",
                visualAid: .readingPassage(
                    title: "看不见的背面",
                    body: "老木匠俯身打磨椅背最靠墙的背面……抬起头，微笑着摸了摸光滑的木纹说：“别人看不见，可木头知道，我的手艺和良心也知道呀。”"
                )
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5DeepReading, badge: "借物抒情",
                prompt: "许地山《落花生》中，父亲借花生“埋在地里、不炫耀却默默有用”的特点，教导孩子做什么样的人？",
                speechText: "落花生教导我们做什么样的人？",
                options: ["做有用的人，不做只讲体面而对别人没有好处的人", "只喜欢吃花生不吃苹果", "永远不要展示自己的才华", "长大后都要去种田"],
                correctAnswer: "做有用的人，不做只讲体面而对别人没有好处的人",
                hint: "统编版五上第一单元“借物喻人”典范篇目！",
                explanation: "文章借花生朴实无华、默默奉献的品格，阐明脚踏实地做有用之人的道理。",
                visualAid: .sentenceClinic(tag: "借物喻人", sentence: "人要做有用的人，不要做只讲体面，而对别人没有好处的人。", highlight: "《落花生》主旨")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5DeepReading, badge: "边塞诗情",
                prompt: "王昌龄《从军行》“黄沙百战穿金甲，不破楼兰终不还”展现了边塞将士怎样的精神？",
                speechText: "黄沙百战穿金甲，不破楼兰终不还展现了什么精神？",
                options: ["历经百战不畏艰苦、誓死杀敌报国的坚定决心", "嫌铠甲磨破了想回家换新衣", "欣赏大漠黄沙的美丽风景", "思念家中的美食"],
                correctAnswer: "历经百战不畏艰苦、誓死杀敌报国的坚定决心",
                hint: "连铁甲都被风沙和苦战磨穿，依然立誓不获胜利绝不归还！",
                explanation: "一句写苦战之久之烈，一句写豪情壮志之坚，气贯长虹。",
                visualAid: .poemScroll(title: "从军行", author: "唐 · 王昌龄", line1: "黄沙百战穿金甲，", line2: "不破楼兰终不还。")
            ),
            YuwenQuestion(
                grade: .grade5, topic: .g5DeepReading, badge: "动态静态",
                prompt: "“夕阳西沉，夜幕降临，那风声、虫鸣，听起来也愈发叫人心旷神怡。”属于哪种描写？",
                speechText: "风声、虫鸣听起来叫人心旷神怡，属于动态还是静态描写？",
                options: ["动态描写（听觉与变化）", "纯静态描写", "人物心理描写", "数字说明"],
                correctAnswer: "动态描写（听觉与变化）",
                hint: "出自五上《四季之美》，夕阳下沉、风吹虫鸣都是鲜活流动的变化！",
                explanation: "捕捉声音与光线流动的变化，属于精妙的动态描写。",
                visualAid: .sentenceClinic(tag: "动静之美", sentence: "夕阳西沉，夜幕降临，风声、虫鸣……", highlight: "动态描写")
            )
        ]
    }

    // MARK: - 六年级：丹青文宗岛

    private static func g6ConfusableMaster() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade6, topic: .g6ConfusableMaster, badge: "易错成语",
                prompt: "下面四个高频成语中，**完全没有错别字**的一组是？",
                speechText: "选出完全没有错别字的一组成语",
                options: ["别出心裁 · 精益求精", "悬涯峭壁 · 司空见贯", "囫伦吞枣 · 技高一筹", "惟妙惟消 · 斩钉截铁"],
                correctAnswer: "别出心裁 · 精益求精",
                hint: "逐字排查：悬崖（山字头）、司空见惯（竖心旁）、囫囵（大口框）、惟妙惟肖（肖）。",
                explanation: "“别出心裁”与“精益求精”字形完全正确；其余三项各有易错别字。",
                visualAid: .idiomTiles(chars: ["别", "出", "心", "裁"], originNote: "小升初高频字形辨析")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6ConfusableMaster, badge: "易错成语",
                prompt: "“他演讲时声音洪亮，说理透彻，真是（ ）。”填入字形和语境都正确的成语：",
                speechText: "演讲声音洪亮、说理透彻，选哪个成语？",
                options: ["字正腔圆", "张冠李戴", "画饼充饥", "南辕北辙"],
                correctAnswer: "字正腔圆",
                hint: "字音标准、腔调圆润有力，常赞美朗诵、唱腔或演讲！",
                explanation: "“字正腔圆”切合演讲声音吐字清晰的语境。",
                visualAid: .idiomTiles(chars: ["字", "正", "腔", "圆"], originNote: "统编版六上戏曲艺术词库")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6ConfusableMaster, badge: "易错字形",
                prompt: "“不（ ）其数、全神（ ）注、居高（ ）下”括号里依次填入正确的汉字：",
                speechText: "不计其数、全神贯注、居高临下",
                options: ["计 · 贯 · 临", "记 · 惯 · 临", "计 · 惯 · 林", "纪 · 贯 · 临"],
                correctAnswer: "计 · 贯 · 临",
                hint: "计算不过来用“计”；贯通专注用“贯”；俯瞰面对用“临”。",
                explanation: "不计其数（计算）、全神贯注（贯通集中）、居高临下（面对）。",
                visualAid: .idiomTiles(chars: ["全", "神", "?", "注"], originNote: "贯注非“惯注”")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6ConfusableMaster, badge: "字音字形",
                prompt: "下面加点字读音**全部正确**的一项是？",
                speechText: "选出读音全部正确的一项",
                options: ["参差（cēn cī） · 惟妙惟肖（xiào）", "参差（cān chā） · 惟妙惟肖（xiāo）", "澎湃（bài） · 倾听（qǐng）", "笨拙（zhuó） · 渲染（xuān）"],
                correctAnswer: "参差（cēn cī） · 惟妙惟肖（xiào）",
                hint: "六年级必考易错音：澎湃(pài)、倾听(qīng)、笨拙(zhuō)、渲染(xuàn)！",
                explanation: "参差读 cēn cī，惟妙惟肖读 wéi miào wéi xiào，全对无误。",
                visualAid: .pinyinTone(character: "肖", pinyinDisplay: "惟妙惟肖 (xiào)", tone: 4, breakdown: "参差 cēn cī · 笨拙 zhuō")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6ConfusableMaster, badge: "艺术成语",
                prompt: "统编版六上艺术单元成语中，下面哪一个**专门用来形容音乐歌声美妙**？",
                speechText: "哪一个成语专门形容音乐歌声美妙？",
                options: ["余音绕梁", "笔走龙蛇", "画龙点睛", "惟妙惟肖"],
                correctAnswer: "余音绕梁",
                hint: "“绕梁”指歌声余韵好像还在房梁间久久回荡！",
                explanation: "“余音绕梁、高山流水、天籁之音”赞美音乐；“笔走龙蛇”赞美书法；“画龙点睛”赞美绘画或文章。",
                visualAid: .idiomTiles(chars: ["余", "音", "绕", "梁"], originNote: "六上第七单元 · 艺术之美")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6ConfusableMaster, badge: "成语辨析",
                prompt: "“老师批改作文时，把原本平淡的结尾改了一句，顿时让整篇文章（ ）。”填哪个成语最好？",
                speechText: "改了一句让文章生动起来，选哪个成语？",
                options: ["画龙点睛", "对牛弹琴", "轻歌曼舞", "粉墨登场"],
                correctAnswer: "画龙点睛",
                hint: "在关键之处添上精彩一笔，使全篇内容顿时鲜活传神！",
                explanation: "“画龙点睛”比喻写文章或讲话时，在关键处用一两句精辟的话点明要旨，使内容更加生动有力。",
                visualAid: .idiomTiles(chars: ["画", "龙", "点", "睛"], originNote: "点睛之笔 · 传神升华")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6ConfusableMaster, badge: "易错字",
                prompt: "“不可思（ ）、精兵（ ）政、死得其（ ）”依次应填入？",
                speechText: "不可思议、精兵简政、死得其所",
                options: ["议 · 简 · 所", "意 · 减 · 所", "议 · 剪 · 缩", "义 · 简 · 所"],
                correctAnswer: "议 · 简 · 所",
                hint: "议论想象不到用“议”；精简机构用“简”；得到合适的地方/价值用“所”。",
                explanation: "不可思议、精兵简政、死得其所均为六下统编版重点词语。",
                visualAid: .idiomTiles(chars: ["精", "兵", "?", "政"], originNote: "六下重点易错词")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6ConfusableMaster, badge: "成语误用",
                prompt: "下面句子中加引号的成语，使用**不恰当**的一项是？",
                speechText: "选出成语使用不恰当的一项",
                options: ["他每次读名著都“囫囵吞枣”，所以对人物性格分析得非常透彻。", "她对这道数学题的解法“别出心裁”，赢得了全班掌声。", "王羲之的《兰亭集序》“行云流水”，堪称天下第一行书。", "面对困难要“见微知著”，及时发现问题的苗头。"],
                correctAnswer: "他每次读名著都“囫囵吞枣”，所以对人物性格分析得非常透彻。",
                hint: "“囫囵吞枣”是贬义词，指读书不加思考笼统吞下，怎么可能分析透彻呢？",
                explanation: "“囫囵吞枣”与“分析透彻”前后矛盾，属于成语褒贬与语义误用。",
                visualAid: .idiomTiles(chars: ["囫", "囵", "吞", "枣"], originNote: "贬义 · 不求甚解")
            )
        ]
    }

    private static func g6GrammarRhetoric() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade6, topic: .g6GrammarRhetoric, badge: "句式转换",
                prompt: "把反问句“难道这不正是我们学习的榜样吗？”改为陈述句，正确的一项是？",
                speechText: "把难道这不正是我们学习的榜样吗改为陈述句",
                options: ["这正是我们学习的榜样。", "这不是我们学习的榜样。", "难道这是我们学习的榜样。", "这怎么会是我们学习的榜样呢？"],
                correctAnswer: "这正是我们学习的榜样。",
                hint: "反问改陈述：去反问词“难道……吗”，否定变肯定（去掉“不”），问号改句号！",
                explanation: "反问句用否定形式表达强烈肯定，改为陈述句即“这正是我们学习的榜样。”",
                visualAid: .sentenceClinic(tag: "反问 ⇄ 陈述", sentence: "难道这不正是我们学习的榜样吗？", highlight: "去反问词 · 否变肯 · 改句号")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6GrammarRhetoric, badge: "转述句",
                prompt: "把直述句改为转述句：妈妈对我说：“明天我带你去图书馆借书。”",
                speechText: "把妈妈对我说明天我带你去图书馆借书改为转述句",
                options: ["妈妈对我说，明天她带我去图书馆借书。", "妈妈对我说，明天我带你去图书馆借书。", "妈妈对我说，明天她带你去图书馆借书。", "妈妈对她说，明天她带我去图书馆借书。"],
                correctAnswer: "妈妈对我说，明天她带我去图书馆借书。",
                hint: "冒号变逗号，去掉双引号，第一人称“我”随说话人变“她”，第二人称“你”随听话人变“我”！",
                explanation: "转述句核心口诀：“一改标点，二改人称，三查通顺”。",
                visualAid: .sentenceClinic(tag: "直述 → 转述", sentence: "妈妈对我说：“明天我带你去……” → 明天她带我去……", highlight: "我→她 · 你→我")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6GrammarRhetoric, badge: "设问与反问",
                prompt: "“什么是合作呢？顾名思义，合作就是互相配合，共同把事情做好。”这句话用了什么修辞？",
                speechText: "什么是合作呢？合作就是互相配合，用了什么修辞？",
                options: ["设问（自问自答）", "反问（明知故问不答）", "夸张", "对比"],
                correctAnswer: "设问（自问自答）",
                hint: "先提出问题，紧接着自己给出回答，引起读者注意与思考！",
                explanation: "自问自答是设问；问而不答、答案已蕴含在问句中才是反问。",
                visualAid: .sentenceClinic(tag: "设问 vs 反问", sentence: "自问自答 ＝ 设问  |  问而不答 ＝ 反问", highlight: "设问")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6GrammarRhetoric, badge: "修辞赏析",
                prompt: "“过了二十三，大家就更忙了，春节眨眼就到了啊。”运用了什么修辞手法？",
                speechText: "春节眨眼就到了啊，运用了什么修辞？",
                options: ["夸张", "排比", "反问", "对偶"],
                correctAnswer: "夸张",
                hint: "出自老舍《北京的春节》，用“眨眼”极力夸大时间过得飞快！",
                explanation: "缩小时间的夸张修辞，生动写出腊月临近春节时忙碌又盼望的心情。",
                visualAid: .sentenceClinic(tag: "修辞巅", sentence: "春节眨眼就到了啊！（时间极度缩短）", highlight: "夸张修辞")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6GrammarRhetoric, badge: "标点活用",
                prompt: "在六年级写作中，不用“说”字也能引出对话。下面哪一句巧妙省去了“说”字？",
                speechText: "哪一句不用说字却巧妙引出了对话？",
                options: ["“太棒了！”她兴奋地拍着巴掌，“这次咱们班拿了第一！”", "她对我说：“太棒了，咱们班拿了第一！”", "他大声说道：“明天记得带画笔。”", "老师说：“请大家打开课本。”"],
                correctAnswer: "“太棒了！”她兴奋地拍着巴掌，“这次咱们班拿了第一！”",
                hint: "统编版六上语文园地重点技巧：用动作、神态替代千篇一律的“说”！",
                explanation: "用“兴奋地拍着巴掌”替代“说”，画面感和情感感染力倍增。",
                visualAid: .sentenceClinic(tag: "写作高分技", sentence: "用动作神态替代“说”，让人物鲜活起来！", highlight: "兴奋地拍着巴掌")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6GrammarRhetoric, badge: "双重否定",
                prompt: "把“我们必须遵守交通规则。”改为语气更强烈的双重否定句，正确的是？",
                speechText: "把我们必须遵守交通规则改为双重否定句",
                options: ["我们不得不遵守交通规则。", "我们不能遵守交通规则。", "我们难道不遵守交通规则吗？", "我们一定遵守交通规则。"],
                correctAnswer: "我们不得不遵守交通规则。",
                hint: "双重否定词常用“不得不、非……不可、没有不”，两个否定相加表强烈肯定！",
                explanation: "“不得不”构成双重否定，增强了语气的坚定程度且未改变原意。",
                visualAid: .sentenceClinic(tag: "双重否定句", sentence: "必须 → 不得不 / 非……不可", highlight: "负负得正 · 语气更强")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6GrammarRhetoric, badge: "分号运用",
                prompt: "六年级《语文园地》重点：下面哪个句子中，**分号（；）**的使用最规范？",
                speechText: "选出分号使用最规范的句子",
                options: ["春风唤醒了嫩芽；夏雨滋润了稻田；秋霜染红了枫叶；冬雪覆盖了大地。", "我喜欢吃苹果；香蕉和橘子。", "今天天气很好；我们去放风筝吧。", "老师走进教室；开始讲课。"],
                correctAnswer: "春风唤醒了嫩芽；夏雨滋润了稻田；秋霜染红了枫叶；冬雪覆盖了大地。",
                hint: "分号用来分隔结构并列、地位平等的多个分句！",
                explanation: "四个并列描写四季的排比分句之间使用分号，层次分明。",
                visualAid: .sentenceClinic(tag: "分号妙用", sentence: "并列分句之间用分号（；），词与词之间用顿号（、）", highlight: "并列分句")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6GrammarRhetoric, badge: "对偶修辞",
                prompt: "“明月别枝惊鹊，清风半夜鸣蝉。”上下句字数相等、词性相对，运用了哪种修辞？",
                speechText: "明月别枝惊鹊，清风半夜鸣蝉，运用了什么修辞？",
                options: ["对偶", "设问", "反问", "夸张"],
                correctAnswer: "对偶",
                hint: "明月对清风，别枝对半夜，惊鹊对鸣蝉，工整优美！",
                explanation: "对偶句音韵和谐、凝练整齐，是古典诗词最迷人的艺术魅力之一。",
                visualAid: .poemScroll(title: "西江月·夜行黄沙道中", author: "宋 · 辛弃疾", line1: "明月别枝惊鹊，", line2: "清风半夜鸣蝉。")
            )
        ]
    }

    private static func g6PoetryFeihua() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade6, topic: .g6PoetryFeihua, badge: "托物言志",
                prompt: "郑燮《竹石》“千磨万击还坚劲，任尔东西南北风”歌颂了竹子怎样的精神？",
                speechText: "千磨万击还坚劲，任尔东西南北风，歌颂了什么精神？",
                options: ["历经磨难依然坚定顽强、绝不屈服的品格", "竹子长得非常快", "山顶风很大适合乘凉", "竹子可以用来制作乐器"],
                correctAnswer: "历经磨难依然坚定顽强、绝不屈服的品格",
                hint: "《石灰吟》《竹石》《马诗》合称统编版六下“托物言志三首古诗”！",
                explanation: "诗人借扎根岩缝、傲立狂风的竹子，抒发自己刚正不阿、百折不挠的志向。",
                visualAid: .poemScroll(title: "竹石", author: "清 · 郑燮", line1: "千磨万击还坚劲，", line2: "任尔东西南北风。")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6PoetryFeihua, badge: "炼字艺术",
                prompt: "王安石《泊船瓜洲》“春风又绿江南岸”中，“绿”字好在哪里？",
                speechText: "春风又绿江南岸中的绿字好在哪里？",
                options: ["化形容词为动词，把看不见的春风写活，满眼盎然生机", "说明江南只有一种绿色", "只是为了凑够七个字", "说明春风吹得特别冷"],
                correctAnswer: "化形容词为动词，把看不见的春风写活，满眼盎然生机",
                hint: "王安石曾先后改过“到、过、入、满”，最后才定为绝妙的“绿”字！",
                explanation: "“绿”字兼有动态感与色彩感，仿佛春风一吹，大地瞬间染满新绿。",
                visualAid: .poemScroll(title: "泊船瓜洲", author: "宋 · 王安石", line1: "春风又绿江南岸，", line2: "明月何时照我还。")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6PoetryFeihua, badge: "飞花令 · 月",
                prompt: "诗词飞花令（含“月”字）：下面哪一句诗的作者是宋代词人辛弃疾？",
                speechText: "飞花令含月字，哪一句是辛弃疾的作品？",
                options: ["明月别枝惊鹊，清风半夜鸣蝉。", "床前明月光，疑是地上霜。", "秦时明月汉时关，万里长征人未还。", "月落乌啼霜满天，江枫渔火对愁眠。"],
                correctAnswer: "明月别枝惊鹊，清风半夜鸣蝉。",
                hint: "选自《西江月·夜行黄沙道中》，词牌名是“西江月”！",
                explanation: "《西江月·夜行黄沙道中》为南宋豪放派词人辛弃疾名作，其余三首分别为李白、王昌龄、张继所作。",
                visualAid: .poemScroll(title: "飞花令 · 「月」", author: "宋 · 辛弃疾", line1: "明月别枝惊鹊，", line2: "清风半夜鸣蝉。")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6PoetryFeihua, badge: "托物言志",
                prompt: "明代于谦《石灰吟》中，表达诗人清白做人、坚守气节的千古名句是？",
                speechText: "石灰吟中表达清白做人的名句是？",
                options: ["粉骨碎身浑不怕，要留清白在人间。", "千锤万凿出深山，烈火焚烧若等闲。", "大漠沙如雪，燕山月似钩。", "咬定青山不放松，立根原在破岩中。"],
                correctAnswer: "粉骨碎身浑不怕，要留清白在人间。",
                hint: "“清白”既指石灰的洁白颜色，更双关高尚纯洁的品格！",
                explanation: "于谦一生刚正清廉，以《石灰吟》明志，令人敬仰。",
                visualAid: .poemScroll(title: "石灰吟", author: "明 · 于谦", line1: "粉骨碎身浑不怕，", line2: "要留清白在人间。")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6PoetryFeihua, badge: "送别诗",
                prompt: "王维《送元二使安西》：“劝君更尽一杯酒，______。”下一句是？",
                speechText: "劝君更尽一杯酒，下一句是什么？",
                options: ["西出阳关无故人", "莫愁前路无知己", "不及汪伦送我情", "孤帆远影碧空尽"],
                correctAnswer: "西出阳关无故人",
                hint: "从此“阳关三叠”成为千古流传的送别曲调！",
                explanation: "真挚深沉的惜别之情融于一杯离别酒中。",
                visualAid: .poemScroll(title: "送元二使安西", author: "唐 · 王维", line1: "劝君更尽一杯酒，", line2: "__________。")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6PoetryFeihua, badge: "飞花令 · 春",
                prompt: "杜甫《春夜喜雨》中，以润物无声赞美春雨细腻无私的名句是？",
                speechText: "春夜喜雨赞美春雨默默滋润万物的名句是？",
                options: ["随风潜入夜，润物细无声。", "好雨知时节，当春乃发生。", "等闲识得东风面，万紫千红总是春。", "春色满园关不住，一枝红杏出墙来。"],
                correctAnswer: "随风潜入夜，润物细无声。",
                hint: "“潜”字写出春雨悄悄降临、默默奉献的美好品格。",
                explanation: "如今常用来赞美像春雨一样默默滋养学生成长的好老师。",
                visualAid: .poemScroll(title: "春夜喜雨", author: "唐 · 杜甫", line1: "随风潜入夜，", line2: "润物细无声。")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6PoetryFeihua, badge: "爱国诗魂",
                prompt: "“人生自古谁无死？留取丹心照汗青。”的作者是南宋民族英雄？",
                speechText: "留取丹心照汗青的作者是谁？",
                options: ["文天祥", "岳飞", "陆游", "辛弃疾"],
                correctAnswer: "文天祥",
                hint: "出自《过零丁洋》，“汗青”指古代用来记事的竹简、史册。",
                explanation: "南宋文天祥誓死不屈，留下光照千秋的爱国名句。",
                visualAid: .poemScroll(title: "过零丁洋", author: "宋 · 文天祥", line1: "人生自古谁无死？", line2: "留取丹心照汗青。")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6PoetryFeihua, badge: "飞花令 · 花",
                prompt: "“等闲识得东风面，万紫千红总是春。”的作者及“东风”含义分别是？",
                speechText: "等闲识得东风面中东风指什么？",
                options: ["宋 · 朱熹 · 春风", "唐 · 杜牧 · 北风", "唐 · 李白 · 台风", "清 · 高鼎 · 秋风"],
                correctAnswer: "宋 · 朱熹 · 春风",
                hint: "出自朱熹《春日》，古诗里“东风”通常指代温暖的春风！",
                explanation: "宋代朱熹《春日》中“东风”即春风，描绘百花争艳的烂漫春光。",
                visualAid: .poemScroll(title: "春日", author: "宋 · 朱熹", line1: "等闲识得东风面，", line2: "万紫千红总是春。")
            )
        ]
    }

    private static func g6WisdomClassic() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade6, topic: .g6WisdomClassic, badge: "文言名篇",
                prompt: "六上《伯牙鼓琴》：“锺子期死，伯牙破琴绝弦，终身不复鼓琴，以为世无足复为鼓琴者。”由此衍生的成语是？",
                speechText: "伯牙鼓琴和锺子期的故事衍生了什么成语？",
                options: ["高山流水（知音难觅）", "滥竽充数", "刻舟求剑", "掩耳盗铃"],
                correctAnswer: "高山流水（知音难觅）",
                hint: "伯牙志在太山与流水，唯有知音锺子期能听懂琴声心意！",
                explanation: "“高山流水”如今用来比喻知音难觅，或形容乐曲高妙动听。",
                visualAid: .poemScroll(title: "伯牙鼓琴", author: "先秦 · 《吕氏春秋》", line1: "巍巍乎若太山，", line2: "汤汤乎若流水。")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6WisdomClassic, badge: "文言启示",
                prompt: "苏轼《书戴嵩画牛》中，牧童指出名画《斗牛图》牛尾画错了，最后总结的名言是？",
                speechText: "书戴嵩画牛最后总结了哪句名言？",
                options: ["耕当问奴，织当问婢。", "知之为知之，不知为不知。", "读书百遍，其义自见。", "己所不欲，勿施于人。"],
                correctAnswer: "耕当问奴，织当问婢。",
                hint: "种田要请教农夫，织布要请教织女——艺术创作与做事要尊重实践经验、虚心向内行请教！",
                explanation: "“耕当问奴，织当问婢”深刻阐明了实践出真知、不迷信权威的道理。",
                visualAid: .poemScroll(title: "书戴嵩画牛", author: "宋 · 苏轼", line1: "古语有云：", line2: "“耕当问奴，织当问婢。”")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6WisdomClassic, badge: "文言名篇",
                prompt: "六下《学弈》中，两人同拜弈秋为师下棋，一人成功一人落后的根本原因是什么？",
                speechText: "学弈中两人学习结果不同的原因是什么？",
                options: ["学习态度不同：一人专心致志，另一人心不在焉", "老师偏心只教了其中一个人", "第二个人天生智力不如第一个人", "下棋的棋盘质量不一样"],
                correctAnswer: "学习态度不同：一人专心致志，另一人心不在焉",
                hint: "“为是其智弗若与？曰：非然也。”",
                explanation: "《学弈》出自《孟子》，告诉我们学习必须专心致志、切忌三心二意。",
                visualAid: .poemScroll(title: "学弈", author: "战国 · 《孟子》", line1: "其一人专心致志，惟弈秋之为听；", line2: "一人虽听之，一心以为有鸿鹄将至。")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6WisdomClassic, badge: "文言思辨",
                prompt: "《两小儿辩日》中，连博学的孔子也“不能决也”，两小儿笑曰“孰为汝多知乎”，这体现了孔子什么品质？",
                speechText: "孔子不能决也体现了什么品质？",
                options: ["实事求是，懂就懂、不懂就不懂的谦虚治学态度", "孔子一点知识也不懂", "孔子不喜欢和小朋友说话", "孔子忘了带书本出门"],
                correctAnswer: "实事求是，懂就懂、不懂就不懂的谦虚治学态度",
                hint: "学无止境，不懂决不强不知以为知，这正是大圣人的胸襟！",
                explanation: "同时赞扬了两小儿善于观察、大胆思辨的精神与孔子实事求是的品格。",
                visualAid: .poemScroll(title: "两小儿辩日", author: "先秦 · 《列子》", line1: "孔子不能决也。", line2: "两小儿笑曰：“孰为汝多知乎？”")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6WisdomClassic, badge: "文言实词",
                prompt: "《学弈》“思援弓缴而射之”与“虽与之俱学”中，两个“之”分别指代？",
                speechText: "思援弓缴而射之，虽与之俱学，两个之分别指什么？",
                options: ["鸿鹄（天鹅） · 专心学习的那个人", "弈秋 · 弓箭", "棋子 · 老师", "天鹅 · 自己"],
                correctAnswer: "鸿鹄（天鹅） · 专心学习的那个人",
                hint: "在文言文里，“之”作代词时要紧盯前面最近出现的事物或人物！",
                explanation: "第一个“之”指代飞来的鸿鹄；第二个“之”指代前面专心致志学棋的同伴。",
                visualAid: .sentenceClinic(tag: "文言“之”字精讲", sentence: "射之（鸿鹄）  |  与之俱学（专心学棋者）", highlight: "结合语境辨代词")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6WisdomClassic, badge: "思辨微阅读",
                prompt: "阅读短文：作者为什么说“真正的读书不是记下多少页，而是让书里的光点亮自己的思考”？",
                speechText: "阅读短文，理解读书的真正意义",
                options: ["读书重在理解、质疑与内化思考，而不仅是机械地刷页数", "读书不需要翻页", "只需要在白天有光的时候看书", "书越薄越好"],
                correctAnswer: "读书重在理解、质疑与内化思考，而不仅是机械地刷页数",
                hint: "对比“走马观花求数量”与“停下来追问思考”。",
                explanation: "短文运用对比与比喻，阐明了深读、善思比单纯追求阅读数量更重要。",
                visualAid: .readingPassage(
                    title: "慢读与深思",
                    body: "有人读书爱比速度，一天翻完两本，合上书却如风过耳畔，什么也留不下。古人说“学而不思则罔”，遇到触动心灵的句子，不妨放慢脚步，写几行批注，多问一个“为什么”。真正的读书不是记下多少页，而是让书里的光点亮自己的思考。"
                )
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6WisdomClassic, badge: "思辨微阅读",
                prompt: "短文中引用孔子名言“学而不思则罔”，这句话的准确意思是？",
                speechText: "学而不思则罔是什么意思？",
                options: ["只读书学习而不动脑思考，就会感到迷茫无所得", "光思考不学习很累", "学习不用看书只靠想", "越学习越容易忘记"],
                correctAnswer: "只读书学习而不动脑思考，就会感到迷茫无所得",
                hint: "“罔（wǎng）”意为迷惑、无所收获。",
                explanation: "《论语》名言“学而不思则罔，思而不学则殆”强调学习与思考必须相辅相成。",
                visualAid: .poemScroll(title: "论语 · 为政", author: "春秋 · 孔子", line1: "学而不思则罔，", line2: "思而不学则殆。")
            ),
            YuwenQuestion(
                grade: .grade6, topic: .g6WisdomClassic, badge: "文言字音",
                prompt: "《伯牙鼓琴》“善哉乎鼓琴，汤汤乎若流水”中，“汤汤”的正确读音和意思是？",
                speechText: "汤汤乎若流水，汤汤怎么读，什么意思？",
                options: ["shāng shāng · 水流大而急的样子", "tāng tāng · 热汤冒气", "shāng shāng · 河水干涸", "dàng dàng · 慢慢流淌"],
                correctAnswer: "shāng shāng · 水流大而急的样子",
                hint: "六年级必考特异读音！绝不读喝汤的 tāng 哦！",
                explanation: "“汤汤”读 shāng shāng，形容大水奔流浩荡的气势。",
                visualAid: .pinyinTone(character: "汤", pinyinDisplay: "shāng shāng", tone: 1, breakdown: "水流浩荡 · 易错读音")
            )
        ]
    }
}
