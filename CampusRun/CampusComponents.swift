import SwiftUI

extension Color {
    static let campusBlue = Color(red: 0.015, green: 0.46, blue: 0.94)
    static let campusDarkBlue = Color(red: 0.015, green: 0.32, blue: 0.78)
    static let campusSky = Color(red: 0.87, green: 0.95, blue: 1.0)
    static let campusCard = Color(red: 0.955, green: 0.975, blue: 1.0)
    static let campusSecondaryText = Color(red: 0.53, green: 0.59, blue: 0.66)
}

struct CampusNavigationBar: View {
    let title: String
    var showsStar = true
    let onBack: () -> Void

    var body: some View {
        HStack(spacing: 18) {
            Button(action: onBack) {
                HStack(spacing: 9) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 27, weight: .regular))
                    Text(title)
                        .font(.system(size: 27, weight: .medium))
                }
                .foregroundStyle(.black)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("返回")

            Spacer()

            if showsStar {
                Image(systemName: "star")
                    .font(.system(size: 26, weight: .light))
            }
            Image(systemName: "paperplane")
                .font(.system(size: 25, weight: .regular))
                .rotationEffect(.degrees(32))
            Rectangle()
                .fill(.black.opacity(0.22))
                .frame(width: 1, height: 28)
            Image(systemName: "circle")
                .font(.system(size: 29, weight: .bold))
        }
        .foregroundStyle(.black)
        .padding(.horizontal, 22)
        .frame(height: 56)
    }
}

struct CampusAvatar: View {
    var size: CGFloat = 76

    var body: some View {
        Image("avatar")
            .resizable()
            .scaledToFit()
            .frame(width: size, height: size)
            .clipShape(Circle())
            .shadow(color: .campusSky.opacity(0.8), radius: 10, y: 4)
            .accessibilityLabel("学生头像")
    }
}

struct TodayBadge: View {
    let checkedIn: Bool

    var body: some View {
        Text(checkedIn ? "今日已打卡" : "今日未打卡")
            .font(.system(size: 15))
            .foregroundStyle(checkedIn ? Color.campusBlue : .secondary)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(checkedIn ? Color.campusSky : Color.gray.opacity(0.08))
            .clipShape(Capsule())
    }
}
