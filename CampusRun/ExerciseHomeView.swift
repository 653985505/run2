import SwiftUI

struct ExerciseHomeView: View {
    let openDetail: () -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                homeHeader

                HStack(spacing: 18) {
                    CampusAvatar()
                    Label("王**", systemImage: "chevron.right")
                        .font(.system(size: 27))
                        .foregroundStyle(.black)
                    Spacer()
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
                .background(.white)

                exerciseCard
                    .padding(.horizontal, 20)
                    .padding(.top, 4)

                Image("home-ad")
                    .resizable()
                    .scaledToFit()
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .accessibilityLabel("应用推荐")

                HStack(spacing: 14) {
                    Rectangle().fill(.gray.opacity(0.35)).frame(width: 22, height: 1)
                    Text("使用小贴士")
                        .font(.system(size: 23, weight: .medium))
                    Rectangle().fill(.gray.opacity(0.35)).frame(width: 22, height: 1)
                }
                .padding(.vertical, 22)

                tipsCard
                    .padding(.horizontal, 20)
                    .padding(.bottom, 48)
            }
        }
        .scrollIndicators(.hidden)
        .background(.white)
    }

    private var homeHeader: some View {
        ZStack(alignment: .topLeading) {
            LinearGradient(
                colors: [.campusSky, .white],
                startPoint: .top,
                endPoint: .bottom
            )

            VStack(alignment: .leading, spacing: 2) {
                CampusNavigationBar(title: "运动首页", onBack: openDetail)
                Text("山东财经大学")
                    .font(.system(size: 34, weight: .heavy))
                    .italic()
                    .foregroundStyle(Color.campusDarkBlue)
                    .padding(.leading, 24)
            }

            HStack {
                Spacer()
                Image("graduation")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 255)
                    .padding(.top, 61)
                    .accessibilityLabel("学士帽与毕业证书")
            }
        }
        .frame(height: 196)
        .clipped()
    }

    private var exerciseCard: some View {
        ZStack(alignment: .topTrailing) {
            VStack(alignment: .leading, spacing: 14) {
                Text("运动打卡")
                    .font(.system(size: 28, weight: .medium))
                    .padding(.top, 6)
                Text("本月总计完成 5 次")
                    .font(.system(size: 17))
                    .foregroundStyle(.secondary)

                HStack(spacing: 6) {
                    Button("去运动", action: openDetail)
                        .font(.system(size: 17, weight: .medium))
                        .foregroundStyle(.white)
                        .frame(width: 80, height: 39)
                        .background(Color.campusBlue)
                        .clipShape(Capsule())
                        .accessibilityIdentifier("goExerciseButton")

                    ForEach(1...7, id: \.self) { day in
                        Text("+")
                            .font(.system(size: 24, weight: .light))
                            .foregroundStyle(.white.opacity(0.9))
                            .frame(maxWidth: .infinity)
                            .aspectRatio(1, contentMode: .fit)
                            .background(Circle().fill(Color(red: 0.72, green: 0.81, blue: 0.95)))
                            .accessibilityLabel("第 \(day) 次打卡")
                    }
                }
                .frame(height: 39)
            }
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                LinearGradient(
                    colors: [.campusCard, .campusSky],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: 18))

            Text("未打卡")
                .font(.system(size: 17, weight: .medium))
                .foregroundStyle(.white)
                .padding(.horizontal, 22)
                .padding(.vertical, 10)
                .background(Color.campusBlue)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .padding(.top, 4)
        }
    }

    private var tipsCard: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack(alignment: .top, spacing: 13) {
                Circle()
                    .fill(Color.campusBlue)
                    .frame(width: 26, height: 26)
                    .overlay(Text("?").foregroundStyle(.white).font(.system(size: 18, weight: .bold)))
                Text("使用运动打卡工具时，需要注意的事项有哪些？")
                    .font(.system(size: 19, weight: .medium))
                    .lineSpacing(4)
            }

            HStack(alignment: .top, spacing: 13) {
                Circle()
                    .fill(.yellow)
                    .frame(width: 26, height: 26)
                    .overlay(Text("•••").foregroundStyle(.white).font(.system(size: 12)))

                VStack(alignment: .leading, spacing: 8) {
                    Text("1. 保持运动工具的页面在前台运行。")
                    Text("2. 尽量不要切换到其它应用。如果一定要切换，则可在使用其他应用后尽快切回到运动打卡页面。")
                    Text("3. 尽量不锁屏。如要锁屏，建议使用运动工具页面左下角的锁屏功能，不要用手机自带的锁屏工具。")
                }
                .font(.system(size: 17))
                .foregroundStyle(Color.campusSecondaryText)
                .lineSpacing(6)
            }
        }
        .padding(20)
        .background(Color.campusCard.opacity(0.75))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    ExerciseHomeView(openDetail: {})
}
