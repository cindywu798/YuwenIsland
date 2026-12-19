import Foundation

/// 互动田字格练字字库条目
struct CalligraphyCharacter: Identifiable, Hashable {
    let id: String
    let character: String
    let pinyin: String
    let grade: GradeLevel
    let radical: String
    let structure: String
    let strokeCount: Int
    let strokeOrderHint: String
    let words: [String]
    let sampleSentence: String
    let writingTip: String
}

/// 古诗词单句（支持拼音注音与遮字背诵关键词）
struct PoemLine: Identifiable, Hashable {
    var id: String { text }
    let text: String
    let pinyin: String
    let maskPart: String
}

/// 统编版小学必背古诗词条目
struct PoemEntry: Identifiable, Hashable {
    let id: String
    let title: String
    let dynasty: String
    let author: String
    let grade: GradeLevel
    let themeTag: String
    let keywords: [String]
    let lines: [PoemLine]
    let translation: String
    let appreciation: String

    var fullPlainText: String {
        "\(title)，\(dynasty)，\(author)。" + lines.map { $0.text }.joined()
    }
}

/// 语音报听写词语条目
struct DictationWord: Identifiable, Hashable {
    let id: String
    let word: String
    let pinyin: String
    let grade: GradeLevel
    let meaning: String
    let exampleSentence: String
    let cautionTip: String
    let distractorOptions: [String]
}

/// 精选小学 1–6 年级田字格练字、必背古诗词与报听写内容库
enum YuwenContentCatalog {

    // MARK: - 36 个小学 1–6 年级必写高频汉字（田字格描红）

    static let calligraphyChars: [CalligraphyCharacter] = [
        // 一年级
        CalligraphyCharacter(
            id: "c_g1_1", character: "春", pinyin: "chūn", grade: .grade1,
            radical: "日", structure: "上下结构", strokeCount: 9,
            strokeOrderHint: "横、横、横、撇、捺、竖、横折、横、横",
            words: ["春天", "春风", "立春"],
            sampleSentence: "春风吹绿了河岸上的小柳树。",
            writingTip: "上部三横紧凑，撇捺舒展盖住下方的“日”。"
        ),
        CalligraphyCharacter(
            id: "c_g1_2", character: "明", pinyin: "míng", grade: .grade1,
            radical: "日", structure: "左右结构", strokeCount: 8,
            strokeOrderHint: "竖、横折、横、横、撇、横折钩、横、横",
            words: ["明天", "明亮", "明白"],
            sampleSentence: "太阳和月亮在一起，天空多明亮呀！",
            writingTip: "左窄短、右宽长，“日”字偏上，“月”字撇画穿插。"
        ),
        CalligraphyCharacter(
            id: "c_g1_3", character: "竹", pinyin: "zhú", grade: .grade1,
            radical: "竹", structure: "左右结构", strokeCount: 6,
            strokeOrderHint: "撇、横、竖、撇、横、竖钩",
            words: ["竹子", "竹笋", "青竹"],
            sampleSentence: "小熊猫墨墨最爱吃脆脆的嫩竹笋。",
            writingTip: "左右对称，左竖不带钩，右竖直下出钩有力。"
        ),
        CalligraphyCharacter(
            id: "c_g1_4", character: "云", pinyin: "yún", grade: .grade1,
            radical: "二", structure: "独体字", strokeCount: 4,
            strokeOrderHint: "横、横、撇折、点",
            words: ["白云", "云朵", "乌云"],
            sampleSentence: "蓝蓝的天空中飘着几朵像绵羊的白云。",
            writingTip: "第一横短，第二横长在横中线上，撇折重心要稳。"
        ),
        CalligraphyCharacter(
            id: "c_g1_5", character: "花", pinyin: "huā", grade: .grade1,
            radical: "艹", structure: "上下结构", strokeCount: 7,
            strokeOrderHint: "横、竖、竖、撇、竖、撇、竖弯钩",
            words: ["花朵", "开花", "杏花"],
            sampleSentence: "公园里开满了五颜六色的小花。",
            writingTip: "草字头扁宽，下方“化”字竖弯钩圆润向右舒展。"
        ),
        CalligraphyCharacter(
            id: "c_g1_6", character: "风", pinyin: "fēng", grade: .grade1,
            radical: "风", structure: "半包围结构", strokeCount: 4,
            strokeOrderHint: "撇、横斜钩、撇、点",
            words: ["春风", "大风", "风景"],
            sampleSentence: "一阵凉爽的微风轻轻拂过脸颊。",
            writingTip: "横斜钩要写出优美的弧度，里面的撇点居中靠上。"
        ),

        // 二年级
        CalligraphyCharacter(
            id: "c_g2_1", character: "海", pinyin: "hǎi", grade: .grade2,
            radical: "氵", structure: "左右结构", strokeCount: 10,
            strokeOrderHint: "点、点、提、撇、横、竖折、横折钩、点、横、点",
            words: ["大海", "海洋", "海鸥"],
            sampleSentence: "湛蓝的大海一眼望不到边际。",
            writingTip: "三点水呈弧形排列，右边“每”字两横要平行居中。"
        ),
        CalligraphyCharacter(
            id: "c_g2_2", character: "歌", pinyin: "gē", grade: .grade2,
            radical: "欠", structure: "左右结构", strokeCount: 14,
            strokeOrderHint: "横、竖、横折、横、竖、横、竖、横折、横、竖钩、撇、横撇、撇、捺",
            words: ["唱歌", "歌声", "儿歌"],
            sampleSentence: "树林里传来小鸟清脆动听的歌声。",
            writingTip: "左边两个“可”紧凑对齐，右边“欠”的捺画舒展平稳。"
        ),
        CalligraphyCharacter(
            id: "c_g2_3", character: "晴", pinyin: "qíng", grade: .grade2,
            radical: "日", structure: "左右结构", strokeCount: 12,
            strokeOrderHint: "竖、横折、横、横、横、横、竖、横、竖、横折钩、横、横",
            words: ["晴天", "晴朗", "雨过天晴"],
            sampleSentence: "今天天气晴朗，我们一起去放风筝。",
            writingTip: "日字旁瘦长，右边“青”字横画间距均匀，月字端正。"
        ),
        CalligraphyCharacter(
            id: "c_g2_4", character: "园", pinyin: "yuán", grade: .grade2,
            radical: "囗", structure: "全包围结构", strokeCount: 7,
            strokeOrderHint: "竖、横折、横、横、撇、竖弯钩、横",
            words: ["花园", "校园", "公园"],
            sampleSentence: "我们的校园像一座美丽的植物园。",
            writingTip: "先外后里再封口，外框方正，里面的“元”居中不过大。"
        ),
        CalligraphyCharacter(
            id: "c_g2_5", character: "桥", pinyin: "qiáo", grade: .grade2,
            radical: "木", structure: "左右结构", strokeCount: 10,
            strokeOrderHint: "横、竖、撇、点、撇、横、撇、捺、撇、竖",
            words: ["石桥", "小桥", "彩虹桥"],
            sampleSentence: "清澈的小河上架起了一座弯弯的石桥。",
            writingTip: "木字旁最后一笔捺改点，右边“乔”字撇捺舒展对称。"
        ),
        CalligraphyCharacter(
            id: "c_g2_6", character: "思", pinyin: "sī", grade: .grade2,
            radical: "心", structure: "上下结构", strokeCount: 9,
            strokeOrderHint: "竖、横折、横、竖、横、点、卧钩、点、点",
            words: ["思考", "思念", "静夜思"],
            sampleSentence: "遇到难题时，先静下心来认真思考。",
            writingTip: "上部“田”上宽下窄，下部心字底卧钩圆润托住上方。"
        ),

        // 三年级
        CalligraphyCharacter(
            id: "c_g3_1", character: "晨", pinyin: "chén", grade: .grade3,
            radical: "日", structure: "上下结构", strokeCount: 11,
            strokeOrderHint: "竖、横折、横、横、横、撇、横、横、竖提、撇、捺",
            words: ["早晨", "清晨", "晨读"],
            sampleSentence: "清晨的校园里传出朗朗的读书声。",
            writingTip: "顶部“日”扁小，下方“辰”的长撇舒展、捺画有力。"
        ),
        CalligraphyCharacter(
            id: "c_g3_2", character: "静", pinyin: "jìng", grade: .grade3,
            radical: "青", structure: "左右结构", strokeCount: 14,
            strokeOrderHint: "横、横、竖、横、竖、横折钩、横、横、撇、横撇、横折、横、横、竖钩",
            words: ["安静", "平静", "夜深人静"],
            sampleSentence: "湖面平静得像一面明亮的大镜子。",
            writingTip: "左右等宽，“青”字横画紧凑，“争”字竖钩直挺居中。"
        ),
        CalligraphyCharacter(
            id: "c_g3_3", character: "秋", pinyin: "qiū", grade: .grade3,
            radical: "禾", structure: "左右结构", strokeCount: 9,
            strokeOrderHint: "撇、横、竖、撇、点、点、撇、撇、捺",
            words: ["秋天", "秋风", "金秋"],
            sampleSentence: "金秋时节，田野里的稻穗笑弯了腰。",
            writingTip: "禾木旁左收右让，“火”字竖撇先直后弯，捺脚稳健。"
        ),
        CalligraphyCharacter(
            id: "c_g3_4", character: "翠", pinyin: "cuì", grade: .grade3,
            radical: "羽", structure: "上下结构", strokeCount: 14,
            strokeOrderHint: "横折、点、提、横折、点、提、点、横、撇、点、撇、点、横、竖",
            words: ["翠绿", "翠鸟", "苍翠"],
            sampleSentence: "雨后的竹林显得格外苍翠欲滴。",
            writingTip: "羽字头两个折钩不带钩，下部“卒”字横长托上，竖画正中。"
        ),
        CalligraphyCharacter(
            id: "c_g3_5", character: "满", pinyin: "mǎn", grade: .grade3,
            radical: "氵", structure: "左右结构", strokeCount: 13,
            strokeOrderHint: "点、点、提、横、竖、竖、横、竖、横折钩、撇、点、撇、点",
            words: ["满载", "满意", "春色满园"],
            sampleSentence: "渔船满载着丰收的鱼虾回到了港湾。",
            writingTip: "注意结构是左右结构，不是上下结构，三点水靠左收紧。"
        ),
        CalligraphyCharacter(
            id: "c_g3_6", character: "赏", pinyin: "shǎng", grade: .grade3,
            radical: "贝", structure: "上下结构", strokeCount: 12,
            strokeOrderHint: "竖、点、撇、点、横钩、竖、横折、横、竖、横折、撇、点",
            words: ["欣赏", "观赏", "赏月"],
            sampleSentence: "中秋之夜，全家人围坐院中一起赏月。",
            writingTip: "上部尚字头宽展盖下，下部“贝”字端正收稳。"
        ),

        // 四年级
        CalligraphyCharacter(
            id: "c_g4_1", character: "潮", pinyin: "cháo", grade: .grade4,
            radical: "氵", structure: "左中右结构", strokeCount: 15,
            strokeOrderHint: "点、点、提、横、竖、竖、横折、横、横、横、竖、撇、横折钩、横、横",
            words: ["观潮", "潮水", "涨潮"],
            sampleSentence: "钱塘江大潮如千万匹白色战马齐头并进。",
            writingTip: "左中右三部分紧密依靠，各占约三分之一宽度。"
        ),
        CalligraphyCharacter(
            id: "c_g4_2", character: "腾", pinyin: "téng", grade: .grade4,
            radical: "月", structure: "左右结构", strokeCount: 13,
            strokeOrderHint: "撇、横折钩、横、横、点、撇、横、横、撇、捺、横折、竖折折钩、横",
            words: ["奔腾", "沸腾", "腾云驾雾"],
            sampleSentence: "黄河水奔腾不息，气势磅礴。",
            writingTip: "左窄右宽，“马”字稳居右下方，撇捺展开平衡重心。"
        ),
        CalligraphyCharacter(
            id: "c_g4_3", character: "雄", pinyin: "xióng", grade: .grade4,
            radical: "隹", structure: "左右结构", strokeCount: 12,
            strokeOrderHint: "横、撇、撇折、点、撇、竖、点、横、横、横、竖、横",
            words: ["英雄", "雄伟", "气势雄壮"],
            sampleSentence: "万里长城像一条巨龙盘旋在雄伟的群山之间。",
            writingTip: "右边“隹”有四横，切莫少写一横，间距匀称。"
        ),
        CalligraphyCharacter(
            id: "c_g4_4", character: "繁", pinyin: "fán", grade: .grade4,
            radical: "糸", structure: "上下结构", strokeCount: 17,
            strokeOrderHint: "撇、横、竖折、横折钩、点、横、点、撇、横、撇、捺、撇折、撇折、点、竖钩、撇、点",
            words: ["繁星", "繁华", "繁忙"],
            sampleSentence: "夏夜的天空繁星点点，闪烁着神秘的光芒。",
            writingTip: "上半部分“敏”字稍扁收紧，下方“糸”居中稳托。"
        ),
        CalligraphyCharacter(
            id: "c_g4_5", character: "阔", pinyin: "kuò", grade: .grade4,
            radical: "门", structure: "半包围结构", strokeCount: 12,
            strokeOrderHint: "点、竖、横折钩、点、点、提、撇、横、竖、竖、横折、横",
            words: ["宽阔", "辽阔", "海阔天空"],
            sampleSentence: "汽车飞驰在宽阔平坦的林荫大道上。",
            writingTip: "门字框端正高大，内部“活”字紧凑居中不碰边框。"
        ),
        CalligraphyCharacter(
            id: "c_g4_6", character: "赞", pinyin: "zàn", grade: .grade4,
            radical: "贝", structure: "上下结构", strokeCount: 16,
            strokeOrderHint: "撇、横、竖、横、撇、竖提、撇、横、竖、横、撇、竖弯钩、竖、横折、撇、点",
            words: ["赞叹", "赞美", "称赞"],
            sampleSentence: "他工整清秀的毛笔字赢得了大家的赞叹。",
            writingTip: "上方左“先”竖弯钩变竖提避让右“先”，下“贝”重心对齐。"
        ),

        // 五年级
        CalligraphyCharacter(
            id: "c_g5_1", character: "鹤", pinyin: "hè", grade: .grade5,
            radical: "鸟", structure: "左右结构", strokeCount: 15,
            strokeOrderHint: "点、横钩、撇、竖、点、横、横、横、竖、横、撇、横折钩、点、竖折折钩、横",
            words: ["白鹤", "仙鹤", "鹤立鸡群"],
            sampleSentence: "白鹤在碧绿的水田里亭亭玉立，宛如一幅水墨画。",
            writingTip: "左右两部分笔画多，需收紧间距，“鸟”字底横托稳。"
        ),
        CalligraphyCharacter(
            id: "c_g5_2", character: "韵", pinyin: "yùn", grade: .grade5,
            radical: "音", structure: "左右结构", strokeCount: 13,
            strokeOrderHint: "点、横、点、撇、横、竖、横折、横、横、撇、横折钩、点、提",
            words: ["韵味", "诗韵", "风韵"],
            sampleSentence: "朗诵古诗时要注意平仄节奏，读出独特的诗韵。",
            writingTip: "左“音”字端正收窄，右“匀”横折钩挺拔圆润。"
        ),
        CalligraphyCharacter(
            id: "c_g5_3", character: "衡", pinyin: "héng", grade: .grade5,
            radical: "行", structure: "左中右结构", strokeCount: 16,
            strokeOrderHint: "撇、撇、竖、撇、横撇、竖、横折、横、竖、横、横、撇、点、横、横、竖钩",
            words: ["平衡", "均衡", "权衡"],
            sampleSentence: "走搭石时要保持身体平衡，步调协调有序。",
            writingTip: "中间部分紧凑居中，右侧两横上短下长，竖钩挺直。"
        ),
        CalligraphyCharacter(
            id: "c_g5_4", character: "辉", pinyin: "huī", grade: .grade5,
            radical: "光", structure: "左右结构", strokeCount: 12,
            strokeOrderHint: "竖、点、撇、横、撇、竖提、点、横钩、横、撇折、横、竖",
            words: ["光辉", "辉煌", "余晖"],
            sampleSentence: "夕阳的余晖为古老的城墙镀上了一层金光。",
            writingTip: "光字旁最后一笔改竖提，右边“军”字悬针竖直下有力。"
        ),
        CalligraphyCharacter(
            id: "c_g5_5", character: "墨", pinyin: "mò", grade: .grade5,
            radical: "土", structure: "上下结构", strokeCount: 15,
            strokeOrderHint: "竖、横折、点、撇、横、竖、横、横、点、点、点、点、横、竖、横",
            words: ["文墨", "水墨", "笔墨纸砚"],
            sampleSentence: "宣纸上浓淡相宜的水墨勾勒出远山近竹。",
            writingTip: "上部“黑”的四个点间距均匀，下部“土”底横宽阔托住全字。"
        ),
        CalligraphyCharacter(
            id: "c_g5_6", character: "典", pinyin: "diǎn", grade: .grade5,
            radical: "八", structure: "上下结构", strokeCount: 8,
            strokeOrderHint: "竖、横折、横、竖、竖、横、撇、点",
            words: ["经典", "字典", "典故"],
            sampleSentence: "多读中华经典名篇，能让我们受益终身。",
            writingTip: "上部“曲”方正对称，底部大横伸展，撇点稳如双足。"
        ),

        // 六年级
        CalligraphyCharacter(
            id: "c_g6_1", character: "雅", pinyin: "yǎ", grade: .grade6,
            radical: "隹", structure: "左右结构", strokeCount: 12,
            strokeOrderHint: "横、竖折、竖钩、撇、撇、竖、点、横、横、横、竖、横",
            words: ["优雅", "典雅", "雅俗共赏"],
            sampleSentence: "丁香花淡雅的清香在雨后微风里悄然弥漫。",
            writingTip: "左边“牙”字竖钩劲挺，右边“隹”四横清晰匀称。"
        ),
        CalligraphyCharacter(
            id: "c_g6_2", character: "德", pinyin: "dé", grade: .grade6,
            radical: "彳", structure: "左右结构", strokeCount: 15,
            strokeOrderHint: "撇、撇、竖、横、竖、竖、横折、竖、竖、横、横、点、卧钩、点、点",
            words: ["品德", "美德", "德才兼备"],
            sampleSentence: "诚实守信、乐于助人是中华民族的传统美德。",
            writingTip: "切记右边“四”字下方有一短横，再接心字底，常考易错！"
        ),
        CalligraphyCharacter(
            id: "c_g6_3", character: "渊", pinyin: "yuān", grade: .grade6,
            radical: "氵", structure: "左右结构", strokeCount: 11,
            strokeOrderHint: "点、点、提、撇、横、竖、撇、点、横、竖、竖",
            words: ["渊博", "深渊", "源远流长"],
            sampleSentence: "读书愈多，知识愈渊博，眼界也就愈开阔。",
            writingTip: "三点水左敛，右边竖画挺拔有层次，右竖略低于中竖。"
        ),
        CalligraphyCharacter(
            id: "c_g6_4", character: "藏", pinyin: "cáng", grade: .grade6,
            radical: "艹", structure: "上下结构", strokeCount: 17,
            strokeOrderHint: "横、竖、竖、横、撇、竖折、横、竖、横折、横、竖、横折、横、竖、斜钩、撇、点",
            words: ["珍藏", "藏书", "卧虎藏龙"],
            sampleSentence: "这座古色古香的藏书阁里收藏着许多善本古籍。",
            writingTip: "草字头扁宽，下方“臧”的斜钩是主笔，拉长舒展显风骨。"
        ),
        CalligraphyCharacter(
            id: "c_g6_5", character: "巍", pinyin: "wēi", grade: .grade6,
            radical: "山", structure: "上下结构", strokeCount: 20,
            strokeOrderHint: "竖、竖折、竖、撇、横、竖、撇、点、撇点、撇、横、撇、竖、横折、横、横、撇、竖弯钩、撇折、点",
            words: ["巍峨", "巍然", "巍巍乎若太山"],
            sampleSentence: "伯牙鼓琴志在太山，琴声巍峨雄壮。",
            writingTip: "山字头扁小居中，下方“委”与“鬼”紧贴，竖弯钩舒展。"
        ),
        CalligraphyCharacter(
            id: "c_g6_6", character: "悟", pinyin: "wù", grade: .grade6,
            radical: "忄", structure: "左右结构", strokeCount: 10,
            strokeOrderHint: "点、点、竖、横、竖、横折、横、竖、横折、横",
            words: ["领悟", "感悟", "恍然大悟"],
            sampleSentence: "反复诵读之后，我终于领悟了这首诗的深意。",
            writingTip: "竖心旁先写两点再写竖，右“吾”上五下口重心对正。"
        )
    ]

    static func calligraphyChars(for grade: GradeLevel) -> [CalligraphyCharacter] {
        calligraphyChars.filter { $0.grade == grade }
    }

    // MARK: - 24 首统编版小学 1–6 年级必背古诗词

    static let poems: [PoemEntry] = [
        // 一年级
        PoemEntry(
            id: "p_g1_1", title: "咏鹅", dynasty: "唐", author: "骆宾王", grade: .grade1,
            themeTag: "童趣咏物", keywords: ["水", "歌"],
            lines: [
                PoemLine(text: "鹅，鹅，鹅，", pinyin: "é，é，é，", maskPart: "鹅，鹅"),
                PoemLine(text: "曲项向天歌。", pinyin: "qū xiàng xiàng tiān gē。", maskPart: "向天歌"),
                PoemLine(text: "白毛浮绿水，", pinyin: "bái máo fú lǜ shuǐ，", maskPart: "浮绿水"),
                PoemLine(text: "红掌拨清波。", pinyin: "hóng zhǎng bō qīng bō。", maskPart: "拨清波")
            ],
            translation: "白鹅呀白鹅，弯着长长的脖子对着蓝天欢快地歌唱。洁白的羽毛漂浮在碧绿的水面上，红红的脚掌轻轻拨动着清澈的水波。",
            appreciation: "骆宾王七岁时所作，色彩鲜明（白、绿、红），动静结合，充满烂漫童心。"
        ),
        PoemEntry(
            id: "p_g1_2", title: "静夜思", dynasty: "唐", author: "李白", grade: .grade1,
            themeTag: "明月思乡", keywords: ["月", "霜"],
            lines: [
                PoemLine(text: "床前明月光，", pinyin: "chuáng qián míng yuè guāng，", maskPart: "明月光"),
                PoemLine(text: "疑是地上霜。", pinyin: "yí shì dì shàng shuāng。", maskPart: "地上霜"),
                PoemLine(text: "举头望明月，", pinyin: "jǔ tóu wàng míng yuè，", maskPart: "望明月"),
                PoemLine(text: "低头思故乡。", pinyin: "dī tóu sī gù xiāng。", maskPart: "思故乡")
            ],
            translation: "明亮的月光洒在床前，好像地上铺了一层白霜。抬起头凝望天上的明月，低下头不禁思念起遥远的故乡。",
            appreciation: "语言朴素自然却情真意切，一“举”一“低”道尽游子思乡之情。"
        ),
        PoemEntry(
            id: "p_g1_3", title: "春晓", dynasty: "唐", author: "孟浩然", grade: .grade1,
            themeTag: "春日晨景", keywords: ["春", "风", "花"],
            lines: [
                PoemLine(text: "春眠不觉晓，", pinyin: "chūn mián bù jué xiǎo，", maskPart: "不觉晓"),
                PoemLine(text: "处处闻啼鸟。", pinyin: "chù chù wén tí niǎo。", maskPart: "闻啼鸟"),
                PoemLine(text: "夜来风雨声，", pinyin: "yè lái fēng yǔ shēng，", maskPart: "风雨声"),
                PoemLine(text: "花落知多少。", pinyin: "huā luò zhī duō shǎo。", maskPart: "知多少")
            ],
            translation: "春天睡得真香甜，不知不觉天已经亮了，到处都听得到鸟儿欢快的啼叫。昨晚一阵风雨吹过，不知有多少花瓣悄然飘落了。",
            appreciation: "从听觉与想象切入，短短二十字勾勒出春晨生机勃勃又淡淡惜春的画面。"
        ),
        PoemEntry(
            id: "p_g1_4", title: "悯农（其二）", dynasty: "唐", author: "李绅", grade: .grade1,
            themeTag: "惜粮勤劳", keywords: ["日", "土"],
            lines: [
                PoemLine(text: "锄禾日当午，", pinyin: "chú hé rì dāng wǔ，", maskPart: "日当午"),
                PoemLine(text: "汗滴禾下土。", pinyin: "hàn dī hé xià tǔ。", maskPart: "禾下土"),
                PoemLine(text: "谁知盘中餐，", pinyin: "shuí zhī pán zhōng cān，", maskPart: "盘中餐"),
                PoemLine(text: "粒粒皆辛苦。", pinyin: "lì lì jiē xīn kǔ。", maskPart: "皆辛苦")
            ],
            translation: "烈日当空的中午，农民伯伯仍在田里辛勤锄草，汗水一滴滴落在庄稼下的泥土里。有谁知道碗里的每一粒米饭，都饱含着劳动的艰辛呢！",
            appreciation: "千古传诵的惜粮诗，从小懂得尊重劳动、爱惜每一粒粮食。"
        ),

        // 二年级
        PoemEntry(
            id: "p_g2_1", title: "登鹳雀楼", dynasty: "唐", author: "王之涣", grade: .grade2,
            themeTag: "登高励志", keywords: ["山", "日", "河"],
            lines: [
                PoemLine(text: "白日依山尽，", pinyin: "bái rì yī shān jìn，", maskPart: "依山尽"),
                PoemLine(text: "黄河入海流。", pinyin: "huáng hé rù hǎi liú。", maskPart: "入海流"),
                PoemLine(text: "欲穷千里目，", pinyin: "yù qióng qiān lǐ mù，", maskPart: "千里目"),
                PoemLine(text: "更上一层楼。", pinyin: "gèng shàng yī céng lóu。", maskPart: "一层楼")
            ],
            translation: "夕阳依傍着西山慢慢沉落，滔滔黄河朝着大海奔腾而去。若想把千里之外的风光尽收眼底，就必须再登上一层高楼。",
            appreciation: "后两句蕴含“站得高才能看得远”的积极哲理，鼓励我们不断进取。"
        ),
        PoemEntry(
            id: "p_g2_2", title: "望庐山瀑布", dynasty: "唐", author: "李白", grade: .grade2,
            themeTag: "壮丽山水", keywords: ["山", "日", "水"],
            lines: [
                PoemLine(text: "日照香炉生紫烟，", pinyin: "rì zhào xiāng lú shēng zǐ yān，", maskPart: "生紫烟"),
                PoemLine(text: "遥看瀑布挂前川。", pinyin: "yáo kàn pù bù guà qián chuān。", maskPart: "挂前川"),
                PoemLine(text: "飞流直下三千尺，", pinyin: "fēi liú zhí xià sān qiān chǐ，", maskPart: "三千尺"),
                PoemLine(text: "疑是银河落九天。", pinyin: "yí shì yín hé luò jiǔ tiān。", maskPart: "落九天")
            ],
            translation: "阳光照耀着香炉峰升起紫色的云烟，远远望去瀑布宛如白练挂在山前。湍急的水流飞泻直下三千尺，让人怀疑是银河从九重天倾泻下来。",
            appreciation: "“挂”字化动为静，后两句运用大胆的夸张与比喻，展现盛唐浪漫气魄。"
        ),
        PoemEntry(
            id: "p_g2_3", title: "村居", dynasty: "清", author: "高鼎", grade: .grade2,
            themeTag: "春日童趣", keywords: ["春", "风"],
            lines: [
                PoemLine(text: "草长莺飞二月天，", pinyin: "cǎo zhǎng yīng fēi èr yuè tiān，", maskPart: "二月天"),
                PoemLine(text: "拂堤杨柳醉春烟。", pinyin: "fú dī yáng liǔ zuì chūn yān。", maskPart: "醉春烟"),
                PoemLine(text: "儿童散学归来早，", pinyin: "ér tóng sàn xué guī lái zǎo，", maskPart: "归来早"),
                PoemLine(text: "忙趁东风放纸鸢。", pinyin: "máng chèn dōng fēng fàng zhǐ yuān。", maskPart: "放纸鸢")
            ],
            translation: "农历二月里小草抽芽、黄莺飞舞，轻拂堤岸的垂柳陶醉在春日的薄雾中。村里的孩子们早早放学回家，赶紧趁着和煦的东风放起风筝。",
            appreciation: "“纸鸢”即风筝，画面明快活泼，洋溢着浓郁的乡村春日童趣。"
        ),
        PoemEntry(
            id: "p_g2_4", title: "绝句", dynasty: "唐", author: "杜甫", grade: .grade2,
            themeTag: "明丽春光", keywords: ["春", "雪", "山"],
            lines: [
                PoemLine(text: "两个黄鹂鸣翠柳，", pinyin: "liǎng gè huáng lí míng cuì liǔ，", maskPart: "鸣翠柳"),
                PoemLine(text: "一行白鹭上青天。", pinyin: "yī háng bái lù shàng qīng tiān。", maskPart: "上青天"),
                PoemLine(text: "窗含西岭千秋雪，", pinyin: "chuāng hán xī lǐng qiān qiū xuě，", maskPart: "千秋雪"),
                PoemLine(text: "门泊东吴万里船。", pinyin: "mén bó dōng wú wàn lǐ chuán。", maskPart: "万里船")
            ],
            translation: "两只黄鹂在翠绿的柳枝间欢唱，一行白鹭展翅飞向蔚蓝的天空。推开窗正好看见西岭终年不化的积雪，门外停泊着来自东吴远航万里的船只。",
            appreciation: "一句一景，黄、翠、白、青四色交辉，堪称“诗中有画”的典范。"
        ),

        // 三年级
        PoemEntry(
            id: "p_g3_1", title: "山行", dynasty: "唐", author: "杜牧", grade: .grade3,
            themeTag: "深秋红叶", keywords: ["山", "花", "春"],
            lines: [
                PoemLine(text: "远上寒山石径斜，", pinyin: "yuǎn shàng hán shān shí jìng xié，", maskPart: "石径斜"),
                PoemLine(text: "白云生处有人家。", pinyin: "bái yún shēng chù yǒu rén jiā。", maskPart: "有人家"),
                PoemLine(text: "停车坐爱枫林晚，", pinyin: "tíng chē zuò ài fēng lín wǎn，", maskPart: "枫林晚"),
                PoemLine(text: "霜叶红于二月花。", pinyin: "shuāng yè hóng yú èr yuè huā。", maskPart: "二月花")
            ],
            translation: "沿着弯弯曲曲的石子小路登上深秋的寒山，白云升腾的地方隐约住着人家。停下马车是因为喜爱傍晚的枫树林，经霜的红叶比二月春花还要鲜艳。",
            appreciation: "“坐”意为“因为”，诗人一反悲秋常调，赞美深秋霜叶胜过春花的生机。"
        ),
        PoemEntry(
            id: "p_g3_2", title: "饮湖上初晴后雨", dynasty: "宋", author: "苏轼", grade: .grade3,
            themeTag: "西湖胜景", keywords: ["水", "山"],
            lines: [
                PoemLine(text: "水光潋滟晴方好，", pinyin: "shuǐ guāng liàn yàn qíng fāng hǎo，", maskPart: "晴方好"),
                PoemLine(text: "山色空蒙雨亦奇。", pinyin: "shān sè kōng méng yǔ yì qí。", maskPart: "雨亦奇"),
                PoemLine(text: "欲把西湖比西子，", pinyin: "yù bǎ xī hú bǐ xī zǐ，", maskPart: "比西子"),
                PoemLine(text: "淡妆浓抹总相宜。", pinyin: "dàn zhuāng nóng mǒ zǒng xiāng yí。", maskPart: "总相宜")
            ],
            translation: "晴天里西湖波光粼粼格外明丽，雨天里远山烟雨迷蒙同样奇妙。若把西湖比作绝代佳人西施，无论淡妆还是浓抹都那么恰到好处。",
            appreciation: "以“西子”喻西湖，从此西湖又得雅号“西子湖”，比喻精妙绝伦。"
        ),
        PoemEntry(
            id: "p_g3_3", title: "元日", dynasty: "宋", author: "王安石", grade: .grade3,
            themeTag: "传统佳节", keywords: ["春", "风", "日"],
            lines: [
                PoemLine(text: "爆竹声中一岁除，", pinyin: "bào zhú shēng zhōng yī suì chú，", maskPart: "一岁除"),
                PoemLine(text: "春风送暖入屠苏。", pinyin: "chūn fēng sòng nuǎn rù tú sū。", maskPart: "入屠苏"),
                PoemLine(text: "千门万户曈曈日，", pinyin: "qiān mén wàn hù tóng tóng rì，", maskPart: "曈曈日"),
                PoemLine(text: "总把新桃换旧符。", pinyin: "zǒng bǎ xīn táo huàn jiù fú。", maskPart: "换旧符")
            ],
            translation: "阵阵爆竹声送走了旧的一年，温暖的春风伴随大家畅饮屠苏酒。初升的朝阳照耀着千家万户，家家都用崭新的桃符换下旧日的春联。",
            appreciation: "生动描绘了中国春节燃放爆竹、饮屠苏、换桃符的喜庆民俗。"
        ),
        PoemEntry(
            id: "p_g3_4", title: "清明", dynasty: "唐", author: "杜牧", grade: .grade3,
            themeTag: "传统佳节", keywords: ["花", "春"],
            lines: [
                PoemLine(text: "清明时节雨纷纷，", pinyin: "qīng míng shí jié yǔ fēn fēn，", maskPart: "雨纷纷"),
                PoemLine(text: "路上行人欲断魂。", pinyin: "lù shàng xíng rén yù duàn hún。", maskPart: "欲断魂"),
                PoemLine(text: "借问酒家何处有？", pinyin: "jiè wèn jiǔ jiā hé chù yǒu？", maskPart: "何处有"),
                PoemLine(text: "牧童遥指杏花村。", pinyin: "mù tóng yáo zhǐ xìng huā cūn。", maskPart: "杏花村")
            ],
            translation: "清明时节细雨纷纷扬扬，赶路的行人心中凄迷惆怅。请问哪里有可以避雨歇脚的酒家？放牛娃远远指着杏花盛开的村庄。",
            appreciation: "前抑后扬，一幅烟雨牧童杏花图跃然纸上，余韵悠长。"
        ),

        // 四年级
        PoemEntry(
            id: "p_g4_1", title: "题西林壁", dynasty: "宋", author: "苏轼", grade: .grade4,
            themeTag: "哲理名篇", keywords: ["山"],
            lines: [
                PoemLine(text: "横看成岭侧成峰，", pinyin: "héng kàn chéng lǐng cè chéng fēng，", maskPart: "侧成峰"),
                PoemLine(text: "远近高低各不同。", pinyin: "yuǎn jìn gāo dī gè bù tóng。", maskPart: "各不同"),
                PoemLine(text: "不识庐山真面目，", pinyin: "bù shí lú shān zhēn miàn mù，", maskPart: "真面目"),
                PoemLine(text: "只缘身在此山中。", pinyin: "zhǐ yuán shēn zài cǐ shān zhōng。", maskPart: "此山中")
            ],
            translation: "从正面看庐山是连绵起伏的山岭，从侧面看则是耸立的山峰，远近高低姿态各异。之所以认不清庐山的本来面貌，只因为自己正身处庐山之中。",
            appreciation: "寓理于景，启示我们看问题要客观全面，跳出局限才能看清真相。"
        ),
        PoemEntry(
            id: "p_g4_2", title: "暮江吟", dynasty: "唐", author: "白居易", grade: .grade4,
            themeTag: "江畔秋夜", keywords: ["水", "月"],
            lines: [
                PoemLine(text: "一道残阳铺水中，", pinyin: "yī dào cán yáng pū shuǐ zhōng，", maskPart: "铺水中"),
                PoemLine(text: "半江瑟瑟半江红。", pinyin: "bàn jiāng sè sè bàn jiāng hóng。", maskPart: "半江红"),
                PoemLine(text: "可怜九月初三夜，", pinyin: "kě lián jiǔ yuè chū sān yè，", maskPart: "初三夜"),
                PoemLine(text: "露似真珠月似弓。", pinyin: "lù sì zhēn zhū yuè sì gōng。", maskPart: "月似弓")
            ],
            translation: "傍晚一缕夕阳斜铺在江面上，一半江水呈碧绿色，一半映成绚丽的红色。农历九月初三的夜晚多么可爱呀，露珠像晶莹的珍珠，新月像弯弯的玉弓。",
            appreciation: "“可怜”意为“可爱”，连用两个精巧比喻，写出秋江黄昏到夜晚的柔美。"
        ),
        PoemEntry(
            id: "p_g4_3", title: "出塞", dynasty: "唐", author: "王昌龄", grade: .grade4,
            themeTag: "豪情边塞", keywords: ["月", "山"],
            lines: [
                PoemLine(text: "秦时明月汉时关，", pinyin: "qín shí míng yuè hàn shí guān，", maskPart: "汉时关"),
                PoemLine(text: "万里长征人未还。", pinyin: "wàn lǐ cháng zhēng rén wèi huán。", maskPart: "人未还"),
                PoemLine(text: "但使龙城飞将在，", pinyin: "dàn shǐ lóng chéng fēi jiàng zài，", maskPart: "飞将在"),
                PoemLine(text: "不教胡马度阴山。", pinyin: "bù jiào hú mǎ dù yīn shān。", maskPart: "度阴山")
            ],
            translation: "依然是秦汉时期的明月照耀着边塞关隘，远征万里的将士至今尚未归还。只要当年镇守边疆的飞将军李广还在，绝不让敌骑越过阴山一步。",
            appreciation: "被誉为“唐人七绝压卷之作”，苍凉壮阔，抒发炽热的保家卫国情怀。"
        ),
        PoemEntry(
            id: "p_g4_4", title: "芙蓉楼送辛渐", dynasty: "唐", author: "王昌龄", grade: .grade4,
            themeTag: "高洁送别", keywords: ["山", "水"],
            lines: [
                PoemLine(text: "寒雨连江夜入吴，", pinyin: "hán yǔ lián jiāng yè rù wú，", maskPart: "夜入吴"),
                PoemLine(text: "平明送客楚山孤。", pinyin: "píng míng sòng kè chǔ shān gū。", maskPart: "楚山孤"),
                PoemLine(text: "洛阳亲友如相问，", pinyin: "luò yáng qīn yǒu rú xiāng wèn，", maskPart: "如相问"),
                PoemLine(text: "一片冰心在玉壶。", pinyin: "yī piàn bīng xīn zài yù hú。", maskPart: "在玉壶")
            ],
            translation: "冷雨洒满江面连夜飘进吴地，清晨送别好友只见楚山孤单矗立。洛阳的亲友如果问起我的情况，请告诉他们我的心依然像玉壶中的冰一样澄澈纯洁。",
            appreciation: "“一片冰心在玉壶”成为歌颂高尚品格、坚守清白初心的千古名句。"
        ),

        // 五年级
        PoemEntry(
            id: "p_g5_1", title: "示儿", dynasty: "宋", author: "陆游", grade: .grade5,
            themeTag: "赤子爱国", keywords: ["山", "日"],
            lines: [
                PoemLine(text: "死去元知万事空，", pinyin: "sǐ qù yuán zhī wàn shì kōng，", maskPart: "万事空"),
                PoemLine(text: "但悲不见九州同。", pinyin: "dàn bēi bù jiàn jiǔ zhōu tóng。", maskPart: "九州同"),
                PoemLine(text: "王师北定中原日，", pinyin: "wáng shī běi dìng zhōng yuán rì，", maskPart: "中原日"),
                PoemLine(text: "家祭无忘告乃翁。", pinyin: "jiā jì wú wàng gào nǎi wēng。", maskPart: "告乃翁")
            ],
            translation: "我本来就知道人死后万事皆空，唯一悲痛的是没能亲眼看见祖国统一。将来大军北伐收复中原的那一天，家祭时千万别忘了告诉你们的父亲。",
            appreciation: "陆游临终绝笔，无须华丽辞藻，满腔炽热的爱国深情动人心魄。"
        ),
        PoemEntry(
            id: "p_g5_2", title: "枫桥夜泊", dynasty: "唐", author: "张继", grade: .grade5,
            themeTag: "羁旅秋夜", keywords: ["月", "霜"],
            lines: [
                PoemLine(text: "月落乌啼霜满天，", pinyin: "yuè luò wū tí shuāng mǎn tiān，", maskPart: "霜满天"),
                PoemLine(text: "江枫渔火对愁眠。", pinyin: "jiāng fēng yú huǒ duì chóu mián。", maskPart: "对愁眠"),
                PoemLine(text: "姑苏城外寒山寺，", pinyin: "gū sū chéng wài hán shān sì，", maskPart: "寒山寺"),
                PoemLine(text: "夜半钟声到客船。", pinyin: "yè bàn zhōng shēng dào kè chuán。", maskPart: "到客船")
            ],
            translation: "月亮西落、乌鸦啼叫、寒霜满天，伴着江边枫树与点点渔火难以入眠。苏州城外寒山寺悠远的午夜钟声，清晰地传到了我的客船上。",
            appreciation: "以“夜半钟声”衬托静谧秋夜，以动衬静，令苏州寒山寺名扬天下。"
        ),
        PoemEntry(
            id: "p_g5_3", title: "己亥杂诗", dynasty: "清", author: "龚自珍", grade: .grade5,
            themeTag: "革故鼎新", keywords: ["风"],
            lines: [
                PoemLine(text: "九州生气恃风雷，", pinyin: "jiǔ zhōu shēng qì shì fēng léi，", maskPart: "恃风雷"),
                PoemLine(text: "万马齐喑究可哀。", pinyin: "wàn mǎ qí yīn jiū kě āi。", maskPart: "究可哀"),
                PoemLine(text: "我劝天公重抖擞，", pinyin: "wǒ quàn tiān gōng chóng dǒu sǒu，", maskPart: "重抖擞"),
                PoemLine(text: "不拘一格降人材。", pinyin: "bù jū yī gé jiàng rén cái。", maskPart: "降人材")
            ],
            translation: "神州大地要焕发生机必须依靠迅猛变革的风雷，万马齐喑的沉闷局面实在可悲。我奉劝上天重新振作精神，不要拘泥于单一标准去降下各方英才。",
            appreciation: "气势磅礴，表达了呼唤变革与尊重多元人才的远大胸怀。"
        ),
        PoemEntry(
            id: "p_g5_4", title: "从军行", dynasty: "唐", author: "王昌龄", grade: .grade5,
            themeTag: "铁血戍边", keywords: ["雪", "山"],
            lines: [
                PoemLine(text: "青海长云暗雪山，", pinyin: "qīng hǎi cháng yún àn xuě shān，", maskPart: "暗雪山"),
                PoemLine(text: "孤城遥望玉门关。", pinyin: "gū chéng yáo wàng yù mén guān。", maskPart: "玉门关"),
                PoemLine(text: "黄沙百战穿金甲，", pinyin: "huáng shā bǎi zhàn chuān jīn jiǎ，", maskPart: "穿金甲"),
                PoemLine(text: "不破楼兰终不还。", pinyin: "bù pò lóu lán zhōng bù huán。", maskPart: "终不还")
            ],
            translation: "青海湖上空漫天乌云笼罩着雪山，从孤城远远望向玉门关。身经百战磨破了身上的金属铠甲，不打败来犯之敌绝不班师回还！",
            appreciation: "慷慨激昂，展现边关将士坚韧不拔、誓死报国的英雄豪情。"
        ),

        // 六年级
        PoemEntry(
            id: "p_g6_1", title: "西江月·夜行黄沙道中", dynasty: "宋", author: "辛弃疾", grade: .grade6,
            themeTag: "田园夜景", keywords: ["月", "风", "花"],
            lines: [
                PoemLine(text: "明月别枝惊鹊，", pinyin: "míng yuè bié zhī jīng què，", maskPart: "惊鹊"),
                PoemLine(text: "清风半夜鸣蝉。", pinyin: "qīng fēng bàn yè míng chán。", maskPart: "鸣蝉"),
                PoemLine(text: "稻花香里说丰年，", pinyin: "dào huā xiāng lǐ shuō fēng nián，", maskPart: "说丰年"),
                PoemLine(text: "听取蛙声一片。", pinyin: "tīng qǔ wā shēng yī piàn。", maskPart: "蛙声一片")
            ],
            translation: "皎洁的月光惊飞了树枝上的喜鹊，清凉的夜风吹来阵阵蝉鸣。在醉人的稻花香气里人们畅谈丰收，耳畔响起一片欢快的蛙鸣声。",
            appreciation: "视觉、听觉、嗅觉多重交织，绘出宁静而充满丰收喜悦的夏夜画卷。"
        ),
        PoemEntry(
            id: "p_g6_2", title: "石灰吟", dynasty: "明", author: "于谦", grade: .grade6,
            themeTag: "托物言志", keywords: ["山"],
            lines: [
                PoemLine(text: "千锤万凿出深山，", pinyin: "qiān chuí wàn záo chū shēn shān，", maskPart: "出深山"),
                PoemLine(text: "烈火焚烧若等闲。", pinyin: "liè huǒ fén shāo ruò děng xián。", maskPart: "若等闲"),
                PoemLine(text: "粉骨碎身浑不怕，", pinyin: "fěn gǔ suì shēn hún bù pà，", maskPart: "浑不怕"),
                PoemLine(text: "要留清白在人间。", pinyin: "yào liú qīng bái zài rén jiān。", maskPart: "在人间")
            ],
            translation: "经过千锤万凿才从深山里开采出来，面对熊熊烈火焚烧也当作平常小事。即使粉身碎骨也毫不畏惧，只愿把高洁清白留存人间。",
            appreciation: "经典托物言志诗，借石灰冶炼过程表达不畏艰险、坚守清白节操的志向。"
        ),
        PoemEntry(
            id: "p_g6_3", title: "竹石", dynasty: "清", author: "郑燮", grade: .grade6,
            themeTag: "托物言志", keywords: ["山", "风"],
            lines: [
                PoemLine(text: "咬定青山不放松，", pinyin: "yǎo dìng qīng shān bù fàng sōng，", maskPart: "不放松"),
                PoemLine(text: "立根原在破岩中。", pinyin: "lì gēn yuán zài pò yán zhōng。", maskPart: "破岩中"),
                PoemLine(text: "千磨万击还坚劲，", pinyin: "qiān mó wàn jī hái jiān jìn，", maskPart: "还坚劲"),
                PoemLine(text: "任尔东西南北风。", pinyin: "rèn ěr dōng xī nán běi fēng。", maskPart: "南北风")
            ],
            translation: "竹子牢牢咬住青山绝不放松，它的根深深扎在破裂的岩石缝中。历经千万次磨砺打击依然坚韧挺拔，任凭刮来东西南北各方向的狂风！",
            appreciation: "“咬”字极富力量感，赞颂岩竹坚定顽强、绝不随波逐流的品格。"
        ),
        PoemEntry(
            id: "p_g6_4", title: "泊船瓜洲", dynasty: "宋", author: "王安石", grade: .grade6,
            themeTag: "炼字名篇", keywords: ["水", "山", "春", "风", "月"],
            lines: [
                PoemLine(text: "京口瓜洲一水间，", pinyin: "jīng kǒu guā zhōu yī shuǐ jiàn，", maskPart: "一水间"),
                PoemLine(text: "钟山只隔数重山。", pinyin: "zhōng shān zhī gé shù chóng shān。", maskPart: "数重山"),
                PoemLine(text: "春风又绿江南岸，", pinyin: "chūn fēng yòu lǜ jiāng nán àn，", maskPart: "江南岸"),
                PoemLine(text: "明月何时照我还。", pinyin: "míng yuè hé shí zhào wǒ huán。", maskPart: "照我还")
            ],
            translation: "京口和瓜洲之间只隔着一条长江，钟山也只相隔几座山峦。和煦的春风又一次吹绿了江南两岸，天上的明月什么时候才能照着我回到家乡呢？",
            appreciation: "王安石反复推敲终定一“绿”字，把看不见的春风化作生机盎然的画面。"
        )
    ]

    static func poems(for grade: GradeLevel) -> [PoemEntry] {
        poems.filter { $0.grade == grade }
    }

    // MARK: - 36 组小学 1–6 年级语音报听写核心词库

    static let dictationWords: [DictationWord] = [
        // 一年级
        DictationWord(id: "d_g1_1", word: "春风", pinyin: "chūn fēng", grade: .grade1, meaning: "春天的暖风", exampleSentence: "温暖的春风吹开了枝头的桃花。", cautionTip: "“春”字下面是“日”，不要写成“目”。", distractorOptions: ["春风", "村风", "春丰", "纯风"]),
        DictationWord(id: "d_g1_2", word: "明亮", pinyin: "míng liàng", grade: .grade1, meaning: "光线充足、清澈闪亮", exampleSentence: "教室的窗户擦得非常明亮。", cautionTip: "“明”是日月明，“亮”中间秃宝盖。", distractorOptions: ["明亮", "名亮", "明量", "鸣亮"]),
        DictationWord(id: "d_g1_3", word: "伙伴", pinyin: "huǒ bàn", grade: .grade1, meaning: "一起学习玩耍的朋友", exampleSentence: "我和小伙伴们一起在草地上做游戏。", cautionTip: "两个字都是单人旁“亻”。", distractorOptions: ["伙伴", "火伴", "伙半", "伙拌"]),
        DictationWord(id: "d_g1_4", word: "高兴", pinyin: "gāo xìng", grade: .grade1, meaning: "愉快、开心", exampleSentence: "拿到三颗星星，小熊猫高兴地拍拍手。", cautionTip: "“兴”上部三笔是点、点、撇。", distractorOptions: ["高兴", "高星", "高辛", "高性"]),
        DictationWord(id: "d_g1_5", word: "故乡", pinyin: "gù xiāng", grade: .grade1, meaning: "出生或长期生活过的家乡", exampleSentence: "举头望明月，低头思故乡。", cautionTip: "“故”右边是反文旁“攵”。", distractorOptions: ["故乡", "古乡", "故香", "固乡"]),
        DictationWord(id: "d_g1_6", word: "雪花", pinyin: "xuě huā", grade: .grade1, meaning: "冬天飘落的六角形冰晶", exampleSentence: "冬天到了，洁白的雪花从空中飘落。", cautionTip: "“雪”上面是雨字头，下面横折横横。", distractorOptions: ["雪花", "写花", "雪化", "血花"]),

        // 二年级
        DictationWord(id: "d_g2_1", word: "温暖", pinyin: "wēn nuǎn", grade: .grade2, meaning: "暖和、令人舒心", exampleSentence: "清晨的阳光洒在身上真温暖。", cautionTip: "“暖”是日字旁，右边不是“爱”。", distractorOptions: ["温暖", "温缓", "温暧", "文暖"]),
        DictationWord(id: "d_g2_2", word: "碧绿", pinyin: "bì lǜ", grade: .grade2, meaning: "像碧玉一样青翠的绿色", exampleSentence: "池塘里铺满了碧绿的大荷叶。", cautionTip: "“碧”是王白石组成，“绿”绞丝旁。", distractorOptions: ["碧绿", "壁绿", "碧录", "闭绿"]),
        DictationWord(id: "d_g2_3", word: "风景", pinyin: "fēng jǐng", grade: .grade2, meaning: "自然和人文的优美景色", exampleSentence: "桂林山水风景如画，令人流连忘返。", cautionTip: "“景”上面是“日”，下面是“京”。", distractorOptions: ["风景", "风影", "丰景", "风警"]),
        DictationWord(id: "d_g2_4", word: "已经", pinyin: "yǐ jīng", grade: .grade2, meaning: "表示动作或状态完成了", exampleSentence: "我已经把今天的古诗背诵熟练了。", cautionTip: "“已”半封口，注意区分“己、已、巳”。", distractorOptions: ["已经", "己经", "以经", "已轻"]),
        DictationWord(id: "d_g2_5", word: "礼貌", pinyin: "lǐ mào", grade: .grade2, meaning: "待人谦恭有礼的举止", exampleSentence: "见到老师和长辈要主动问好，做有礼貌的好孩子。", cautionTip: "“礼”是示字旁“礻”，只有一点。", distractorOptions: ["礼貌", "理貌", "礼冒", "礼豹"]),
        DictationWord(id: "d_g2_6", word: "仔细", pinyin: "zǐ xì", grade: .grade2, meaning: "认真细心、不马虎", exampleSentence: "答完试卷后一定要仔细检查一遍。", cautionTip: "“仔”读 zǐ，单人旁加“子”。", distractorOptions: ["仔细", "子细", "仔系", "紫细"]),

        // 三年级
        DictationWord(id: "d_g3_1", word: "绚丽多彩", pinyin: "xuàn lì duō cǎi", grade: .grade3, meaning: "色彩灿烂丰富、耀眼美丽", exampleSentence: "秋天的枫叶和银杏把山谷装扮得绚丽多彩。", cautionTip: "“绚”是绞丝旁，与色彩丝线相关。", distractorOptions: ["绚丽多彩", "炫丽多彩", "绚利多彩", "绚丽多采"]),
        DictationWord(id: "d_g3_2", word: "准备", pinyin: "zhǔn bèi", grade: .grade3, meaning: "预先安排或筹划", exampleSentence: "同学们已经准备好了朗诵比赛。", cautionTip: "“准”是两点水，右边“隹”有四横。", distractorOptions: ["准备", "准背", "淮备", "准辈"]),
        DictationWord(id: "d_g3_3", word: "观察", pinyin: "guān chá", grade: .grade3, meaning: "仔细察看事物或现象", exampleSentence: "只要留心观察，就能发现大自然无穷的奥秘。", cautionTip: "“察”宝盖头下有“祭”，切勿少点。", distractorOptions: ["观察", "观查", "观插", "关察"]),
        DictationWord(id: "d_g3_4", word: "谦虚", pinyin: "qiān xū", grade: .grade3, meaning: "虚心不自满，乐于接受意见", exampleSentence: "陶罐面对铁罐的傲慢依然保持谦虚。", cautionTip: "“谦”言字旁加“兼”。", distractorOptions: ["谦虚", "歉虚", "谦须", "牵虚"]),
        DictationWord(id: "d_g3_5", word: "欣赏", pinyin: "xīn shǎng", grade: .grade3, meaning: "享受美好的事物并领略其趣味", exampleSentence: "小鹿在池塘边欣赏着自己美丽的倒影。", cautionTip: "“欣”左斤右欠，不要写成“新”。", distractorOptions: ["欣赏", "新赏", "心赏", "欣常"]),
        DictationWord(id: "d_g3_6", word: "智慧", pinyin: "zhì huì", grade: .grade3, meaning: "聪明才智与洞察力", exampleSentence: "赵州桥凝聚了古代劳动人民的卓越智慧。", cautionTip: "“慧”中间是横山“彐”，下面心字底。", distractorOptions: ["智慧", "知慧", "智惠", "致慧"]),

        // 四年级
        DictationWord(id: "d_g4_1", word: "宽阔", pinyin: "kuān kuò", grade: .grade4, meaning: "面积广大、视野开阔", exampleSentence: "午后一点左右，宽阔的钱塘江面横卧在眼前。", cautionTip: "“阔”门字框里面是“活”。", distractorOptions: ["宽阔", "宽扩", "宽括", "官阔"]),
        DictationWord(id: "d_g4_2", word: "随遇而安", pinyin: "suí yù ér ān", grade: .grade4, meaning: "在任何环境中都能顺应并感到安适", exampleSentence: "蟋蟀不像别的昆虫那样随遇而安，它慎重选择住址。", cautionTip: "“遇”走之底内是“禺”，最后三笔竖提点。", distractorOptions: ["随遇而安", "随寓而安", "遂遇而安", "随遇而按"]),
        DictationWord(id: "d_g4_3", word: "鼓舞", pinyin: "gǔ wǔ", grade: .grade4, meaning: "使人振奋、充满信心", exampleSentence: "老师温暖的鼓励极大地鼓舞了大家。", cautionTip: "“舞”上部四竖，下方左夕右舛。", distractorOptions: ["鼓舞", "鼓武", "故舞", "鼓午"]),
        DictationWord(id: "d_g4_4", word: "赞叹", pinyin: "zàn tàn", grade: .grade4, meaning: "高度称赞、由衷感叹", exampleSentence: "这件青瓷作品工艺精湛，令观众赞叹不已。", cautionTip: "“赞”下面为“贝”，不要写成“见”。", distractorOptions: ["赞叹", "暂叹", "赞汉", "赞谈"]),
        DictationWord(id: "d_g4_5", word: "清晰", pinyin: "qīng xī", grade: .grade4, meaning: "清楚明晰、毫不模糊", exampleSentence: "山谷里的空气清新，远处的山峰清晰可见。", cautionTip: "“晰”是日字旁，不是目字旁。", distractorOptions: ["清晰", "清析", "青晰", "清惜"]),
        DictationWord(id: "d_g4_6", word: "敏捷", pinyin: "mǐn jié", grade: .grade4, meaning: "反应迅速、动作灵敏", exampleSentence: "小松鼠在树枝间跳跃，身手十分敏捷。", cautionTip: "“捷”提手旁，右边竖笔下有一短横。", distractorOptions: ["敏捷", "敏截", "敏洁", "明捷"]),

        // 五年级
        DictationWord(id: "d_g5_1", word: "协调有序", pinyin: "xié tiáo yǒu xù", grade: .grade5, meaning: "配合得当、有条不紊", exampleSentence: "乡亲们走搭石时动作协调有序，像轻快的音乐。", cautionTip: "“序”广字头里是“予”，切勿多加一撇成“矛”。", distractorOptions: ["协调有序", "协调有续", "协条有序", "谐调有序"]),
        DictationWord(id: "d_g5_2", word: "辉煌", pinyin: "huī huáng", grade: .grade5, meaning: "光辉灿烂、成就卓著", exampleSentence: "圆明园昔日殿堂金碧辉煌，亭台楼阁玲珑剔透。", cautionTip: "“煌”是火字旁，不是日字旁。", distractorOptions: ["辉煌", "辉皇", "灰煌", "辉黄"]),
        DictationWord(id: "d_g5_3", word: "启迪", pinyin: "qǐ dí", grade: .grade5, meaning: "启发开导、激发思考", exampleSentence: "这本好书启迪了我的写作灵感。", cautionTip: "“迪”是走之底加“由”。", distractorOptions: ["启迪", "起迪", "启笛", "启敌"]),
        DictationWord(id: "d_g5_4", word: "肃然起敬", pinyin: "sù rán qǐ jìng", grade: .grade5, meaning: "形容产生严肃崇敬的心情", exampleSentence: "听到革命先辈的事迹，同学们无不肃然起敬。", cautionTip: "“肃”下部先写撇、竖，再写里面点撇。", distractorOptions: ["肃然起敬", "素然起敬", "肃然启敬", "速然起敬"]),
        DictationWord(id: "d_g5_5", word: "锻炼", pinyin: "duàn liàn", grade: .grade5, meaning: "通过练习或体育活动增强体质与本领", exampleSentence: "每天坚持锻炼身体，学习才更有精力。", cautionTip: "正确写法是“锻炼”（火字旁）！听写时别踩坑哦。", distractorOptions: ["锻炼", "锻练", "段炼", "断炼"]),
        DictationWord(id: "d_g5_6", word: "玲珑剔透", pinyin: "líng lóng tī tòu", grade: .grade5, meaning: "形容器物精致通明、结构精巧", exampleSentence: "这枚玉雕小熊猫玲珑剔透，栩栩如生。", cautionTip: "“玲珑”均为王字旁，“剔”为立刀旁。", distractorOptions: ["玲珑剔透", "玲珑惕透", "铃珑剔透", "玲龙剔透"]),

        // 六年级
        DictationWord(id: "d_g6_1", word: "别出心裁", pinyin: "bié chū xīn cái", grade: .grade6, meaning: "构思独创一格，与众不同", exampleSentence: "她的读书手抄报构图别出心裁，令人眼前一亮。", cautionTip: "“裁”内是“衣”，不要误写为“载”或“栽”。", distractorOptions: ["别出心裁", "别出心才", "别出心栽", "别出新裁"]),
        DictationWord(id: "d_g6_2", word: "悬崖峭壁", pinyin: "xuán yá qiào bì", grade: .grade6, meaning: "形容非常陡峭险峻的山崖", exampleSentence: "一棵苍松倔强地扎根在悬崖峭壁之间。", cautionTip: "“崖”上面是山字头，“峭”山字旁。", distractorOptions: ["悬崖峭壁", "悬涯峭壁", "悬崖俏壁", "悬崖峭碧"]),
        DictationWord(id: "d_g6_3", word: "惟妙惟肖", pinyin: "wéi miào wéi xiào", grade: .grade6, meaning: "描写或模仿得极其逼真传神", exampleSentence: "画师笔下的竹林和小熊猫画得惟妙惟肖。", cautionTip: "“肖”在此处读 xiào（相似），不要误读 xiāo。", distractorOptions: ["惟妙惟肖", "唯妙唯俏", "惟妙惟消", "维妙维肖"]),
        DictationWord(id: "d_g6_4", word: "囫囵吞枣", pinyin: "hú lún tūn zǎo", grade: .grade6, meaning: "比喻读书不加思考、笼统接受", exampleSentence: "阅读经典名著要细细品味，切忌囫囵吞枣。", cautionTip: "“囫囵”都是大口框“囗”。", distractorOptions: ["囫囵吞枣", "勿沦吞枣", "囫伦吞枣", "湖沦吞枣"]),
        DictationWord(id: "d_g6_5", word: "司空见惯", pinyin: "sī kōng jiàn guàn", grade: .grade6, meaning: "某事常见，不足为奇", exampleSentence: "科学家往往能从司空见惯的现象中发现真理。", cautionTip: "“惯”是竖心旁加“贯”。", distractorOptions: ["司空见惯", "司空见贯", "丝空见惯", "司公见惯"]),
        DictationWord(id: "d_g6_6", word: "精益求精", pinyin: "jīng yì qiú jīng", grade: .grade6, meaning: "已经很好，还力求更加完美", exampleSentence: "对待每一篇习作和每一笔书法，我们都要精益求精。", cautionTip: "“益”表示“更加”，不要写成“意”。", distractorOptions: ["精益求精", "精意求精", "精易求精", "惊益求精"])
    ]

    static func dictationWords(for grade: GradeLevel) -> [DictationWord] {
        dictationWords.filter { $0.grade == grade }
    }
}
