import Foundation

/// 小学 1–3 年级统编版语文核心题库（竹韵拼音岛 / 杏花识字岛 / 青瓷成语岛）
enum QuestionBankLower {

    static func questions(for topic: UnitTopic) -> [YuwenQuestion] {
        switch topic {
        case .g1PinyinMagic: return g1PinyinMagic()
        case .g1PictographStroke: return g1PictographStroke()
        case .g1WordTreasure: return g1WordTreasure()
        case .g1ChildPoetry: return g1ChildPoetry()
        case .g2RadicalWorkshop: return g2RadicalWorkshop()
        case .g2SimilarChars: return g2SimilarChars()
        case .g2PolyphoneMaze: return g2PolyphoneMaze()
        case .g2VerseSentence: return g2VerseSentence()
        case .g3FableIdioms: return g3FableIdioms()
        case .g3SynonymAntonym: return g3SynonymAntonym()
        case .g3RhetoricIntro: return g3RhetoricIntro()
        case .g3PoemReading: return g3PoemReading()
        default: return []
        }
    }

    // MARK: - 一年级：竹韵拼音岛

    private static func g1PinyinMagic() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade1, topic: .g1PinyinMagic, badge: "拼音声调",
                prompt: "“春风”的“春”正确拼音是哪一个？",
                speechText: "春风的春",
                options: ["chūn", "cūn", "chēn", "chǔn"],
                correctAnswer: "chūn",
                hint: "“春”是翘舌音 ch，第一声平平的哦！",
                explanation: "“春”读 chūn，声母是翘舌音 ch，韵母是 un，声调为第一声（阴平）。",
                visualAid: .pinyinTone(character: "春", pinyinDisplay: "ch + ūn = ?", tone: 1, breakdown: "翘舌音 ch · 第一声")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1PinyinMagic, badge: "整体认读",
                prompt: "下面哪一个是“整体认读音节”，不用拼读直接读？",
                speechText: "选出整体认读音节",
                options: ["yuán", "bā", "mǎ", "fēi"],
                correctAnswer: "yuán",
                hint: "整体认读音节共有 16 个，包括 zhi、chi、shi、ri、zi、ci、si、yi、wu、yu、ye、yue、yuan、yin、yun、ying。",
                explanation: "yuan（yuán）是整体认读音节，其余 bā、mǎ、fēi 都是两拼音节。",
                visualAid: .pinyinTone(character: "圆", pinyinDisplay: "yuán", tone: 2, breakdown: "整体认读音节 · 第二声")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1PinyinMagic, badge: "标调歌",
                prompt: "按照拼音标调歌，“流水”的“流”声调应该标在哪个字母上？",
                speechText: "流水的流，声调标在哪个字母上？",
                options: ["liú（标在 u 上）", "líu（标在 i 上）", "liū（第一声）", "lúi（顺序相反）"],
                correctAnswer: "liú（标在 u 上）",
                hint: "记住口诀：“有 a 不放过，没 a 找 o e，i u 并列标在后”！",
                explanation: "i 和 u 并列在一起时，声调标在后面的字母上，所以“流”写作 liú。",
                visualAid: .pinyinTone(character: "流", pinyinDisplay: "l + iú", tone: 2, breakdown: "i u 并列标在后")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1PinyinMagic, badge: "拼写规则",
                prompt: "声母 q 和韵母 ǘ 相拼组成“水渠”的“渠”，正确拼写是？",
                speechText: "声母 q 和韵母 ü 相拼，水渠的渠怎么写？",
                options: ["qú", "qǘ", "jú", "jǘ"],
                correctAnswer: "qú",
                hint: "口诀：小 ü 见了 j、q、x，擦掉眼泪笑嘻嘻！",
                explanation: "小 ü 与 j、q、x 相拼时去掉上面两点，因此 q + ǘ 写作 qú。",
                visualAid: .pinyinTone(character: "渠", pinyinDisplay: "q + ǘ = ?", tone: 2, breakdown: "j q x 见 ü 去两点")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1PinyinMagic, badge: "平翘舌音",
                prompt: "“竹子”的“竹”声母是平舌音还是翘舌音？选出正确读音。",
                speechText: "竹子的竹",
                options: ["zhú", "zú", "zhū", "zhǔ"],
                correctAnswer: "zhú",
                hint: "小熊猫爱吃竹子，“竹”要卷起舌头读第二声。",
                explanation: "“竹”读 zhú，声母是翘舌音 zh，第二声（阳平）。",
                visualAid: .pinyinTone(character: "竹", pinyinDisplay: "zh + ú", tone: 2, breakdown: "翘舌音 zh · 第二声")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1PinyinMagic, badge: "前后鼻音",
                prompt: "“风景”的“风”正确读音是哪一项？",
                speechText: "风景的风",
                options: ["fēng", "fēn", "fěng", "féng"],
                correctAnswer: "fēng",
                hint: "“风”是后鼻音 eng，发音时气流从鼻腔出来。",
                explanation: "“风”读 fēng，后鼻韵母 eng，第一声。",
                visualAid: .pinyinTone(character: "风", pinyinDisplay: "f + ēng", tone: 1, breakdown: "后鼻音 eng · 第一声")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1PinyinMagic, badge: "三拼音节",
                prompt: "下面哪个音节是“三拼音节”（声母 + 介母 + 韵母）？",
                speechText: "选出三拼音节",
                options: ["huā（花）", "shān（山）", "yuè（月）", "niǎo（鸟）"],
                correctAnswer: "huā（花）",
                hint: "看看哪一个中间藏着介母 u 或 i，后面还有韵母 a / o。",
                explanation: "huā 由声母 h + 介母 u + 韵母 ā 组成，是标准的三拼音节。",
                visualAid: .pinyinTone(character: "花", pinyinDisplay: "h - u - ā", tone: 1, breakdown: "声母 + 介母 + 韵母")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1PinyinMagic, badge: "声调判断",
                prompt: "“大树”的“树”读第几声？",
                speechText: "大树的树",
                options: ["第四声（shù）", "第一声（shū）", "第二声（shú）", "第三声（shǔ）"],
                correctAnswer: "第四声（shù）",
                hint: "第四声从高到低重重落下，读“树（shù）”。",
                explanation: "“树”读 shù，第四声（去声）。",
                visualAid: .pinyinTone(character: "树", pinyinDisplay: "shù", tone: 4, breakdown: "第四声 · 去声")
            )
        ]
    }

    private static func g1PictographStroke() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade1, topic: .g1PictographStroke, badge: "笔画笔顺",
                prompt: "汉字“火”共有 4 画，它的第一笔是什么？",
                speechText: "汉字火的第一笔是什么？",
                options: ["点（丶）", "撇（丿）", "捺（㇏）", "竖（丨）"],
                correctAnswer: "点（丶）",
                hint: "写“火”字要先写两边的小火星，再写中间的“人”哦！",
                explanation: "“火”的笔顺是：点、撇、撇、捺，第一笔是左上方的点。",
                visualAid: .radicalSplit(leftPart: "丶", rightPart: "丿丿㇏", resultChar: "火", ruleNote: "先两点（点、短撇），再写人")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1PictographStroke, badge: "会意造字",
                prompt: "“太阳（日）”和“月亮（月）”合在一起，组成哪个表示光亮的字？",
                speechText: "日和月合在一起是什么字？",
                options: ["明", "晴", "早", "星"],
                correctAnswer: "明",
                hint: "“日月明，田力男，小大尖，小土尘”！",
                explanation: "“明”是经典的会意字，日、月同辉即为明亮。",
                visualAid: .radicalSplit(leftPart: "日", rightPart: "月", resultChar: "?", ruleNote: "日月同辉 · 会意字")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1PictographStroke, badge: "象形字源",
                prompt: "古人画三座相连的山峰，演变出了下面哪个汉字？",
                speechText: "三座山峰演变出了哪个汉字？",
                options: ["山", "水", "石", "土"],
                correctAnswer: "山",
                hint: "中间高、两边低，像连绵起伏的三座峰峦。",
                explanation: "“山”是典型的象形字，甲骨文就像三座耸立的山峰。",
                visualAid: .radicalSplit(leftPart: "象形", rightPart: "三峰", resultChar: "山", ruleNote: "笔顺：竖、竖折、竖（共3画）")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1PictographStroke, badge: "笔顺规则",
                prompt: "汉字“山”一共有 3 画，正确的第一笔是？",
                speechText: "山字的第一笔是什么？",
                options: ["中间的竖", "左边的竖折", "右边的竖", "底部的横"],
                correctAnswer: "中间的竖",
                hint: "对称字常遵循“先中间后两边”的规则。",
                explanation: "“山”的正确笔顺是：竖（中）、竖折（左下）、竖（右）。",
                visualAid: .radicalSplit(leftPart: "先中", rightPart: "后两旁", resultChar: "山", ruleNote: "竖 → 竖折 → 竖")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1PictographStroke, badge: "汉字结构",
                prompt: "写全包围结构的“国”“回”“园”时，遵循什么笔顺规则？",
                speechText: "全包围结构的字遵循什么笔顺规则？",
                options: ["先外后里再封口", "先里后外再封口", "先封口再写里面", "从下往上写"],
                correctAnswer: "先外后里再封口",
                hint: "就像建房子：先立起墙，把家具搬进去，最后关上门！",
                explanation: "全包围结构的汉字遵循“先外后里再封口”的笔顺规则。",
                visualAid: .radicalSplit(leftPart: "囗", rightPart: "玉", resultChar: "国", ruleNote: "先外 → 后里 → 最后封底横")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1PictographStroke, badge: "会意识字",
                prompt: "两个人靠在一棵树旁休息，对应的会意字是哪一个？",
                speechText: "人靠着木头休息是什么字？",
                options: ["休", "林", "从", "森"],
                correctAnswer: "休",
                hint: "单人旁“亻”加上“木”（大树）。",
                explanation: "“休”由“亻”和“木”组成，表示人倚靠树旁歇息，本义为休息。",
                visualAid: .radicalSplit(leftPart: "亻", rightPart: "木", resultChar: "?", ruleNote: "人倚树旁 · 休息")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1PictographStroke, badge: "笔画数",
                prompt: "汉字“风”一共有几画？",
                speechText: "风字一共有几画？",
                options: ["4 画", "3 画", "5 画", "6 画"],
                correctAnswer: "4 画",
                hint: "一笔撇，二笔横斜钩，三笔撇，四笔点。",
                explanation: "“风”共 4 画：撇、横斜钩、撇、点。",
                visualAid: .radicalSplit(leftPart: "几", rightPart: "ㄨ", resultChar: "风", ruleNote: "横斜钩是一笔写成哦")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1PictographStroke, badge: "汉字结构",
                prompt: "“小”和“土”上下拼在一起，组成的会意字是什么？",
                speechText: "小和土组成什么字？",
                options: ["尘", "尖", "地", "坐"],
                correctAnswer: "尘",
                hint: "细小的泥土飘在空中就是灰尘。",
                explanation: "“小土尘”，表示细微的灰尘，是常见的上下结构会意字。",
                visualAid: .radicalSplit(leftPart: "小", rightPart: "土", resultChar: "?", ruleNote: "细小的泥土")
            )
        ]
    }

    private static func g1WordTreasure() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade1, topic: .g1WordTreasure, badge: "量词搭配",
                prompt: "下面括号里填哪个量词最恰当？一（ ）翠竹",
                speechText: "一什么翠竹？",
                options: ["丛", "条", "只", "头"],
                correctAnswer: "丛",
                hint: "许多竹子聚在一起生长，常用“一丛翠竹”。",
                explanation: "统编版《场景歌》：“一孔石桥，一丛翠竹，一群飞鸟。”",
                visualAid: .sentenceClinic(tag: "量词百宝箱", sentence: "一孔石桥，一（ ）翠竹，一群飞鸟。", highlight: "翠竹")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1WordTreasure, badge: "反义词",
                prompt: "“正”的反义词是下面哪一个字？",
                speechText: "正的反义词是什么？",
                options: ["反", "直", "大", "多"],
                correctAnswer: "反",
                hint: "一年级《对韵歌》与《大小多少》中常考反义词：正对反、开对关。",
                explanation: "“正”和“反”是一组互为相反的反义词。",
                visualAid: .sentenceClinic(tag: "反义词对对碰", sentence: "长对短，开对关，正对（ ）。", highlight: "正对（ ）")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1WordTreasure, badge: "量词搭配",
                prompt: "选出最准确的量词：一（ ）小河，一（ ）星星",
                speechText: "一条小河，一颗星星",
                options: ["条 · 颗", "只 · 个", "座 · 条", "头 · 朵"],
                correctAnswer: "条 · 颗",
                hint: "弯弯长长的河用“条”，圆小闪亮的星星用“颗”。",
                explanation: "细长物体常用“条”（一条小河），颗粒状闪亮物体常用“颗”（一颗星星）。",
                visualAid: .sentenceClinic(tag: "量词巧搭", sentence: "一（ ）清澈的小河，一（ ）闪亮的星星。", highlight: "小河 / 星星")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1WordTreasure, badge: "反义词",
                prompt: "诗句“远看山有色，近听水无声”里藏着哪两组反义词？",
                speechText: "远看山有色，近听水无声，藏着哪两组反义词？",
                options: ["远—近、有—无", "山—水、色—声", "看—听、山—水", "远—色、近—声"],
                correctAnswer: "远—近、有—无",
                hint: "意思完全相反的字才叫反义词哦！",
                explanation: "“远”和“近”相反，“有”和“无”相反，是古诗《画》里的经典反义词。",
                visualAid: .poemScroll(title: "画", author: "传统谜语诗", line1: "远看山有色，", line2: "近听水无声。")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1WordTreasure, badge: "叠词运用",
                prompt: "“弯弯的月儿像小船”中，“弯弯的”还可以用来形容什么？",
                speechText: "弯弯的还可以形容什么？",
                options: ["弯弯的小路", "弯弯的方桌", "弯弯的铅笔盒", "弯弯的课本"],
                correctAnswer: "弯弯的小路",
                hint: "想想哪个事物是弯曲优美的线条。",
                explanation: "“弯弯的小路”“弯弯的小河”都是形象生动的叠词搭配。",
                visualAid: .sentenceClinic(tag: "生动叠词", sentence: "弯弯的月儿小小的船，还有弯弯的（ ）。", highlight: "弯弯的")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1WordTreasure, badge: "季节词语",
                prompt: "下面哪组词语全部都是描写“春天”的？",
                speechText: "哪组词语全部描写春天？",
                options: ["春回大地 · 柳绿花红", "烈日炎炎 · 荷花满池", "金桂飘香 · 层林尽染", "冰天雪地 · 寒风刺骨"],
                correctAnswer: "春回大地 · 柳绿花红",
                hint: "柳树发绿、鲜花盛开正是生机勃勃的春天。",
                explanation: "“春回大地、柳绿花红”描写春天；其余三项分别描写夏、秋、冬。",
                visualAid: .idiomTiles(chars: ["柳", "绿", "花", "红"], originNote: "一年级下册《春夏秋冬》")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1WordTreasure, badge: "量词判断",
                prompt: "“一匹马、一架飞机、一艘军舰”中的三个量词全部使用正确吗？",
                speechText: "一匹马、一架飞机、一艘军舰，量词都正确吗？",
                inputMode: .trueFalse,
                options: ["完全正确", "有错误"],
                correctAnswer: "完全正确",
                hint: "马用“匹”，飞机用“架”，大船军舰用“艘”。",
                explanation: "三个量词搭配全部规范准确！",
                visualAid: .sentenceClinic(tag: "量词判断", sentence: "一匹马 · 一架飞机 · 一艘军舰", highlight: "匹 / 架 / 艘")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1WordTreasure, badge: "词语分类",
                prompt: "下面四个词语中，哪一个不是描写天气或自然现象的？",
                speechText: "选出不是描写天气或自然现象的词语",
                options: ["书包", "雷电", "阵雨", "霜冻"],
                correctAnswer: "书包",
                hint: "看看哪一样是我们背着去上学的文具用品。",
                explanation: "雷电、阵雨、霜冻都是自然天气现象，“书包”属于学习用品。",
                visualAid: .sentenceClinic(tag: "词语归类", sentence: "雷电 · 阵雨 · 霜冻 · 书包", highlight: "找出不同类")
            )
        ]
    }

    private static func g1ChildPoetry() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade1, topic: .g1ChildPoetry, badge: "古诗背诵",
                prompt: "唐代骆宾王的《咏鹅》中，“白毛浮绿水”的下一句是？",
                speechText: "白毛浮绿水，下一句是什么？",
                options: ["红掌拨清波", "曲项向天歌", "低头思故乡", "粒粒皆辛苦"],
                correctAnswer: "红掌拨清波",
                hint: "想想白鹅红红的脚掌在水里划水的画面。",
                explanation: "“白毛浮绿水，红掌拨清波”写出大白鹅悠闲戏水的动态美。",
                visualAid: .poemScroll(title: "咏鹅", author: "唐 · 骆宾王", line1: "白毛浮绿水，", line2: "__________。")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1ChildPoetry, badge: "古诗理解",
                prompt: "李白《静夜思》中，“举头望明月，低头思故乡”表达了诗人怎样的感情？",
                speechText: "举头望明月，低头思故乡，表达了什么感情？",
                options: ["思念故乡", "喜爱下雪", "庆祝丰收", "赞美瀑布"],
                correctAnswer: "思念故乡",
                hint: "“思故乡”就是深深想念自己的家乡呀！",
                explanation: "《静夜思》通过望月低头，真挚表达了游子对故乡的深深思念。",
                visualAid: .poemScroll(title: "静夜思", author: "唐 · 李白", line1: "举头望明月，", line2: "低头思故乡。")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1ChildPoetry, badge: "古诗填空",
                prompt: "《春晓》：“夜来风雨声，______知多少。”括号里应填？",
                speechText: "夜来风雨声，什么知多少？",
                options: ["花落", "鸟飞", "叶黄", "雪飘"],
                correctAnswer: "花落",
                hint: "夜里刮风下雨，春天绽放的花瓣纷纷飘落。",
                explanation: "孟浩然《春晓》：“夜来风雨声，花落知多少。”",
                visualAid: .poemScroll(title: "春晓", author: "唐 · 孟浩然", line1: "夜来风雨声，", line2: "（  ）知多少。")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1ChildPoetry, badge: "古诗常识",
                prompt: "“谁知盘中餐，粒粒皆辛苦”告诉我们要养成什么好习惯？",
                speechText: "谁知盘中餐，粒粒皆辛苦，告诉我们要怎么做？",
                options: ["爱惜粮食，不浪费", "早睡早起多运动", "下雨天要带雨伞", "夏天多喝白开水"],
                correctAnswer: "爱惜粮食，不浪费",
                hint: "“盘中餐”指碗里的米饭，每一粒都来之不易。",
                explanation: "唐代李绅《悯农（其二）》教导我们尊重劳动、珍惜每一粒粮食。",
                visualAid: .poemScroll(title: "悯农（其二）", author: "唐 · 李绅", line1: "谁知盘中餐，", line2: "粒粒皆辛苦。")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1ChildPoetry, badge: "标点符号",
                prompt: "“春天的花朵真美呀（ ）”句末应该加什么标点符号？",
                speechText: "春天的花朵真美呀，句末加什么标点？",
                options: ["感叹号（！）", "问号（？）", "逗号（，）", "顿号（、）"],
                correctAnswer: "感叹号（！）",
                hint: "带有“真……呀”这样强烈赞美感叹语气，要用感叹号！",
                explanation: "表达赞美、喜悦、惊叹等强烈情感的感叹句，句末使用感叹号“！”。",
                visualAid: .sentenceClinic(tag: "标点小能手", sentence: "春天的花朵真美呀（ ）", highlight: "真美呀")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1ChildPoetry, badge: "古诗接龙",
                prompt: "《江南》：“江南可采莲，莲叶何田田。鱼戏莲叶间……”中，“田田”形容莲叶？",
                speechText: "江南可采莲，莲叶何田田，田田形容什么？",
                options: ["茂盛鲜碧的样子", "枯黄掉落的样子", "很小很少的样子", "长在山顶的样子"],
                correctAnswer: "茂盛鲜碧的样子",
                hint: "一片片圆圆大大的荷叶挨挨挤挤铺满池塘。",
                explanation: "“田田”形容荷叶茂密繁盛、连成一片的鲜亮模样。",
                visualAid: .poemScroll(title: "江南", author: "汉乐府", line1: "江南可采莲，", line2: "莲叶何田田。")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1ChildPoetry, badge: "标点符号",
                prompt: "“小燕子为什么飞得这么低呢（ ）”句末应加哪个标点？",
                speechText: "小燕子为什么飞得这么低呢？",
                options: ["问号（？）", "句号（。）", "感叹号（！）", "逗号（，）"],
                correctAnswer: "问号（？）",
                hint: "句中有“为什么……呢”，是在提出一个疑问哦！",
                explanation: "表示提问的疑问句句末必须使用问号“？”。",
                visualAid: .sentenceClinic(tag: "标点小能手", sentence: "小燕子为什么飞得这么低呢（ ）", highlight: "为什么……呢")
            ),
            YuwenQuestion(
                grade: .grade1, topic: .g1ChildPoetry, badge: "谜语诗",
                prompt: "“远看山有色，近听水无声。春去花还在，人来鸟不惊。”这首诗写的是什么？",
                speechText: "春去花还在，人来鸟不惊，写的是什么？",
                options: ["一幅画", "一面镜子", "一只风筝", "一扇窗户"],
                correctAnswer: "一幅画",
                hint: "春天过去了花还没谢，人走近鸟也不怕，因为它们是画在纸上的！",
                explanation: "这首一年级经典诗名为《画》，字字扣住图画的特点。",
                visualAid: .poemScroll(title: "猜猜诗题", author: "经典童诗", line1: "春去花还在，", line2: "人来鸟不惊。")
            )
        ]
    }

    // MARK: - 二年级：杏花识字岛

    private static func g2RadicalWorkshop() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade2, topic: .g2RadicalWorkshop, badge: "偏旁表义",
                prompt: "“江、河、湖、海”都有“氵（三点水）”，说明它们大多和什么有关？",
                speechText: "江河湖海都有三点水，说明它们和什么有关？",
                options: ["水", "树木", "火焰", "金属"],
                correctAnswer: "水",
                hint: "三点水“氵”就是由“水”字演变来的偏旁。",
                explanation: "形声字的形旁表意义，三点水旁汉字多与水或液体有关。",
                visualAid: .radicalSplit(leftPart: "氵", rightPart: "工/可/胡/每", resultChar: "海", ruleNote: "三点水 · 与水有关")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2RadicalWorkshop, badge: "偏旁辨析",
                prompt: "“火字旁（火）”和“四点底（灬）”的字（如烧、烤、煎、煮）大多和什么有关？",
                speechText: "火字旁和四点底的字大多和什么有关？",
                options: ["火或加热", "雨雪天气", "花草树木", "虫鱼鸟兽"],
                correctAnswer: "火或加热",
                hint: "“灬”其实就是“火”字放在字底时的变形哦！",
                explanation: "二年级下册《语文园地》重点：“火”与“灬”均与火或烹煮加热有关。",
                visualAid: .radicalSplit(leftPart: "火 / 灬", rightPart: "烧 烤 煎 煮", resultChar: "煮", ruleNote: "四点底是“火”的变形")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2RadicalWorkshop, badge: "偏旁拼字",
                prompt: "给“包”字加上哪个偏旁，可以变成“吃得很（ ）”的字？",
                speechText: "给包字加哪个偏旁变成吃饱的饱？",
                options: ["饣（食字旁）→ 饱", "氵（三点水）→ 泡", "扌（提手旁）→ 抱", "⻊（足字旁）→ 跑"],
                correctAnswer: "饣（食字旁）→ 饱",
                hint: "吃饭和食物有关，所以用食字旁“饣”！",
                explanation: "有饭能吃“饱”（饣），有水把茶“泡”（氵），有手轻轻“抱”（扌），有足快快“跑”（⻊）。",
                visualAid: .radicalSplit(leftPart: "?", rightPart: "包", resultChar: "饱", ruleNote: "有饭能吃饱 · 形声字")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2RadicalWorkshop, badge: "偏旁规律",
                prompt: "带“贝”字旁的字（如财、赚、赔、购）在古代大多和什么有关？",
                speechText: "带贝字旁的字大多和什么有关？",
                options: ["钱财与交易", "大海里的鱼", "高大的山峰", "织布和衣服"],
                correctAnswer: "钱财与交易",
                hint: "古人曾把漂亮的贝壳当作钱币来买东西！",
                explanation: "统编版二年级下册《“贝”的故事》：古人用贝壳作货币，所以“贝”字旁多与钱财有关。",
                visualAid: .radicalSplit(leftPart: "贝", rightPart: "才 / 勾 / 兼", resultChar: "财", ruleNote: "古代以贝为币 · 与钱财有关")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2RadicalWorkshop, badge: "偏旁对比",
                prompt: "“补、袜、衫、被”的偏旁是“衤（衣字旁）”，它比“礻（示字旁）”多几点？",
                speechText: "衣字旁和示字旁有什么区别？",
                options: ["衣字旁有两点，示字旁只有一点", "示字旁有两点，衣字旁只有一点", "两点都一样", "衣字旁没有点"],
                correctAnswer: "衣字旁有两点，示字旁只有一点",
                hint: "“衣”字有衣袖，多一撇一点；“礼、神、福”是示字旁只有一点！",
                explanation: "衣字旁“衤”两点（与衣物有关），示字旁“礻”一点（与礼仪祭祀有关）。",
                visualAid: .radicalSplit(leftPart: "衤 vs 礻", rightPart: "补被 vs 礼福", resultChar: "补", ruleNote: "衣字旁两点 · 示字旁一点")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2RadicalWorkshop, badge: "部首查字",
                prompt: "用部首查字法查“枫”字，应该先查哪个部首，再查几画？",
                speechText: "查枫字先查什么部首，再查几画？",
                options: ["木字旁，再查 4 画", "风字旁，再查 4 画", "木字旁，再查 8 画", "几字旁，再查 6 画"],
                correctAnswer: "木字旁，再查 4 画",
                hint: "“枫”是树木，查“木”字旁，剩下右边“风”有 4 画。",
                explanation: "“枫”部首为“木”，除去部首余下“风”共 4 画。",
                visualAid: .radicalSplit(leftPart: "木", rightPart: "风（4画）", resultChar: "枫", ruleNote: "部首查字法：先部首，后余画")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2RadicalWorkshop, badge: "偏旁表义",
                prompt: "“柳、柏、松、桐”都是木字旁，“提、拔、拍、捉”都是提手旁，这种造字法叫？",
                speechText: "一半表意义、一半表读音的造字法叫什么？",
                options: ["形声字", "纯数字", "标点符号", "拟声词"],
                correctAnswer: "形声字",
                hint: "形旁表意思，声旁表读音，汉字里最多就是它！",
                explanation: "形声字由表示意义范畴的“形旁”和表示读音线索的“声旁”组成。",
                visualAid: .radicalSplit(leftPart: "形旁（表意）", rightPart: "声旁（表音）", resultChar: "桐", ruleNote: "木表树木 · 同表读音")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2RadicalWorkshop, badge: "偏旁辨析",
                prompt: "“冻、冷、冰、凉”的偏旁“冫（两点水）”通常表示什么意思？",
                speechText: "两点水的字通常和什么有关？",
                options: ["寒冷或冰雪", "温暖的阳光", "奔跑的动物", "香甜的食物"],
                correctAnswer: "寒冷或冰雪",
                hint: "冷冰冰的两点水，比三点水少一点，代表结冰和寒冷！",
                explanation: "两点水“冫”古字形像冰裂纹，多与寒冷、冰雪相关。",
                visualAid: .radicalSplit(leftPart: "冫", rightPart: "东/令/水/京", resultChar: "冰", ruleNote: "两点水 · 与寒冷冰雪有关")
            )
        ]
    }

    private static func g2SimilarChars() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade2, topic: .g2SimilarChars, badge: "青字家族",
                prompt: "“河水（ ）（ ），天气（ ）朗，我的心（ ）真好！”依次填入？",
                speechText: "河水清清，天气晴朗，我的心情真好",
                options: ["清 · 晴 · 情", "晴 · 清 · 情", "情 · 晴 · 清", "清 · 请 · 睛"],
                correctAnswer: "清 · 晴 · 情",
                hint: "河水用三点水“清”，天气有太阳用日字旁“晴”，心情用竖心旁“情”。",
                explanation: "按形旁表义区分：清（水清）、晴（日晴）、情（心情）。",
                visualAid: .radicalSplit(leftPart: "氵 / 日 / 忄", rightPart: "青", resultChar: "晴", ruleNote: "看偏旁，辩“青”家兄弟")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2SimilarChars, badge: "同音辨析",
                prompt: "“请你（ ）这里等我，明天我们（ ）一起去公园。”依次填入？",
                speechText: "请你在这里等我，明天我们再一起去公园",
                options: ["在 · 再", "再 · 在", "在 · 在", "再 · 再"],
                correctAnswer: "在 · 再",
                hint: "表示地点用“在”（存在这里），表示“又一次”用“再”（再见、再来）。",
                explanation: "“在”表处所或正在进行；“再”表重复、又一次。",
                visualAid: .sentenceClinic(tag: "同音双胞胎", sentence: "请你（ ）这里等我，明天我们（ ）一起去公园。", highlight: "在 vs 再")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2SimilarChars, badge: "同音辨析",
                prompt: "“请大家回到自己的（ ）位上（ ）好。”括号里依次填？",
                speechText: "回到自己的座位上坐好",
                options: ["座 · 坐", "坐 · 座", "做 · 坐", "座 · 作"],
                correctAnswer: "座 · 坐",
                hint: "名词“座位”有广字头（像房子里的位置），动词“坐下”是两个人坐在土上。",
                explanation: "“座”多作名词（座位、一座山）；“坐”是动词（坐下、请坐）。",
                visualAid: .sentenceClinic(tag: "同音双胞胎", sentence: "请大家回到自己的（ ）位上（ ）好。", highlight: "座 vs 坐")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2SimilarChars, badge: "同音辨析",
                prompt: "“我先（ ）完语文（ ）业，再去帮妈妈（ ）家务。”依次填入？",
                speechText: "做完语文作业，再做家务",
                options: ["做 · 作 · 做", "作 · 做 · 作", "做 · 做 · 作", "坐 · 作 · 做"],
                correctAnswer: "做 · 作 · 做",
                hint: "具体动作（做题、做饭、做家务）常用“做”；固定词语“作业、作文、作品”用“作”。",
                explanation: "做完、做家务用“做”；作业、作文用“作”。",
                visualAid: .sentenceClinic(tag: "同音双胞胎", sentence: "（ ）完语文（ ）业，再去（ ）家务。", highlight: "做 vs 作")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2SimilarChars, badge: "形近分辨",
                prompt: "“出门时别忘了（ ）红领巾，再（ ）上一瓶温水。”依次填入？",
                speechText: "戴红领巾，带上一瓶温水",
                options: ["戴 · 带", "带 · 戴", "代 · 带", "戴 · 代"],
                correctAnswer: "戴 · 带",
                hint: "穿戴在头、颈、手上的物品用“戴”（戴帽、戴红领巾）；随身携带用“带”。",
                explanation: "佩戴在身上用“戴”，随身拿着用“带”。",
                visualAid: .sentenceClinic(tag: "形近辨析", sentence: "（ ）红领巾，再（ ）上一瓶温水。", highlight: "戴 vs 带")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2SimilarChars, badge: "同音辨析",
                prompt: "“花（ ）里的白杨树高大挺拔，画一个大大的（ ）圈。”依次填入？",
                speechText: "花园和圆圈",
                options: ["园 · 圆", "圆 · 园", "原 · 圆", "园 · 元"],
                correctAnswer: "园 · 圆",
                hint: "有围墙种花草的地方是“园”（花园、校园）；表示形状是“圆”（圆圈、汤圆）。",
                explanation: "“园”指园地场所，“圆”指圆形、圆满。",
                visualAid: .radicalSplit(leftPart: "囗+元 / 员", rightPart: "场所 vs 形状", resultChar: "园", ruleNote: "花园用园 · 圆圈用圆")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2SimilarChars, badge: "形近字",
                prompt: "“已、己、巳”三个字长得真像！哪一句里填“已”最正确？",
                speechText: "哪一句填已经的已最正确？",
                options: ["天色（ ）经暗下来了。", "自己的事情自（ ）做。", "他是（ ）时出生的。", "知（ ）知彼，百战不殆。"],
                correctAnswer: "天色（ ）经暗下来了。",
                hint: "口诀：张口己（自己），半口已（已经），闭口巳（巳时）。",
                explanation: "“已经”的“已”竖弯钩出头一半；“自己”“知己”用不封口的“己”。",
                visualAid: .sentenceClinic(tag: "三胞胎口诀", sentence: "张口“己”，半口“已”，全封“巳”。", highlight: "已经 / 自己")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2SimilarChars, badge: "同音字",
                prompt: "选出同音字“进”和“近”全部使用正确的一句话：",
                speechText: "选出进和近使用正确的一项",
                options: ["走近一看，小鹿正走进树林里。", "走进一看，小鹿正走近树林里。", "远进闻名，更近一步。", "放学后我们走近教室写作业。"],
                correctAnswer: "走近一看，小鹿正走进树林里。",
                hint: "表示距离不远用“近”（远近、走近）；表示向前或向里移动用“进”（前进、走进）。",
                explanation: "“走近”指缩短距离靠近，“走进”指进入树林内部，搭配准确。",
                visualAid: .sentenceClinic(tag: "进 vs 近", sentence: "走近（靠近）一看，小鹿正走进（进入）树林里。", highlight: "距离用近 · 进入用进")
            )
        ]
    }

    private static func g2PolyphoneMaze() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade2, topic: .g2PolyphoneMaze, badge: "多音字",
                prompt: "“一行白鹭上青天”中的“行”应该读什么音？",
                speechText: "一行白鹭上青天，行读什么？",
                options: ["háng", "xíng", "héng", "xìng"],
                correctAnswer: "háng",
                hint: "表示排成一排、一列时读 háng；表示走路、行动时读 xíng。",
                explanation: "“一行”表示成排成列，读 yī háng。",
                visualAid: .pinyinTone(character: "行", pinyinDisplay: "háng / xíng", tone: 2, breakdown: "排成队列读 háng")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2PolyphoneMaze, badge: "多音字",
                prompt: "“草长莺飞二月天”中的“长”读哪个音？",
                speechText: "草长莺飞二月天，长读什么？",
                options: ["zhǎng（生长）", "cháng（长度）", "zhàng", "chǎng"],
                correctAnswer: "zhǎng（生长）",
                hint: "春天小草慢慢发芽长大，这里表示“生长”。",
                explanation: "表示生长、成长时读 zhǎng，所以读 cǎo zhǎng yīng fēi。",
                visualAid: .pinyinTone(character: "长", pinyinDisplay: "zhǎng / cháng", tone: 3, breakdown: "生长读 zhǎng · 长度读 cháng")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2PolyphoneMaze, badge: "多音字",
                prompt: "“好客的老乡摘下最甜的葡萄”中，“好客”的“好”怎么读？",
                speechText: "好客的好读第几声？",
                options: ["hào（第四声，喜爱）", "hǎo（第三声，美好）", "hāo", "háo"],
                correctAnswer: "hào（第四声，喜爱）",
                hint: "“好客”就是喜爱招待客人，“爱好、好奇”的“好”都读第四声！",
                explanation: "表示喜爱、喜欢时读 hào，如好客、爱好、好学。",
                visualAid: .pinyinTone(character: "好", pinyinDisplay: "hào / hǎo", tone: 4, breakdown: "喜爱读 hào · 优良读 hǎo")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2PolyphoneMaze, badge: "多音字",
                prompt: "“教室里响起优美的音乐，大家乐得拍起手来。”两个“乐”依次读？",
                speechText: "音乐和乐得拍起手来",
                options: ["yuè · lè", "lè · yuè", "yuè · yuè", "lè · lè"],
                correctAnswer: "yuè · lè",
                hint: "和曲子、乐器有关读 yuè；和开心快乐有关读 lè。",
                explanation: "“音乐”读 yīn yuè，“乐得”表示开心，读 lè。",
                visualAid: .pinyinTone(character: "乐", pinyinDisplay: "yuè / lè", tone: 4, breakdown: "曲调读 yuè · 开心读 lè")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2PolyphoneMaze, badge: "多音字",
                prompt: "“春天农民伯伯把饱满的种子种进土里。”两个“种”依次读？",
                speechText: "把种子种进土里",
                options: ["zhǒng · zhòng", "zhòng · zhǒng", "zhǒng · zhǒng", "zhòng · zhòng"],
                correctAnswer: "zhǒng · zhòng",
                hint: "名词“种子”读第三声 zhǒng，动词“种植”读第四声 zhòng。",
                explanation: "名词种子、种类读 zhǒng；动作栽种读 zhòng。",
                visualAid: .pinyinTone(character: "种", pinyinDisplay: "zhǒng / zhòng", tone: 3, breakdown: "名物读 zhǒng · 栽种读 zhòng")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2PolyphoneMaze, badge: "多音字",
                prompt: "“大水淹没了低洼的庄稼，可大家没有放弃希望。”两个“没”依次读？",
                speechText: "淹没和没有",
                options: ["mò · méi", "méi · mò", "mò · mò", "méi · méi"],
                correctAnswer: "mò · méi",
                hint: "水漫过、沉下去读 mò（淹没、出没）；表示“无”读 méi（没有）。",
                explanation: "“淹没”读 yān mò，“没有”读 méi yǒu。",
                visualAid: .pinyinTone(character: "没", pinyinDisplay: "mò / méi", tone: 4, breakdown: "漫过沉下读 mò · 无读 méi")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2PolyphoneMaze, badge: "多音字",
                prompt: "“这块石头太重了，我们重新想个办法称一称吧！”两个“重”依次读？",
                speechText: "太重了和重新想办法",
                options: ["zhòng · chóng", "chóng · zhòng", "zhòng · zhòng", "chóng · chóng"],
                correctAnswer: "zhòng · chóng",
                hint: "表示重量大读 zhòng；表示再来一次、重复读 chóng。",
                explanation: "“太重”指分量大读 zhòng，“重新”指再一次读 chóng。",
                visualAid: .pinyinTone(character: "重", pinyinDisplay: "zhòng / chóng", tone: 4, breakdown: "分量读 zhòng · 重复读 chóng")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2PolyphoneMaze, badge: "多音字",
                prompt: "“奶奶发现镜子里自己又多了一根白头发。”两个“发”依次读？",
                speechText: "发现和白头发",
                options: ["fā · fà", "fà · fā", "fā · fā", "fà · fà"],
                correctAnswer: "fā · fà",
                hint: "只有和头发、毛发相关时才读第四声 fà（轻声读 tóu fa）。",
                explanation: "“发现、出发”读 fā；“头发、理发”的本音读 fà。",
                visualAid: .pinyinTone(character: "发", pinyinDisplay: "fā / fà", tone: 1, breakdown: "出发发现 fā · 毛发读 fà")
            )
        ]
    }

    private static func g2VerseSentence() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade2, topic: .g2VerseSentence, badge: "古诗哲理",
                prompt: "王之涣《登鹳雀楼》中，告诉我们“站得高才能看得远”的名句是？",
                speechText: "登鹳雀楼中告诉我们站得高看得远的名句是？",
                options: ["欲穷千里目，更上一层楼。", "白日依山尽，黄河入海流。", "举头望明月，低头思故乡。", "两个黄鹂鸣翠柳，一行白鹭上青天。"],
                correctAnswer: "欲穷千里目，更上一层楼。",
                hint: "想要看尽千里之外的美景，就要再往高处走一层楼。",
                explanation: "“欲穷千里目，更上一层楼”蕴含不断进取、开拓眼界的人生哲理。",
                visualAid: .poemScroll(title: "登鹳雀楼", author: "唐 · 王之涣", line1: "欲穷千里目，", line2: "更上一层楼。")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2VerseSentence, badge: "古诗填空",
                prompt: "李白《望庐山瀑布》：“飞流直下三千尺，______。”",
                speechText: "飞流直下三千尺，下一句是什么？",
                options: ["疑是银河落九天", "遥看瀑布挂前川", "日照香炉生紫烟", "门泊东吴万里船"],
                correctAnswer: "疑是银河落九天",
                hint: "诗人把飞泻的瀑布想象成天上的银河落了下来！",
                explanation: "“飞流直下三千尺，疑是银河落九天”运用夸张与比喻展现瀑布雄姿。",
                visualAid: .poemScroll(title: "望庐山瀑布", author: "唐 · 李白", line1: "飞流直下三千尺，", line2: "__________。")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2VerseSentence, badge: "古诗词语",
                prompt: "清代高鼎《村居》：“儿童散学归来早，忙趁东风放纸鸢。”中，“纸鸢”指什么？",
                speechText: "忙趁东风放纸鸢，纸鸢指什么？",
                options: ["风筝", "纸船", "灯笼", "书签"],
                correctAnswer: "风筝",
                hint: "春天趁着东风在空旷草地上高高放飞的玩具！",
                explanation: "古代称风筝为“纸鸢”，形状常似展翅的鹞鹰。",
                visualAid: .poemScroll(title: "村居", author: "清 · 高鼎", line1: "儿童散学归来早，", line2: "忙趁东风放纸鸢。")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2VerseSentence, badge: "古诗色彩",
                prompt: "杜甫《绝句》“两个黄鹂鸣翠柳，一行白鹭上青天”一共写到了几种颜色？",
                speechText: "两个黄鹂鸣翠柳，一行白鹭上青天，写了几种颜色？",
                options: ["4 种（黄、翠、白、青）", "2 种（黄、白）", "3 种（黄、绿、蓝）", "1 种（翠）"],
                correctAnswer: "4 种（黄、翠、白、青）",
                hint: "找找诗句里表示颜色的字：黄、翠、白、青。",
                explanation: "黄鹂、翠柳、白鹭、青天，四种明快色彩相映成趣。",
                visualAid: .poemScroll(title: "绝句", author: "唐 · 杜甫", line1: "两个黄鹂鸣翠柳，", line2: "一行白鹭上青天。")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2VerseSentence, badge: "连词成句",
                prompt: "把词语排成一句通顺的话：①美丽的 ②公园里 ③开满了 ④鲜花",
                speechText: "把美丽的、公园里、开满了、鲜花排成通顺的话",
                options: ["公园里开满了美丽的鲜花。", "鲜花公园里开满了美丽的。", "美丽的公园里鲜花开满了。", "开满了公园里美丽的鲜花。"],
                correctAnswer: "公园里开满了美丽的鲜花。",
                hint: "遵循“什么地方 + 怎么样 + 什么东西”的语序。",
                explanation: "“公园里开满了美丽的鲜花。”语序自然流畅，主宾清晰。",
                visualAid: .sentenceClinic(tag: "连词成句", sentence: "①美丽的  ②公园里  ③开满了  ④鲜花", highlight: "地点 + 动作 + 事物")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2VerseSentence, badge: "童话道理",
                prompt: "二年级课文《坐井观天》里，青蛙和小鸟争论天有多大，这个故事告诉我们？",
                speechText: "坐井观天告诉我们什么道理？",
                options: ["看问题要眼界开阔，不能自以为是", "青蛙应该搬到树上去住", "天真的只有井口那么大", "小鸟飞得太累了说错了话"],
                correctAnswer: "看问题要眼界开阔，不能自以为是",
                hint: "青蛙一直坐在井底，只看到井口大的一片天，就以为天只有那么大。",
                explanation: "“坐井观天”比喻目光短浅、见识狭隘，提醒我们要走出局限多观察世界。",
                visualAid: .idiomTiles(chars: ["坐", "井", "观", "天"], originNote: "二年级上册寓言故事")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2VerseSentence, badge: "礼貌用语",
                prompt: "向图书馆老师借书时，下面哪句话最有礼貌、表达最清楚？",
                speechText: "向老师借书怎么说最有礼貌？",
                options: ["老师您好，请问我可以借阅这本《绘本古诗》吗？谢谢您！", "喂，把那本古诗书拿给我看看。", "我要这本，快点借给我。", "这本书不错，我直接拿走了。"],
                correctAnswer: "老师您好，请问我可以借阅这本《绘本古诗》吗？谢谢您！",
                hint: "使用“您好、请问、可以……吗、谢谢”等商量礼貌用语。",
                explanation: "口语交际“商量与请求”要求态度诚恳、称呼得体、语气礼貌。",
                visualAid: .sentenceClinic(tag: "口语交际", sentence: "善用礼貌词：您好 · 请问 · 谢谢", highlight: "商量与请求")
            ),
            YuwenQuestion(
                grade: .grade2, topic: .g2VerseSentence, badge: "古诗作者",
                prompt: "《望庐山瀑布》和《静夜思》的作者都是被称为“诗仙”的唐代大诗人，他是？",
                speechText: "被称为诗仙的唐代大诗人是谁？",
                options: ["李白", "杜甫", "白居易", "苏轼"],
                correctAnswer: "李白",
                hint: "浪漫豪放的盛唐诗人，字太白。",
                explanation: "李白被后人尊称为“诗仙”，杜甫被称为“诗圣”。",
                visualAid: .poemScroll(title: "诗人名片", author: "盛唐 · 诗仙", line1: "床前明月光，", line2: "飞流直下三千尺。")
            )
        ]
    }

    // MARK: - 三年级：青瓷成语岛

    private static func g3FableIdioms() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade3, topic: .g3FableIdioms, badge: "寓言成语",
                prompt: "宋国农夫捡到一只撞树桩而死的兔子后，就丢下农具天天守在树旁，这个成语是？",
                speechText: "农夫丢下农具天天守在树桩旁等兔子，是什么成语？",
                options: ["守株待兔", "画蛇添足", "掩耳盗铃", "刻舟求剑"],
                correctAnswer: "守株待兔",
                hint: "“株”指树桩，“待”指等待。",
                explanation: "《守株待兔》出自《韩非子》，告诫我们不要把偶然当作必然，不能妄想不劳而获。",
                visualAid: .idiomTiles(chars: ["守", "株", "?", "兔"], originNote: "统编版三下 · 文言寓言")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3FableIdioms, badge: "寓言成语",
                prompt: "有人画好了蛇，得意之下多画了几只脚，反而输掉了比赛。这个成语比喻做了多余的事反而弄巧成拙：",
                speechText: "画好了蛇却多画了脚，是什么成语？",
                options: ["画蛇添足", "南辕北辙", "井底之蛙", "杞人忧天"],
                correctAnswer: "画蛇添足",
                hint: "蛇本来没有脚，添上脚就不是蛇了！",
                explanation: "“画蛇添足”比喻多此一举，反而不恰当。",
                visualAid: .idiomTiles(chars: ["画", "蛇", "添", "?"], originNote: "出自《战国策》")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3FableIdioms, badge: "寓言道理",
                prompt: "“掩耳盗铃”这个成语故事讽刺了哪种可笑的行为？",
                speechText: "掩耳盗铃讽刺了什么行为？",
                options: ["自己欺骗自己，以为捂住耳朵别人也听不见", "做事太心急把铃铛弄丢了", "耳朵不好听不见声音", "忘记把门锁上"],
                correctAnswer: "自己欺骗自己，以为捂住耳朵别人也听不见",
                hint: "捂住自己的耳朵，铃铛响的时候别人照样听得一清二楚！",
                explanation: "“掩耳盗铃”比喻自欺欺人，明明掩盖不住却偏要设法掩盖。",
                visualAid: .idiomTiles(chars: ["掩", "耳", "盗", "铃"], originNote: "出自《吕氏春秋》")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3FableIdioms, badge: "寓言成语",
                prompt: "宝剑掉进江里，楚人却在正在航行的船舷上刻记号想靠岸后再捞，这个成语是？",
                speechText: "在船舷刻记号捞宝剑，是什么成语？",
                options: ["刻舟求剑", "亡羊补牢", "揠苗助长", "杯弓蛇影"],
                correctAnswer: "刻舟求剑",
                hint: "船已经开走了，宝剑却留在原地，不知变通！",
                explanation: "“刻舟求剑”比喻拘泥固执、不懂得根据变化了的情况灵活处理问题。",
                visualAid: .idiomTiles(chars: ["刻", "舟", "?", "剑"], originNote: "不知随情况变通")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3FableIdioms, badge: "成语补全",
                prompt: "“南（ ）北辙”：想去南方却把车往北赶，括号里应该填哪个字？",
                speechText: "南辕北辙的辕字怎么写？",
                options: ["辕", "圆", "园", "原"],
                correctAnswer: "辕",
                hint: "古代马车车厢前面驾牲口的两根直木叫车“辕”，所以是车字旁！",
                explanation: "“南辕北辙”比喻行动和目的正好相反，“辕”是车字旁。",
                visualAid: .idiomTiles(chars: ["南", "?", "北", "辙"], originNote: "行动与目标背道而驰")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3FableIdioms, badge: "成语辨析",
                prompt: "“亡羊补牢”中的“亡”和“牢”分别是什么意思？",
                speechText: "亡羊补牢的亡和牢分别是什么意思？",
                options: ["丢失 · 羊圈", "死亡 · 牢房", "忘记 · 牢固", "逃跑 · 监狱"],
                correctAnswer: "丢失 · 羊圈",
                hint: "羊从破洞跑丢了，赶紧把羊圈修补结实还不算晚！",
                explanation: "“亡”意为丢失、逃跑，“牢”指关牲口的圈栏。比喻出了差错及时补救还不晚。",
                visualAid: .idiomTiles(chars: ["亡", "羊", "补", "牢"], originNote: "知错就改，犹未为晚")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3FableIdioms, badge: "成语故事",
                prompt: "因为担心天会塌下来而整天吃不下饭、睡不着觉，比喻毫无必要的忧虑，这个成语是？",
                speechText: "担心天塌下来，比喻不必要的忧虑，是什么成语？",
                options: ["杞人忧天", "滥竽充数", "叶公好龙", "自相矛盾"],
                correctAnswer: "杞人忧天",
                hint: "故事讲的是古代杞国有一个爱胡思乱想的人。",
                explanation: "“杞人忧天”出自《列子》，比喻缺乏根据、毫无必要的担忧。",
                visualAid: .idiomTiles(chars: ["杞", "人", "忧", "?"], originNote: "出自《列子·天瑞》")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3FableIdioms, badge: "成语故事",
                prompt: "不会吹竽的南郭先生混在三百人的乐队里装模作样领取薪水，这个成语是？",
                speechText: "南郭先生混在乐队里装模作样是什么成语？",
                options: ["滥竽充数", "画龙点睛", "对牛弹琴", "狐假虎威"],
                correctAnswer: "滥竽充数",
                hint: "“竽”是一种古代簧管乐器，没有真本领混在行家里面充数。",
                explanation: "“滥竽充数”告诫我们要脚踏实地学真本领，不能弄虚作假。",
                visualAid: .idiomTiles(chars: ["滥", "?", "充", "数"], originNote: "学真本领，莫充数")
            )
        ]
    }

    private static func g3SynonymAntonym() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade3, topic: .g3SynonymAntonym, badge: "词语积累",
                prompt: "下面哪一组词语全部都是“AABC 式”四字词语？",
                speechText: "哪一组全部是 AABC 式词语？",
                options: ["源源不断 · 津津有味 · 念念不忘", "高高兴兴 · 干干净净 · 整整齐齐", "无忧无虑 · 无边无际 · 自由自在", "金灿灿 · 绿油油 · 红彤彤"],
                correctAnswer: "源源不断 · 津津有味 · 念念不忘",
                hint: "AABC 式指前两个字相同、后两个字不同。",
                explanation: "源源不断、津津有味、念念不忘均为典型 AABC 式；其余三项分别是 AABB、ABAC、ABB 式。",
                visualAid: .idiomTiles(chars: ["津", "津", "有", "味"], originNote: "AABC 式叠词结构")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3SynonymAntonym, badge: "四季词语",
                prompt: "统编版三年级“描写秋天”的四字词语中，哪一组完全准确？",
                speechText: "哪一组都是描写秋天的四字词语？",
                options: ["秋高气爽 · 层林尽染 · 五谷丰登", "草长莺飞 · 春暖花开 · 万紫千红", "骄阳似火 · 蝉鸣阵阵 · 挥汗如雨", "寒冬腊月 · 大雪纷飞 · 滴水成冰"],
                correctAnswer: "秋高气爽 · 层林尽染 · 五谷丰登",
                hint: "秋天枫叶红了、庄稼成熟丰收、天空高远清爽！",
                explanation: "秋高气爽、层林尽染、五谷丰登、果实累累都是统编版三上必背秋日词语。",
                visualAid: .idiomTiles(chars: ["层", "林", "尽", "染"], originNote: "三上第二单元 · 秋日词库")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3SynonymAntonym, badge: "反义词",
                prompt: "《陶罐和铁罐》中，与铁罐“傲慢”相反、用来形容陶罐品格的词是？",
                speechText: "傲慢的反义词是什么？",
                options: ["谦虚", "骄傲", "轻蔑", "恼怒"],
                correctAnswer: "谦虚",
                hint: "陶罐温和有礼、虚心不自满。",
                explanation: "“傲慢”的反义词是“谦虚”，两者构成鲜明对比。",
                visualAid: .sentenceClinic(tag: "近反义词", sentence: "铁罐（傲慢） ⇄ 陶罐（   ）", highlight: "反义对比")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3SynonymAntonym, badge: "近义词",
                prompt: "“我仔细观察了牵牛花开放的过程。”句子里“仔细”的近义词是？",
                speechText: "仔细的近义词是什么？",
                options: ["认真", "马虎", "粗心", "匆忙"],
                correctAnswer: "认真",
                hint: "意思相近的词叫近义词，马虎和粗心是反义词哦。",
                explanation: "“仔细”与“认真、细致”是近义词。",
                visualAid: .sentenceClinic(tag: "近义词辨析", sentence: "我仔细（＝认真）观察了牵牛花开放的过程。", highlight: "仔细")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3SynonymAntonym, badge: "含数字成语",
                prompt: "下面哪个成语里藏着“两个数字”，而且形容四面八方人很多或很热闹？",
                speechText: "选出含有两个数字的成语",
                options: ["四通八达", "秋风习习", "鸦雀无声", "绚丽多彩"],
                correctAnswer: "四通八达",
                hint: "三年级必背含数字成语：百发百中、四面八方、四通八达、七上八下。",
                explanation: "“四通八达”含“四”和“八”，形容道路畅通，通向各个方向。",
                visualAid: .idiomTiles(chars: ["四", "通", "八", "达"], originNote: "数字成语 · 统编版三上")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3SynonymAntonym, badge: "近义辨析",
                prompt: "“教室里立刻恢复了（ ），大家专心地听老师讲故事。”填哪个词最恰当？",
                speechText: "教室里立刻恢复了什么？",
                options: ["安静", "平静", "镇静", "幽静"],
                correctAnswer: "安静",
                hint: "形容环境没有吵闹声音用“安静”；形容水面或心情无波澜常用“平静”。",
                explanation: "“安静”侧重没有声音喧哗，最适合教室环境。",
                visualAid: .sentenceClinic(tag: "精准用词", sentence: "教室里立刻恢复了（ ），湖面非常（平静）。", highlight: "安静 vs 平静")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3SynonymAntonym, badge: "AABB 叠词",
                prompt: "“清晨的阳光洒在林间小道上，树叶长得（ ）的。”填入哪个 AABB 词最贴切？",
                speechText: "树叶长得密密层层的",
                options: ["密密层层", "吞吞吐吐", "零零散散", "稀稀拉拉"],
                correctAnswer: "密密层层",
                hint: "《美丽的小兴安岭》里形容森林树叶茂密遮天蔽日的经典叠词！",
                explanation: "“密密层层”生动表现森林枝叶繁茂、一层压着一层的景象。",
                visualAid: .idiomTiles(chars: ["密", "密", "层", "层"], originNote: "三上《美丽的小兴安岭》")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3SynonymAntonym, badge: "含身体部位成语",
                prompt: "“提心吊胆、面红耳赤、手忙脚乱”这些成语的共同特点是？",
                speechText: "提心吊胆、面红耳赤、手忙脚乱有什么共同特点？",
                options: ["都含有身体器官名称", "都含有动物名称", "都含有季节名称", "都是描写风景的"],
                correctAnswer: "都含有身体器官名称",
                hint: "心、胆、面、耳、手、脚都是人体的部位！",
                explanation: "统编版三上第一单元语文园地专项：含身体部位的成语生动刻画人的神态动作。",
                visualAid: .idiomTiles(chars: ["面", "红", "耳", "赤"], originNote: "含身体部位的成语")
            )
        ]
    }

    private static func g3RhetoricIntro() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade3, topic: .g3RhetoricIntro, badge: "修辞识别",
                prompt: "“一片片银杏叶像一把把小扇子，扇哪扇哪，扇走了夏天的炎热。”运用了什么修辞手法？",
                speechText: "银杏叶像一把把小扇子，运用了什么修辞？",
                options: ["比喻", "排比", "反问", "设问"],
                correctAnswer: "比喻",
                hint: "把“银杏叶”比作“小扇子”，句中有比喻词“像”！",
                explanation: "本体是银杏叶，喻体是小扇子，运用生动形象的比喻修辞。",
                visualAid: .sentenceClinic(tag: "修辞小画家", sentence: "一片片银杏叶像一把把小扇子。", highlight: "银杏叶 → 小扇子")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3RhetoricIntro, badge: "修辞识别",
                prompt: "“湿润的东风走过荒野，在竹林中吹着口笛。”这句话运用了什么修辞手法？",
                speechText: "东风走过荒野，吹着口笛，运用了什么修辞？",
                options: ["拟人", "夸张", "对偶", "反问"],
                correctAnswer: "拟人",
                hint: "“走过”“吹着口笛”都是人才会做的动作，赋予了东风人的情态！",
                explanation: "把东风当作人来写，赋予人的动作，这就是拟人修辞。",
                visualAid: .sentenceClinic(tag: "修辞小画家", sentence: "湿润的东风走过荒野，在竹林中吹着口笛。", highlight: "走过 · 吹着口笛")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3RhetoricIntro, badge: "比喻陷阱",
                prompt: "下面哪一句话**不是**比喻句？",
                speechText: "下面哪一句话不是比喻句？",
                options: ["他长得真像他的爸爸。", "平静的湖面宛如一面大镜子。", "夜空的繁星仿佛颗颗宝石。", "弯弯的彩虹像一座七彩桥。"],
                correctAnswer: "他长得真像他的爸爸。",
                hint: "比喻必须是“两种不同类事物”的相似！儿子和爸爸是同类（都是人），只是长得相似哦。",
                explanation: "有“像”字不一定是比喻句！“长得像爸爸”是同类比较，不是比喻。",
                visualAid: .sentenceClinic(tag: "火眼金睛辨比喻", sentence: "有“像”字 ≠ 一定是比喻句（须是不同类事物）", highlight: "同类比较不是比喻")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3RhetoricIntro, badge: "修辞识别",
                prompt: "“公园里的花开了：有的像害羞的小姑娘，有的像展开的笑脸，有的像吹响的小喇叭。”除了比喻，还用了什么修辞？",
                speechText: "有的像……有的像……有的像……，还用了什么修辞？",
                options: ["排比", "反问", "设问", "引用"],
                correctAnswer: "排比",
                hint: "三个及以上结构相同、语气一致的“有的像……”连在一起！",
                explanation: "三个结构相似的“有的像……”并列构成排比，增强节奏感与画面感。",
                visualAid: .sentenceClinic(tag: "修辞小画家", sentence: "有的像……，有的像……，有的像……。", highlight: "三组结构相同并列")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3RhetoricIntro, badge: "修辞仿写",
                prompt: "把“牵牛花开了”改成生动的拟人句，下面哪一项改得最好？",
                speechText: "把牵牛花开了改成拟人句",
                options: ["凌晨四点，牵牛花吹起了紫色的小喇叭。", "清晨，很多紫色的牵牛花都开放了。", "牵牛花是一种非常漂亮的紫色植物。", "牵牛花比旁边的月季花开得早。"],
                correctAnswer: "凌晨四点，牵牛花吹起了紫色的小喇叭。",
                hint: "选自统编版三下《花钟》，让牵牛花像小乐手一样“吹起小喇叭”！",
                explanation: "“吹起小喇叭”赋予牵牛花人的动作与神采，是绝妙的拟人句。",
                visualAid: .sentenceClinic(tag: "课文金句", sentence: "凌晨四点，牵牛花吹起了紫色的小喇叭。", highlight: "吹起小喇叭")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3RhetoricIntro, badge: "拟人识别",
                prompt: "“橘子、柿子你挤我碰，争着要人们去摘呢！”这句话把水果写活了，用了什么修辞？",
                speechText: "橘子柿子你挤我碰，争着要人们去摘，用了什么修辞？",
                options: ["拟人", "夸张", "排比", "反问"],
                correctAnswer: "拟人",
                hint: "“你挤我碰”“争着”写出水果像顽皮的小朋友一样可爱。",
                explanation: "将橘子、柿子人格化，属于典型的拟人修辞。",
                visualAid: .sentenceClinic(tag: "课文金句", sentence: "橘子、柿子你挤我碰，争着要人们去摘呢！", highlight: "你挤我碰 · 争着")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3RhetoricIntro, badge: "比喻赏析",
                prompt: "苏轼《饮湖上初晴后雨》“欲把西湖比西子，淡妆浓抹总相宜”把西湖比作？",
                speechText: "欲把西湖比西子，把西湖比作什么？",
                options: ["古代美女西施", "一面明镜", "一匹锦缎", "一幅水墨画"],
                correctAnswer: "古代美女西施",
                hint: "“西子”是春秋时期绝代佳人西施的雅称。",
                explanation: "诗人以西施的淡妆浓抹比喻西湖晴天与雨天不同的美态，贴切动人。",
                visualAid: .poemScroll(title: "饮湖上初晴后雨", author: "宋 · 苏轼", line1: "欲把西湖比西子，", line2: "淡妆浓抹总相宜。")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3RhetoricIntro, badge: "标点提示语",
                prompt: "对话中提示语在中间时，后面用什么标点？“别怕，”妈妈笑着说（ ）“再试一次一定行！”",
                speechText: "提示语在中间，笑着说后面用什么标点？",
                options: ["逗号（，）", "冒号（：）", "句号（。）", "问号（？）"],
                correctAnswer: "逗号（，）",
                hint: "记住标点口诀：提示语在前用冒号，在后用句号，在中间用逗号！",
                explanation: "提示语位于人物两段对话中间时，提示语后必须使用逗号。",
                visualAid: .sentenceClinic(tag: "对话标点法则", sentence: "“别怕，”妈妈笑着说，“再试一次一定行！”", highlight: "提示语在中间 → 逗号")
            )
        ]
    }

    private static func g3PoemReading() -> [YuwenQuestion] {
        [
            YuwenQuestion(
                grade: .grade3, topic: .g3PoemReading, badge: "古诗关键字",
                prompt: "杜牧《山行》“停车坐爱枫林晚，霜叶红于二月花”中，“坐”的意思是？",
                speechText: "停车坐爱枫林晚中的坐是什么意思？",
                options: ["因为", "坐下", "座位", "乘坐"],
                correctAnswer: "因为",
                hint: "停下马车不是为了坐着，而是“因为”喜爱傍晚如火的枫林！",
                explanation: "古汉语中“坐”常作“因为”解，是三年级必考高频古诗字义。",
                visualAid: .poemScroll(title: "山行", author: "唐 · 杜牧", line1: "停车坐爱枫林晚，", line2: "霜叶红于二月花。")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3PoemReading, badge: "传统节日诗",
                prompt: "王安石《元日》“爆竹声中一岁除，春风送暖入屠苏”描写的是哪个传统节日？",
                speechText: "元日描写的是哪个传统节日？",
                options: ["春节（农历正月初一）", "中秋节", "端午节", "重阳节"],
                correctAnswer: "春节（农历正月初一）",
                hint: "放爆竹、饮屠苏酒、换新桃符（春联）正是过大年！",
                explanation: "古代“元日”即农历正月初一（春节）。",
                visualAid: .poemScroll(title: "元日", author: "宋 · 王安石", line1: "爆竹声中一岁除，", line2: "春风送暖入屠苏。")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3PoemReading, badge: "微阅读理解",
                prompt: "阅读短文：作者为什么称竹林是“天然的绿色音乐厅”？",
                speechText: "阅读短文，回答作者为什么称竹林为天然的绿色音乐厅？",
                options: ["微风吹过竹叶沙沙作响，溪水叮咚伴奏，山雀清脆歌唱", "竹林里建了一座大舞台和音响", "竹林里种满了可以做笛子的树木", "人们每天都到竹林里弹钢琴"],
                correctAnswer: "微风吹过竹叶沙沙作响，溪水叮咚伴奏，山雀清脆歌唱",
                hint: "回到短文里找写“声音”的句子！",
                explanation: "短文从听觉描写竹叶沙沙、溪水叮咚、山雀啼鸣，组成了大自然的乐章。",
                visualAid: .readingPassage(
                    title: "竹林音乐厅",
                    body: "清晨的竹林是一座天然的绿色音乐厅。微风轻轻拂过，千万片翠竹叶“沙沙”地摇曳低语；石缝间奔流的小溪“叮咚”作响，仿佛在打着欢快的节拍；几只山雀跃上竹梢，放开嗓子清脆地歌唱。听着这首大自然的交响曲，人的心一下子安静了下来。"
                )
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3PoemReading, badge: "微阅读理解",
                prompt: "阅读短文：短文第一句话“清晨的竹林是一座天然的绿色音乐厅”在全文中起什么作用？",
                speechText: "第一句话在全文中起什么作用？",
                options: ["中心句，总领全段内容", "结尾总结句", "过渡句", "举例子说明"],
                correctAnswer: "中心句，总领全段内容",
                hint: "后面每一句都在围绕“音乐厅”展开描写，这是三年级阅读核心考点“总—分”结构！",
                explanation: "段首总起句即这段话的中心句，后文围绕它分述竹叶、溪水、山雀的声音。",
                visualAid: .readingPassage(
                    title: "竹林音乐厅",
                    body: "清晨的竹林是一座天然的绿色音乐厅。微风轻轻拂过，千万片翠竹叶“沙沙”地摇曳低语；石缝间奔流的小溪“叮咚”作响，仿佛在打着欢快的节拍；几只山雀跃上竹梢，放开嗓子清脆地歌唱。"
                )
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3PoemReading, badge: "微阅读细节",
                prompt: "阅读短文：翠鸟能稳稳停在苇秆上又闪电般捕鱼，靠的是什么特点？",
                speechText: "翠鸟捕鱼靠的是什么特点？",
                options: ["小爪子紧紧抓住苇秆，眼神锐利、动作敏捷如箭", "体型巨大、翅膀很重", "在水里游得非常慢", "喜欢和鱼儿做朋友"],
                correctAnswer: "小爪子紧紧抓住苇秆，眼神锐利、动作敏捷如箭",
                hint: "从短文中找到描写翠鸟动作和眼神的关键词。",
                explanation: "短文用“蹬开”“像箭一样飞过去”突出翠鸟眼尖手快的捕鱼绝技。",
                visualAid: .readingPassage(
                    title: "林间小渔夫",
                    body: "翠鸟一身碧蓝羽毛，一双透亮灵活的眼睛紧紧盯着水面。它的小爪子牢牢抓住苇秆，一动不动。突然，一条小鱼悄悄浮出水面吐了个泡泡，翠鸟蹬开苇秆，像箭一样飞过去，叼起小鱼，贴着水面一下子飞远了，只有苇秆还在轻轻摇晃。"
                )
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3PoemReading, badge: "古诗季节",
                prompt: "苏轼《赠刘景文》“一年好景君须记，最是橙黄橘绿时”赞美的是哪个季节？",
                speechText: "最是橙黄橘绿时赞美的是哪个季节？",
                options: ["深秋初冬（硕果累累的秋末）", "早春二月", "炎炎盛夏", "腊月寒冬"],
                correctAnswer: "深秋初冬（硕果累累的秋末）",
                hint: "橙子金黄、橘子青绿，正是丰收喜人的深秋时节！",
                explanation: "诗人勉励友人珍惜秋末硕果累累的好时光，充满乐观向上的情怀。",
                visualAid: .poemScroll(title: "赠刘景文", author: "宋 · 苏轼", line1: "一年好景君须记，", line2: "最是橙黄橘绿时。")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3PoemReading, badge: "传统佳节",
                prompt: "王维《九月九日忆山东兄弟》“遥知兄弟登高处，遍插茱萸少一人”写的是？",
                speechText: "登高、插茱萸写的是哪个传统节日？",
                options: ["重阳节（农历九月初九）", "清明节", "元宵节", "中秋节"],
                correctAnswer: "重阳节（农历九月初九）",
                hint: "诗题已经悄悄给出日期啦：“九月九日”！",
                explanation: "农历九月初九为重阳节，传统习俗有登高、赏菊、插茱萸、敬老。",
                visualAid: .poemScroll(title: "九月九日忆山东兄弟", author: "唐 · 王维", line1: "遥知兄弟登高处，", line2: "遍插茱萸少一人。")
            ),
            YuwenQuestion(
                grade: .grade3, topic: .g3PoemReading, badge: "微阅读词义",
                prompt: "短文最后一句“只有苇秆还在轻轻摇晃”衬托出了什么？",
                speechText: "只有苇秆还在轻轻摇晃衬托出了什么？",
                options: ["翠鸟起飞捕鱼的速度极快", "这根苇秆快要折断了", "当天刮起了很大的狂风", "翠鸟飞累了想歇息"],
                correctAnswer: "翠鸟起飞捕鱼的速度极快",
                hint: "翠鸟早就飞远了，苇秆才刚停不下来地晃动，反衬出它速度惊人！",
                explanation: "通过侧面描写苇秆余颤，巧妙烘托翠鸟动作迅捷无比。",
                visualAid: .readingPassage(
                    title: "林间小渔夫",
                    body: "翠鸟蹬开苇秆，像箭一样飞过去，叼起小鱼，贴着水面一下子飞远了，只有苇秆还在轻轻摇晃，水波还在荡漾。"
                )
            )
        ]
    }
}
