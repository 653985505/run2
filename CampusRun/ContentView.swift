import SwiftUI

struct ContentView: View {
    // 0 是第二张“跑步详情”，1 是第一张“运动首页”。
    // 页面顺序保证在详情页左滑即可进入首页。
    @State private var selectedPage = 0

    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $selectedPage) {
                RunningDetailView(openHome: { selectedPage = 1 })
                    .tag(0)

                ExerciseHomeView(openDetail: { selectedPage = 0 })
                    .tag(1)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))

            HStack(spacing: 7) {
                pageButton(page: 0, label: "跑步详情")
                pageButton(page: 1, label: "运动首页")
            }
            .padding(.bottom, 3)
        }
        .background(Color.white)
        .preferredColorScheme(.light)
    }

    private func pageButton(page: Int, label: String) -> some View {
        Button {
            withAnimation(.easeInOut(duration: 0.25)) {
                selectedPage = page
            }
        } label: {
            Capsule()
                .fill(selectedPage == page ? Color.campusBlue : Color.gray.opacity(0.28))
                .frame(width: selectedPage == page ? 20 : 6, height: 6)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("切换到\(label)")
        .accessibilityAddTraits(selectedPage == page ? .isSelected : [])
    }
}

#Preview {
    ContentView()
}
