import SwiftUI
import UIKit

let raw = """
시편 23:1|하나님은 나를 돌보시는 목자이시니 부족함이 없습니다.
이사야 41:10|두려워하지 마세요. 하나님이 함께하시며 힘을 주십니다.
마태복음 11:28|지치고 무거운 짐을 진 사람은 예수님께 나아오세요. 쉼을 주십니다.
빌립보서 4:6|걱정 대신 감사하는 마음으로 하나님께 기도하세요.
시편 46:1|하나님은 우리의 피난처이며 어려울 때 가까이 계시는 힘입니다.
요한복음 14:27|예수님이 주시는 평안은 세상이 주는 평안과 다릅니다.
로마서 8:38-39|어떤 것도 하나님의 사랑에서 우리를 떼어 놓을 수 없습니다.
시편 121:2|나의 도움은 하늘과 땅을 지으신 하나님에게서 옵니다.
잠언 3:5|자신의 판단에만 의지하지 말고 온 마음으로 하나님을 신뢰하세요.
데살로니가전서 5:16|언제나 기뻐하세요.
데살로니가전서 5:17|기도를 멈추지 마세요.
데살로니가전서 5:18|모든 상황에서 감사하세요.
시편 34:18|하나님은 마음이 무너진 사람 가까이에 계십니다.
마태복음 5:4|슬퍼하는 사람은 위로를 받을 것입니다.
시편 147:3|하나님은 상한 마음을 고치고 그 상처를 싸매십니다.
고린도후서 12:9|하나님의 능력은 약함 속에서 온전히 드러납니다.
빌립보서 4:13|힘을 주시는 분 안에서 모든 일을 감당할 수 있습니다.
여호수아 1:9|용기를 내세요. 어디를 가든 하나님이 함께하십니다.
시편 27:1|하나님이 나의 빛과 구원이시니 누구를 두려워하겠습니까.
로마서 15:13|소망의 하나님이 믿음 안에서 기쁨과 평안을 채워 주시기를 바랍니다.
고린도전서 13:4|사랑은 인내하며 친절합니다.
고린도전서 13:5|사랑은 자기 유익만 구하지 않고 쉽게 화내지 않습니다.
고린도전서 13:7|사랑은 모든 것을 견디며 믿고 바라며 참습니다.
고린도전서 13:13|믿음과 소망과 사랑 가운데 가장 큰 것은 사랑입니다.
요한일서 4:19|하나님이 먼저 우리를 사랑하셨기에 우리도 사랑합니다.
요한일서 4:18|온전한 사랑은 두려움을 몰아냅니다.
요한복음 15:12|예수님이 우리를 사랑하신 것처럼 서로 사랑하세요.
에베소서 4:32|서로 친절하고 따뜻하게 대하며 용서하세요.
골로새서 3:14|무엇보다 사랑을 입으세요. 사랑은 모든 것을 하나로 묶습니다.
로마서 12:10|서로 깊이 사랑하고 존중하기를 먼저 하세요.
마태복음 7:7|구하고 찾고 문을 두드리세요.
예레미야 33:3|하나님께 부르짖으세요. 응답하시고 알지 못한 일을 보여 주십니다.
시편 50:15|어려운 날에 하나님을 부르세요.
야고보서 1:5|지혜가 부족하다면 후히 주시는 하나님께 구하세요.
요한일서 5:14|하나님의 뜻에 따라 구할 때 그분은 우리의 기도를 들으십니다.
마태복음 6:6|은밀한 곳에서 하나님께 기도하세요.
시편 62:8|언제나 하나님을 신뢰하고 마음을 그 앞에 쏟아 놓으세요.
골로새서 4:2|감사하는 마음으로 깨어 기도하세요.
로마서 12:12|소망으로 기뻐하고 어려움 속에서 인내하며 기도에 힘쓰세요.
시편 145:18|하나님은 진실하게 부르는 모든 사람 가까이에 계십니다.
히브리서 11:1|믿음은 바라는 것에 대한 확신이며 보이지 않는 것의 증거입니다.
고린도후서 5:7|우리는 보이는 것이 아니라 믿음으로 살아갑니다.
마가복음 9:23|믿는 사람에게는 모든 것이 가능합니다.
로마서 10:17|믿음은 그리스도의 말씀을 듣는 데서 생겨납니다.
시편 37:5|당신의 길을 하나님께 맡기고 신뢰하세요.
잠언 16:3|하는 일을 하나님께 맡기세요.
이사야 40:31|하나님을 기다리는 사람은 새 힘을 얻습니다.
시편 56:3|두려운 날에 나는 하나님을 신뢰합니다.
히브리서 12:2|믿음의 시작과 완성이신 예수님을 바라보세요.
마태복음 17:20|겨자씨만 한 믿음도 큰 일을 이룰 수 있습니다.
마태복음 6:34|내일의 걱정을 오늘로 가져오지 마세요.
시편 118:24|오늘은 하나님이 만드신 날이니 기뻐합시다.
전도서 3:1|모든 일에는 때가 있습니다.
잠언 4:23|무엇보다 마음을 지키세요. 삶의 샘이 거기서 나옵니다.
에베소서 5:15-16|지혜롭게 살아가며 시간을 소중히 사용하세요.
골로새서 3:23|무슨 일을 하든 하나님께 하듯 마음을 다하세요.
시편 90:12|우리의 날을 헤아려 지혜로운 마음을 얻게 해 주세요.
잠언 16:9|사람은 길을 계획하지만 하나님이 걸음을 이끄십니다.
미가 6:8|정의를 행하고 인애를 사랑하며 겸손히 하나님과 걸으세요.
마태복음 5:16|선한 행실로 사람들 앞에 빛을 비추세요.
로마서 5:3-4|고난은 인내를, 인내는 연단을, 연단은 소망을 이룹니다.
야고보서 1:12|시험을 견디는 사람은 복이 있습니다.
시편 30:5|밤에 울음이 머물러도 아침에는 기쁨이 찾아옵니다.
고린도후서 4:16|겉사람은 쇠하여도 속사람은 날마다 새로워집니다.
베드로전서 5:7|모든 염려를 하나님께 맡기세요. 그분이 돌보십니다.
요한복음 16:33|세상에서 어려움을 겪어도 용기를 내세요. 예수님이 세상을 이기셨습니다.
시편 55:22|짐을 하나님께 맡기세요. 그분이 붙들어 주십니다.
이사야 43:2|깊은 물을 지나도 하나님이 함께하십니다.
예레미야애가 3:22-23|하나님의 긍휼은 다하지 않으며 아침마다 새롭습니다.
로마서 8:28|하나님을 사랑하는 사람에게 모든 일이 함께 선을 이룹니다.
마태복음 5:9|평화를 이루는 사람은 하나님의 자녀라 불릴 것입니다.
로마서 12:18|가능한 한 모든 사람과 평화롭게 지내세요.
잠언 15:1|부드러운 대답은 분노를 가라앉힙니다.
야고보서 1:19|듣기는 빠르게, 말하기와 화내기는 느리게 하세요.
갈라디아서 6:2|서로의 짐을 나누어 지세요.
빌립보서 2:3|겸손한 마음으로 다른 사람을 자신보다 귀하게 여기세요.
히브리서 10:24|서로 사랑과 선한 일을 격려하세요.
잠언 17:17|친구는 언제나 사랑하며 어려울 때 형제처럼 함께합니다.
누가복음 6:31|대접받고 싶은 대로 다른 사람을 대하세요.
마태복음 5:44|원수를 사랑하고 박해하는 사람을 위해 기도하세요.
시편 119:105|하나님의 말씀은 내 발을 비추는 등불이며 길을 밝히는 빛입니다.
시편 1:2|하나님의 가르침을 기뻐하고 밤낮으로 묵상하세요.
요한복음 8:32|진리를 알게 될 때 진리가 여러분을 자유롭게 합니다.
디모데후서 3:16|성경은 하나님의 감동으로 주어져 가르침과 바른 삶에 유익합니다.
히브리서 4:12|하나님의 말씀은 살아 있고 힘이 있습니다.
마태복음 4:4|사람은 빵만이 아니라 하나님의 말씀으로 살아갑니다.
시편 119:11|하나님께 죄짓지 않도록 말씀을 마음에 간직합니다.
야고보서 1:22|말씀을 듣기만 하지 말고 실천하세요.
요한복음 15:5|예수님 안에 머무는 사람은 많은 열매를 맺습니다.
갈라디아서 5:22-23|성령의 열매는 사랑과 기쁨과 평안과 인내와 친절과 선함과 신실함과 온유와 절제입니다.
요한복음 3:16|하나님은 세상을 사랑하셔서 독생자를 주셨습니다.
에베소서 2:8|우리는 믿음을 통해 은혜로 구원받았습니다.
고린도후서 5:17|그리스도 안에 있는 사람은 새로운 존재입니다.
로마서 8:1|그리스도 예수 안에 있는 사람에게는 정죄가 없습니다.
요한일서 1:9|죄를 고백하면 하나님은 용서하시고 깨끗하게 하십니다.
시편 103:12|하나님은 동과 서가 먼 것처럼 우리의 죄를 멀리 옮기십니다.
요한복음 11:25|예수님은 부활이며 생명이십니다.
요한계시록 21:4|하나님은 모든 눈물을 닦아 주시고 죽음과 슬픔이 사라지게 하십니다.
민수기 6:24-26|하나님이 당신을 복 주시고 지키시며 평안을 주시기를 바랍니다.
마태복음 28:20|예수님은 세상 끝날까지 우리와 함께하십니다.
"""
struct Verse: Identifiable { let id: Int; let ref: String; let text: String }
let verses = raw.split(separator: "\n").enumerated().map { i, line -> Verse in
 let p = line.split(separator: "|", maxSplits: 1); return Verse(id: i, ref: String(p[0]), text: String(p[1]))
}
@main struct MINDApp: App { var body: some Scene { WindowGroup { Feed() } } }
struct Feed: View {
    @AppStorage("startDay") private var startDay = ""
    @AppStorage("favorites") private var favorites = ""
    @State private var position: Int? = 0
    @State private var saved = false
    @State private var now = Date()
    @Environment(\.scenePhase) private var phase

    private let colors: [UInt32] = [
        0x192e25, 0x292c39, 0x49372e,
        0x293a42, 0x343d2d, 0x25312c,
        0x413d35, 0x343047, 0x263d40,
        0x192822
    ]

    var day: Int {
        let calendar = Calendar.current
        let start = Date(
            timeIntervalSince1970:
                Double(startDay) ?? now.timeIntervalSince1970
        )
        let days = calendar.dateComponents(
            [.day],
            from: calendar.startOfDay(for: start),
            to: calendar.startOfDay(for: now)
        ).day ?? 0

        return min(9, max(0, days))
    }

    var liked: Set<Int> {
        Set(favorites.split(separator: ",").compactMap {
            Int($0)
        })
    }

    func toggle(_ id: Int) {
        var items = liked

        if items.contains(id) {
            items.remove(id)
        } else {
            items.insert(id)
        }

        favorites = items.sorted()
            .map { String($0) }
            .joined(separator: ",")
    }

    func refresh(_ date: Date) {
        let old = day
        now = date

        if old != day {
            position = 0
        }
    }

    var body: some View {
        ZStack(alignment: .top) {
            Color.black.ignoresSafeArea()
            feedContent
            header
        }
        .foregroundStyle(Color.white)
        .preferredColorScheme(.dark)
        .onAppear {
            if startDay.isEmpty {
                startDay = String(now.timeIntervalSince1970)
            }
        }
        .onChange(of: phase) { _, newPhase in
            if newPhase == .active {
                refresh(Date())
            }
        }
        .onReceive(
            Timer.publish(
                every: 30,
                on: .main,
                in: .common
            ).autoconnect()
        ) { date in
            refresh(date)
        }
        .sheet(isPresented: $saved) {
            savedContent
        }
    }

    private var feedContent: some View {
        ScrollView(.vertical) {
            LazyVStack(spacing: 0) {
                ForEach(0..<10, id: \.self) { index in
                    versePage(index)
                        .containerRelativeFrame(.vertical)
                        .id(index)
                }
            }
            .scrollTargetLayout()
        }
        .scrollIndicators(.hidden)
        .scrollTargetBehavior(.paging)
        .scrollPosition(id: $position)
    }

    private func versePage(_ index: Int) -> some View {
        let verse = verses[day * 10 + index]
        let hex = colors[index]

        let background = Color(
            red: Double((hex >> 16) & 255) / 255,
            green: Double((hex >> 8) & 255) / 255,
            blue: Double(hex & 255) / 255
        )

        return VersePage(
            verse: verse,
            background: background,
            isLiked: liked.contains(verse.id),
            footer: footerText(index),
            onLike: {
                toggle(verse.id)
            }
        )
    }

    private func footerText(_ index: Int) -> String {
        if index != 9 {
            return "⌃  위로 밀어 다음 말씀"
        }

        if day == 9 {
            return "100개의 말씀을 모두 만났어요"
        }

        return "오늘의 말씀 완료 · 내일 다시 만나요"
    }

    private var header: some View {
        HStack {
            Text("MIND")
                .font(.system(size: 23, weight: .bold))
                .tracking(5)

            Spacer()

            Text("DAY \(day + 1) · \((position ?? 0) + 1)/10")
                .font(.caption.monospaced())

            Button {
                saved = true
            } label: {
                Image(systemName: "bookmark")
                    .font(.title2)
            }
            .accessibilityLabel("저장한 말씀")
        }
        .padding(20)
    }

    private var savedContent: some View {
        NavigationStack {
            List(verses.filter { liked.contains($0.id) }) { verse in
                VStack(alignment: .leading, spacing: 8) {
                    Text(verse.text)

                    Text(verse.ref)
                        .font(.caption)
                }
                .swipeActions {
                    Button(role: .destructive) {
                        toggle(verse.id)
                    } label: {
                        Label("삭제", systemImage: "trash")
                    }
                }
            }
            .navigationTitle("저장한 말씀")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("닫기") {
                        saved = false
                    }
                }
            }
        }
    }
}

struct VersePage: View {
    let verse: Verse
    let background: Color
    let isLiked: Bool
    let footer: String
    let onLike: () -> Void

    var body: some View {
        ZStack {
            background

            RadialGradient(
                colors: [
                    Color.white.opacity(0.08),
                    Color.clear
                ],
                center: .top,
                startRadius: 0,
                endRadius: 350
            )

            VStack(spacing: 24) {
                Spacer(minLength: 65)

                Image(systemName: "cross")
                    .font(.system(size: 28, weight: .light))
                    .foregroundStyle(Color.white.opacity(0.65))

                Text(verse.text)
                    .font(.system(
                        size: 29,
                        weight: .medium,
                        design: .serif
                    ))
                    .multilineTextAlignment(.center)
                    .lineSpacing(10)
                    .minimumScaleFactor(0.55)

                Text(verse.ref)
                    .font(.headline)
                    .foregroundStyle(Color.white.opacity(0.75))

                Text("말씀의 뜻을 풀어 쓴 묵상문")
                    .font(.caption)
                    .foregroundStyle(Color.white.opacity(0.55))

                Spacer(minLength: 12)

                actionButtons

                Text(footer)
                    .font(.caption)
                    .foregroundStyle(Color.white.opacity(0.65))
                    .padding(.bottom, 22)
            }
            .padding(.horizontal, 32)
        }
    }

    private var actionButtons: some View {
        HStack(spacing: 32) {
            Button(action: onLike) {
                Image(systemName: isLiked ? "heart.fill" : "heart")
                    .font(.title)
                    .foregroundStyle(isLiked ? Color.pink : Color.white)
            }
            .accessibilityLabel("말씀 저장")

            ShareLink(
                item: "\(verse.text) — \(verse.ref) (묵상문)"
            ) {
                Image(systemName: "square.and.arrow.up")
                    .font(.title2)
            }
        }
    }
}
