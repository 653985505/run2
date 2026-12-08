import SwiftUI

struct RunningDetailView: View {
    let openHome: () -> Void
    @State private var records = RunRecord.samples
    @State private var checkedIn = false

    private var summary: RunSummary {
        RunSummary(records: records)
    }

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                detailHeader
                    .padding(.bottom, 2)

                HStack {
                    CampusAvatar()
                    Text("王一安")
                        .font(.system(size: 26, weight: .regular))
                    Spacer()
                    Label("跑步计划", systemImage: "chevron.right")
                        .font(.system(size: 17))
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal, 24)
                .padding(.top, 4)

                HStack {
                    Text("2025级")
                        .font(.system(size: 22))
                    Spacer()
                    TodayBadge(checkedIn: checkedIn)
                }
                .padding(.horizontal, 24)
                .padding(.top, 20)

                HStack(alignment: .firstTextBaseline, spacing: 14) {
                    Text("51次")
                        .font(.system(size: 42, weight: .regular))
                    Text("单次不少于2公里")
                        .font(.system(size: 17))
                        .foregroundStyle(.secondary)
                    Spacer()
                    Label("计划详情", systemImage: "chevron.right")
                        .font(.system(size: 17))
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal, 24)
                .padding(.top, 20)

                Text("2026~2027第一学期大二大三")
                    .font(.system(size: 19))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 24)
                    .padding(.top, 5)

                Text("跑步统计")
                    .font(.system(size: 23, weight: .semibold))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 24)
                    .padding(.top, 30)

                HStack(spacing: 8) {
                    StatView(title: "打卡总次数", value: "\(summary.count)", unit: "次")
                    StatView(title: "已跑总公里数", value: summary.distance, unit: "km")
                    StatView(title: "已跑总时长", value: summary.duration, unit: "")
                }
                .padding(.horizontal, 18)
                .padding(.top, 16)
                .padding(.bottom, 18)

                ForEach(records) { record in
                    RunRecordCard(record: record)
                        .padding(.horizontal, 18)
                        .padding(.bottom, 14)
                }
            }
            .padding(.bottom, 12)
        }
        .scrollIndicators(.hidden)
        .background(.white)
        .safeAreaInset(edge: .bottom) {
            Button(action: checkIn) {
                Text(checkedIn ? "已打卡" : "打卡")
                    .font(.system(size: 23, weight: .medium))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 58)
                    .background(
                        LinearGradient(
                            colors: checkedIn ? [.green] : [.campusBlue, .campusDarkBlue],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .clipShape(Capsule())
                    .padding(.horizontal, 18)
            }
            .disabled(checkedIn)
            .padding(.top, 10)
            .padding(.bottom, 13)
            .background(.white.opacity(0.97))
            .accessibilityIdentifier("checkInButton")
        }
    }

    private var detailHeader: some View {
        ZStack(alignment: .topLeading) {
            LinearGradient(
                colors: [.campusSky, .white],
                startPoint: .top,
                endPoint: .bottom
            )

            Image("runner")
                .resizable()
                .scaledToFit()
                .frame(width: 225, height: 185)
                .offset(x: 128, y: -3)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 4) {
                CampusNavigationBar(title: "跑步详情", showsStar: false, onBack: openHome)
                Label("运动打卡", systemImage: "figure.run")
                    .font(.system(size: 19, weight: .medium))
                    .foregroundStyle(Color.campusBlue)
                    .padding(.leading, 24)
            }
        }
        .frame(height: 180)
        .clipped()
    }

    private func checkIn() {
        guard !checkedIn else { return }
        withAnimation(.easeInOut(duration: 0.25)) {
            checkedIn = true
            records.insert(.checkIn, at: 0)
        }
    }
}

private struct StatView: View {
    let title: String
    let value: String
    let unit: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.system(size: 14))
                .foregroundStyle(.secondary)
            HStack(alignment: .firstTextBaseline, spacing: 3) {
                Text(value)
                    .font(.system(size: unit.isEmpty ? 23 : 28, weight: .medium))
                if !unit.isEmpty {
                    Text(unit)
                        .font(.system(size: 15))
                }
            }
            .foregroundStyle(.black)
            .lineLimit(1)
            .minimumScaleFactor(0.72)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 10)
        .padding(.vertical, 14)
        .background(Color.campusCard.opacity(0.7))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

private struct RunRecordCard: View {
    let record: RunRecord

    var body: some View {
        VStack(alignment: .leading, spacing: 9) {
            HStack {
                Label(record.distance, systemImage: "chevron.right")
                    .font(.system(size: 21))
                    .foregroundStyle(.black)
                Spacer()
                Text("打卡成功")
                    .font(.system(size: 15))
                    .foregroundStyle(Color.campusBlue)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 7)
                    .background(Color.campusSky)
                    .clipShape(Capsule())
            }

            Text("\(record.duration) | \(record.pace) | \(record.cadence)")
                .font(.system(size: 13))
                .foregroundStyle(Color.campusSecondaryText)

            Text(record.date)
                .font(.system(size: 14))
                .foregroundStyle(Color.campusSecondaryText)
        }
        .padding(17)
        .background(
            LinearGradient(
                colors: [.campusCard, .white],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(record.date)，\(record.distance)，\(record.duration)，打卡成功")
    }
}

#Preview {
    RunningDetailView(openHome: {})
}
