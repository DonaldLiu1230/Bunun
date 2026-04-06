//
//  ContentView.swift
//  Bunun
//
//  Created by 劉家齊 on 2026/4/5.
//

import SwiftUI
import AVFoundation

struct ContentView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                HeroHeaderView()

                IntroSectionView()
                
                DistributionSectionView()

                ClothingSectionView()

                LifeStyleSectionView()

                BununSongSectionView()

                FestivalSectionView()

                LegendSectionView()

                LanguageSectionView()
            }
            .padding(.vertical, 20)
        }
        .background(Color(.systemGroupedBackground))
    }
}

// 主標題
struct HeroHeaderView: View {
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            Image("bunun_header")
                .resizable()
                .scaledToFill()
                .frame(width: 370, height: 280)
                .clipped()

            LinearGradient(
                colors: [.clear, .black.opacity(0.72)],
                startPoint: .top,
                endPoint: .bottom
            )

            VStack(alignment: .trailing, spacing: 10) {
                Text("布農族 Bunun")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)

                Text("山林中的歌聲，延續至今的文化記憶")
                    .font(.headline)
                    .foregroundStyle(.white)

                HStack(spacing: 8) {
                    ChipView(text: "高山文化", darkMode: true)
                    ChipView(text: "八部合音", darkMode: true)
                    ChipView(text: "射耳祭", darkMode: true)
                }
            }
            .padding(20)
        }
        .frame(height: 280)
        .clipShape(RoundedRectangle(cornerRadius: 26))
        .padding(.horizontal, 20)
        .padding(.top, 6)
    }
}

// 布農族簡介
struct IntroSectionView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionTitleView(title: "認識布農族", subtitle: "")

            Text("""
                    布農族是臺灣原住民族之一，主要分布在中央山脈兩側海拔較高的地區，因此也常被視為與高山環境關係密切的族群。
                    布農族人自許為中央山脈的守護者，並因歷史遷移而形成遼闊的分布範圍；在社會組織上，則以父系大家庭為基礎。
                    除了山林生活之外，布農族也發展出獨特的祭儀、音樂、語言與信仰文化。
                 """)
                .font(.body)
                .lineSpacing(5)

            HStack(spacing: 10) {
                ChipView(text: "中央山脈守護神", darkMode: false)
                ChipView(text: "父系社會", darkMode: false)
            }
        }
        .padding(20)
        .background(Color.contentCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color.contentCardBorder, lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
        .padding(.horizontal, 20)
    }
}

// 分布地區
struct DistributionSectionView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionTitleView(title: "分布地區", subtitle: "")

            Text("""
                    布農族主要分布在中央山脈兩側海拔約 500 至 1,500 公尺的地區，是原住民族中分布海拔較高的族群，主要包括南投、花蓮、臺東與高雄的山區部落。
                    除此之外，布農族也因地緣與文化差異，發展出卓社群、卡社群、丹社群、巒社群與郡社群五個社群，展現出遼闊分布下的多樣文化樣貌。
                 """)
                .font(.body)
                .lineSpacing(5)

            Image("bunun_map")
                .resizable()
                .scaledToFit()
                .clipShape(RoundedRectangle(cornerRadius: 18))

            HStack(spacing: 8) {
                ChipView(text: "南投", darkMode: false)
                ChipView(text: "花蓮", darkMode: false)
                ChipView(text: "臺東", darkMode: false)
                ChipView(text: "高雄", darkMode: false)
            }
        }
        .padding(20)
        .background(Color.contentCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color.contentCardBorder, lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
        .padding(.horizontal, 20)
    }
}

// 傳統服飾
struct ClothingSectionView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionTitleView(title: "傳統服飾", subtitle: "")
            
            Text("""
                    布農族的傳統服飾不只是穿著，也承載了遷徙記憶、生活智慧與文化美感。早期常以苧麻、獸皮製作衣物，後來也加入棉線與毛線等材料。
                    男性最具代表的服飾是對襟無領無袖的長上衣，並常在背面織出鮮明的幾何紋樣。
                    女性的服飾則因地區不同而有差異，例如南投、花蓮地區常見右襟長袖上衣，搭配七分長褲或長裙；臺東、高雄地區則可見連身長衣，不同地區的服飾與飾品各有特色。
                 """)
                .font(.body)
                .lineSpacing(5)
            
            Image("bunun_clothing")
                .resizable()
                .scaledToFill()
                .clipShape(RoundedRectangle(cornerRadius: 18))
        }
        .padding(20)
        .background(Color.contentCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color.contentCardBorder, lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
        .padding(.horizontal, 20)
    }
}

// 生活方式
struct LifeStyleSectionView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionTitleView(
                title: "生活方式",
                subtitle: "布農族的生活與高山環境密切相關，從山林、狩獵到農耕與小米文化，都展現出與自然共處的生活智慧。"
            )

            LifeStyleCardView(
                title: "山林生活",
                description: "布農族主要生活在高山地區，部落與山林關係密切。山不只是居住環境，也影響交通、飲食、勞動方式，以及族人認識世界的方法。",
                symbol: "mountain.2.fill",
                imageName: "life_mountain")

            LifeStyleCardView(
                title: "狩獵文化",
                description: "狩獵是布農族傳統生活的重要一部分，不只是取得食物，也和成年訓練、責任分工、技藝傳承及祭儀文化有關，因此具有生活與文化上的雙重意義。",
                symbol: "figure.archery",
                imageName: "life_hunting"
            )

            LifeStyleCardView(
                title: "農耕與小米",
                description: "除了狩獵之外，農耕也是布農族的重要生活基礎，其中小米尤其具有代表性。小米不只是糧食來源，也和播種、收穫、進倉等歲時祭儀緊密相連。",
                symbol: "leaf.fill",
                imageName: "life_millet"
            )

            LifeStyleCardView(
                title: "向自然學習",
                description: "對布農族來說，大自然不只是背景，而是重要的老師。族人會從天候、地形、動植物活動與季節變化中累積知識，並把這些經驗融入生活判斷與文化傳承之中。",
                symbol: "sparkles",
                imageName: "life_nature"
            )
        }
        .padding(20)
        .background(Color.contentCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color.contentCardBorder, lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
        .padding(.horizontal, 20)
    }
}

// 生活方式卡片
struct LifeStyleCardView: View {
    let title: String
    let description: String
    let symbol: String
    let imageName: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 10) {
                Image(systemName: symbol)
                    .font(.title3)
                    .foregroundStyle(.green)
                    .frame(width: 24)

                VStack(alignment: .leading, spacing: 8) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(title)
                            .font(.headline)

                        Rectangle()
                            .frame(width: 45, height: 2)
                            .foregroundStyle(Color.green)
                    }

                    Text(description)
                        .font(.subheadline)
                        .lineSpacing(5)
                }
            }

            Image(imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 150)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 14))
        }
        .padding(16)
        .background(Color.greenCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

// 八部合音
struct BununSongSectionView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionTitleView(title: "聽見八部合音", subtitle: "")

            Text("「八部合音」是布農族最具代表的傳統歌唱文化，原本與小米播種祭中的祈禱小米豐收歌有關。它以獨特而和諧的合音聞名，展現布農族對自然、天神與團體合作的重視，而在今日不同部落的重要祭儀或文化活動中，也常能聽見這個歌聲。")
                .font(.body)
                .lineSpacing(5)
            
            Image("bunun_song")
                .resizable()
                .scaledToFill()
                .clipShape(RoundedRectangle(cornerRadius: 18))

            Link(destination: URL(string: "https://www.youtube.com/watch?v=Y-9bzsHHKSE&t=417s")!) {
                HStack {
                    Image(systemName: "play.fill")
                    Text("前往觀看影片")
                        .fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 13)
                .background(Color.blue.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .foregroundStyle(.blue)

            Text("來源：族語E樂園 影音中心")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(20)
        .background(Color.contentCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color.contentCardBorder, lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
        .padding(.horizontal, 20)
    }
}

// 歲時祭儀
struct FestivalSectionView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionTitleView(
                title: "重要歲時祭儀",
                subtitle: "布農族的祭儀非常多，幾乎一年四季都有不同的重要儀式，並和農耕、狩獵、健康、生命禮俗等生活節奏緊密相連。這些祭典不只是儀式，也反映了布農族珍惜自然、重視傳承與凝聚部落的文化精神。"
            )

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 16) {
                    FestivalCardView(
                        title: "射耳祭",
                        summary: "約在 4 至 5 月舉行，是布農族一年之中最盛大的祭典。祭典前，男性族人會先上山狩獵，準備鹿耳與獸肉等祭儀用品，女性則釀酒為祭典做準備。",
                        fullDescription: "約在 4 至 5 月舉行，是布農族一年之中最盛大的祭典。祭典前，男性族人會先上山狩獵，準備鹿耳與獸肉等祭儀用品，女性則釀酒為祭典做準備。正式儀式通常從清晨開始，由家中男性與孩童參與，女性在主要祭儀進行時不得加入。最重要的部分是射耳，族人輪流射向鹿耳，藉此祈求狩獵豐收與農作順利。之後還會進行火祭、祭槍、祭獸肉等儀式，並透過報戰功或頌功宴展現能力、凝聚部落，也讓文化在參與中被記住與延續。",
                        tag: "狩獵",
                        symbol: "target",
                        imageName: "festival_ear"
                    )

                    FestivalCardView(
                        title: "驅疫祭",
                        summary: "約在 6 至 7 月天氣最炎熱的時候舉行。布農族相信萬物有靈，也相信精靈有善惡之分，會影響人的健康與禍福，因此會透過驅疫祭來驅逐病魔與不祥。",
                        fullDescription: "約在 6 至 7 月天氣最炎熱的時候舉行。布農族相信萬物有靈，也相信精靈有善惡之分，會影響人的健康與禍福，因此會透過驅疫祭來驅逐病魔與不祥。祭典當天，家人會先離開住屋，由家中長者拿著葫蘆瓢盛滿流動的清水，再用山莓草沾水灑在屋子四周，同時進行祝禱。接著，全家人會用草沾水拍打眼睛、臉和身體，象徵把病氣洗去，再把草拋向遠方，將惡靈送走。完成儀式後，家人重新換上新水，接下來幾天則盡情飲酒、唱歌、作樂，象徵重新回到平安喜樂的生活。",
                        tag: "平安",
                        symbol: "cross.case.fill",
                        imageName: "festival_sickness"
                    )

                    FestivalCardView(
                        title: "嬰兒祭",
                        summary: "約在每年 6 至 8 月舉行，是布農族重要的生命禮儀之一。凡是家中在過去一年內有新生兒誕生，都會在這一天預先釀酒或宰豬，為祭典做準備。",
                        fullDescription: "約在每年 6 至 8 月舉行，是布農族重要的生命禮儀之一。凡是家中在過去一年內有新生兒誕生，都會在這一天預先釀酒或宰豬，為祭典做準備。儀式中，長者會替嬰兒戴上由石菖蒲、薏苡等材料串成的項鍊，象徵祝福、守護與驅邪避凶；有些地方也會在這天第一次為嬰兒穿上族服，並替嬰兒命名。對布農族而言，嬰兒祭不只是掛上一串項鍊，而是讓孩子正式被家族、部落與祖靈看見，並在祝福中迎向成長。",
                        tag: "祝福",
                        symbol: "figure.and.child.holdinghands",
                        imageName: "festival_baby"
                    )

                    FestivalCardView(
                        title: "小米播種祭",
                        summary: "約在 11 至 12 月舉行，是布農族重要的農耕祭儀之一。因為小米是傳統生活中的主要糧食，所以在播種前一定要先透過祭典，向祖靈與眾神告知農事即將開始。",
                        fullDescription: "約在 11 至 12 月舉行，是布農族重要的農耕祭儀之一。因為小米是傳統生活中的主要糧食，所以在播種前一定要先透過祭典，向祖靈與眾神告知農事即將開始，並祈求小米順利發芽、生長、遠離蟲害，最後獲得豐收。祭典當天，司祭者會依夢兆決定的吉日到田裡試播，插立芳草作為祭壇，並以祭器和祈禱詞進行祝禱。播種期間也有許多禁忌，例如某些食物不能吃、農具不慎相勾時要立即祭拜解厄。著名的祈禱小米豐收歌，也是在這個時候演唱，讓播種不只是勞動，更是和祖靈、自然相連的開端。",
                        tag: "播種",
                        symbol: "leaf.fill",
                        imageName: "festival_sowing"
                    )

                    FestivalCardView(
                        title: "小米進倉祭",
                        summary: "約在 8 至 9 月小米曬乾之後舉行。族人會把原本暫時存放在田中小屋的小米，一把一把接力送進家中的穀倉，象徵一整年的農作終於完成。",
                        fullDescription: "約在 8 至 9 月小米曬乾之後舉行。族人會把原本暫時存放在田中小屋的小米，一把一把接力送進家中的穀倉，象徵一整年的農作終於完成。儀式中，司祭者會揮動祭器，將酒灑在高高堆起的小米上，祭告祖靈，同時祈求這些堆積如山的小米永遠吃不完。對布農族來說，穀倉中的小米越多，代表一家越富足，也越有能力借糧、幫助其他欠收的人家。因此，小米進倉祭不只是收成的儀式，也帶有責任、分享與部落互助的意義。",
                        tag: "收成",
                        symbol: "shippingbox.fill",
                        imageName: "festival_storage"
                    )
                }
            }
        }
        .padding(20)
        .background(Color.contentCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color.contentCardBorder, lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
        .padding(.horizontal, 20)
    }
}

// 歲時祭儀卡片
struct FestivalCardView: View {
    let title: String
    let summary: String
    let fullDescription: String
    let tag: String
    let symbol: String
    let imageName: String

    @State private var isExpanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: symbol)
                .font(.title2)
                .foregroundStyle(.yellow)

            Text(title)
                .font(.headline)

            Text(isExpanded ? fullDescription : summary)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineSpacing(5)

            Button {
                isExpanded.toggle()
            } label: {
                Text(isExpanded ? "收合" : "展開更多")
                    .font(.caption)
                    .foregroundStyle(.yellow)
            }
            .buttonStyle(.plain)

            Image(imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 130)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 14))

            Text(tag)
                .font(.caption)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(Color.yellowTagBackground)
                .overlay(
                    Capsule()
                        .stroke(Color.yellowTagStroke, lineWidth: 1)
                )
                .clipShape(Capsule())
        }
        .padding(18)
        .frame(width: 245, alignment: .topLeading)
        .background(Color.yellowCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
    }
}

// 傳說故事
struct LegendSectionView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionTitleView(
                title: "傳說故事",
                subtitle: "布農族的傳說故事，不只是古老的神話，更是一代一代流傳下來的生活記憶。故事裡有著族人對祖先、自然與規矩的理解，在聽這些故事的時候，除了能知道過去可能發生了什麼，也會明白為什麼有些生活習俗會一直留到現在。"
            )

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 16) {
                    LegendCardView(
                        title: "射日英雄",
                        summary: "很久以前，天上有兩個太陽輪流照耀大地，白天又長又熱，讓族人的生活十分艱難。",
                        fullDescription: """
                        很久以前，天上有兩個太陽輪流照耀大地，白天又長又熱，讓族人的生活十分艱難。土地被曬得滾燙，田裡的作物枯黃，就連放在田邊的嬰兒也可能被烈日奪走生命。
                        為了讓族人不再受苦，布農族人踏上漫長的旅程，一路追著太陽前進。走了很多很多年之後，終於有人拉弓射中了其中一個太陽的眼睛。傳說那個受傷的太陽後來變成了月亮，也把日夜規律一起帶給了布農族人。
                        從那以後，族人開始依著月亮的圓缺安排耕種，也依著月亮的節奏舉行祭儀，日子終於有了可以遵循的秩序。
                        """,
                        tag: "太陽＆月亮",
                        symbol: "sun.max.fill",
                        imageName: "legend_sun"
                    )

                    LegendCardView(
                        title: "從葫蘆花來的男人",
                        summary: "傳說有一天，天空落下一朵金色的葫蘆花，花裡竟然爬出一隻小小的蟲。",
                        fullDescription: """
                        傳說有一天，天空落下一朵金色的葫蘆花，花裡竟然爬出一隻小小的蟲。
                        日子一天天過去，小蟲慢慢長大，最後竟變成一位高大又強壯的男人。四周的花草樹木、飛禽走獸看見了，都驚訝地喊著「Bunun、Bunun」，也就是「人」的意思。
                        於是，這位從葫蘆花裡來的男人，就成了祖先傳說故事裡最神祕的開端。
                        """,
                        tag: "布農起源",
                        symbol: "leaf.fill",
                        imageName: "legend_gourd"
                    )

                    LegendCardView(
                        title: "人蛇之約",
                        summary: "從前，一位布農族婦女想替丈夫織出最美的胸袋，因此向百步蛇借來小蛇觀察花紋。",
                        fullDescription: """
                        從前，一位布農族婦女想替丈夫織出最美的胸袋，因此向百步蛇借來小蛇觀察花紋。她覺得百步蛇身上的花紋非常漂亮，想把那樣的紋樣仔細記下再織進布裡。
                        原本這是一段默認的信任關係，可是後來因為照顧不周小蛇死了，原本的信任也跟著破裂。之後，人與百步蛇之間經歷了怨恨與衝突，因為雙方死傷慘重，最後才訂下互不侵犯的約定。
                        一直到現在，布農族人還是遵守這個約定，所以祖先不會殺死百步蛇，百步蛇也不會亂咬布農族人。而在布農族語裡，百步蛇被稱作「Kaviath」，也就是朋友的意思。
                        """,
                        tag: "朋友約定",
                        symbol: "tortoise.fill",
                        imageName: "legend_snake"
                    )
                }
            }
        }
        .padding(20)
        .background(Color.contentCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color.contentCardBorder, lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
        .padding(.horizontal, 20)
    }
}

// 傳說故事卡片
struct LegendCardView: View {
    let title: String
    let summary: String
    let fullDescription: String
    let tag: String
    let symbol: String
    let imageName: String

    @State private var isExpanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: symbol)
                .font(.title2)
                .foregroundStyle(.purple)

            Text(title)
                .font(.headline)

            Text(isExpanded ? fullDescription : summary)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineSpacing(4)

            Button {
                isExpanded.toggle()
            } label: {
                Text(isExpanded ? "收合" : "展開更多")
                    .font(.caption)
                    .foregroundStyle(.purple)
            }
            .buttonStyle(.plain)

            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 14))

            Text(tag)
                .font(.caption)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(Color.purpleTagBackground)
                .overlay(
                    Capsule()
                        .stroke(Color.purpleTagStroke, lineWidth: 1)
                )
                .clipShape(Capsule())
        }
        .padding(18)
        .frame(width: 245, alignment: .topLeading)
        .background(Color.purpleCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
    }
}

// 布農族語
struct LanguageSectionView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionTitleView(title: "常用布農族語", subtitle: "")

            Text("以下族語發音以郡群布農語示範。")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    LanguagePhraseCardView(
                        word: "bunun",
                        meaning: "布農族／人",
                        audioFileName: "language_bunun"
                    )

                    LanguagePhraseCardView(
                        word: "uninang",
                        meaning: "謝謝",
                        audioFileName: "language_uninang"
                    )

                    LanguagePhraseCardView(
                        word: "mihumisang",
                        meaning: "你好；再見／好（問候祝福）",
                        audioFileName: "language_mihumisang"
                    )
                }
            }
        }
        .padding(20)
        .background(Color.contentCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
        .padding(.horizontal, 20)
    }
}

// 布農族語發音卡片
struct LanguagePhraseCardView: View {
    let word: String
    let meaning: String
    let audioFileName: String

    @State private var player: AVAudioPlayer?
    @State private var animateSymbol = 0

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(word)
                .font(.title3)
                .fontWeight(.bold)

            Text(meaning)
                .font(.subheadline)

            Button {
                let dataAsset = NSDataAsset(name: audioFileName)!
                player = try! AVAudioPlayer(data: dataAsset.data)
                player?.prepareToPlay()
                player?.play()

                animateSymbol += 1
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: "speaker.wave.3.fill")
                        .symbolEffect(.variableColor.cumulative, options: .speed(2), value: animateSymbol)

                    Text("播放發音")
                        .fontWeight(.medium)
                }
                .foregroundStyle(.primary)
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
                .background(Color.brownButtonBackground)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.brownButtonStroke, lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .buttonStyle(.plain)
        }
        .padding(18)
        .frame(width: 230, alignment: .topLeading)
        .background(Color.brownCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 22))
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
    }
}

// 段落標題
struct SectionTitleView: View {
    let title: String
    let subtitle: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.title2)
                .fontWeight(.bold)

            if subtitle != "" {
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

// 底部膠囊標籤
struct ChipView: View {
    let text: String
    let darkMode: Bool

    var body: some View {
        Text(text)
            .font(.caption)
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(darkMode ? Color.white.opacity(0.18) : Color.lightChipBackground)
            .overlay(
                Capsule()
                    .stroke(darkMode ? Color.white.opacity(0.18) : Color.lightChipBorder, lineWidth: 1)
            )
            .foregroundStyle(darkMode ? .white : .primary)
            .clipShape(Capsule())
    }
}

// Dark mode 顏色
extension Color {
    static let contentCardBackground = Color(
        uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark
                ? UIColor(red: 0.18, green: 0.19, blue: 0.22, alpha: 1.0)
                : UIColor.systemBackground
        }
    )
    static let contentCardBorder = Color(
        uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark
                ? UIColor.white.withAlphaComponent(0.08)
                : UIColor.black.withAlphaComponent(0.05)
        }
    )
    static let greenCardBackground = Color(
        uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark
                ? UIColor.systemGreen.withAlphaComponent(0.18)
                : UIColor.systemGreen.withAlphaComponent(0.08)
        }
    )
    static let yellowCardBackground = Color(
        uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark
                ? UIColor.systemYellow.withAlphaComponent(0.18)
                : UIColor.systemYellow.withAlphaComponent(0.10)
        }
    )
    static let yellowTagBackground = Color(
        uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark
                ? UIColor.systemYellow.withAlphaComponent(0.28)
                : UIColor.systemYellow.withAlphaComponent(0.16)
        }
    )
    static let yellowTagStroke = Color(
        uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark
                ? UIColor.systemYellow.withAlphaComponent(0.58)
                : UIColor.systemYellow.withAlphaComponent(0.42)
        }
    )
    static let purpleCardBackground = Color(
        uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark
                ? UIColor.systemPurple.withAlphaComponent(0.18)
                : UIColor.systemPurple.withAlphaComponent(0.10)
        }
    )
    static let purpleTagBackground = Color(
        uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark
                ? UIColor.systemPurple.withAlphaComponent(0.28)
                : UIColor.systemPurple.withAlphaComponent(0.16)
        }
    )
    static let purpleTagStroke = Color(
        uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark
                ? UIColor.systemPurple.withAlphaComponent(0.58)
                : UIColor.systemPurple.withAlphaComponent(0.42)
        }
    )
    static let brownCardBackground = Color(
        uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark
                ? UIColor.brown.withAlphaComponent(0.22)
                : UIColor.brown.withAlphaComponent(0.12)
        }
    )
    static let brownButtonBackground = Color(
        uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark
                ? UIColor.brown.withAlphaComponent(0.28)
                : UIColor.brown.withAlphaComponent(0.16)
        }
    )
    static let brownButtonStroke = Color(
        uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark
                ? UIColor.brown.withAlphaComponent(0.48)
                : UIColor.brown.withAlphaComponent(0.35)
        }
    )
    static let lightChipBackground = Color(
        uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark
                ? UIColor.systemGray3.withAlphaComponent(0.34)
                : UIColor.systemGray4.withAlphaComponent(0.32)
        }
    )
    static let lightChipBorder = Color(
        uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark
                ? UIColor.white.withAlphaComponent(0.10)
                : UIColor.black.withAlphaComponent(0.06)
        }
    )
}

#Preview {
    ContentView()
}
