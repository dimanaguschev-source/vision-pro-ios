import SwiftUI

struct ContentView: View {
    @State private var selectedTab: AppTab = .cameras
    @State private var showingAddCamera = false

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.045, blue: 0.065).ignoresSafeArea()

            VStack(spacing: 0) {
                header

                Group {
                    switch selectedTab {
                    case .cameras:
                        camerasScreen
                    case .events:
                        EventsScreen()
                    case .settings:
                        SettingsScreen()
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                bottomBar
            }
        }
        .sheet(isPresented: $showingAddCamera) {
            AddCameraSheet()
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("VISION PRO")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .tracking(2.4)
                    .foregroundStyle(.cyan)
                Text(selectedTab.title)
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
            }
            Spacer()
            Button {
                showingAddCamera = true
            } label: {
                Image(systemName: "plus")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .background(Color.white.opacity(0.09), in: Circle())
                    .overlay(Circle().stroke(Color.white.opacity(0.10), lineWidth: 1))
            }
            .accessibilityLabel("Добавить камеру")
        }
        .padding(.horizontal, 20)
        .padding(.top, 18)
        .padding(.bottom, 20)
    }

    private var camerasScreen: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                HStack(spacing: 10) {
                    Image(systemName: "shield.lefthalf.filled")
                        .foregroundStyle(.cyan)
                    Text("СИСТЕМА МОНИТОРИНГА")
                        .font(.system(size: 11, weight: .bold))
                        .tracking(1.3)
                        .foregroundStyle(.white.opacity(0.65))
                    Spacer()
                    Text("ДЕМО")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundStyle(.orange)
                        .padding(.horizontal, 9)
                        .padding(.vertical, 5)
                        .background(.orange.opacity(0.13), in: Capsule())
                }
                .padding(.horizontal, 2)

                CameraCard(
                    name: "Дом",
                    detail: "4G • HsXMQQFD",
                    status: "Не подключена",
                    isOnline: false
                )

                Button {
                    showingAddCamera = true
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 22))
                        VStack(alignment: .leading, spacing: 3) {
                            Text("Добавить камеру")
                                .font(.system(size: 15, weight: .semibold))
                            Text("Подключить новую камеру")
                                .font(.system(size: 12))
                                .foregroundStyle(.white.opacity(0.55))
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundStyle(.white.opacity(0.4))
                    }
                    .foregroundStyle(.cyan)
                    .padding(16)
                    .background(Color.white.opacity(0.045), in: RoundedRectangle(cornerRadius: 18))
                    .overlay(RoundedRectangle(cornerRadius: 18).stroke(Color.white.opacity(0.08), lineWidth: 1))
                }
                .buttonStyle(.plain)

                Text("Подключение камеры HsXMQQFD пока находится на этапе проверки совместимости. Этот экран — интерфейсный прототип.")
                    .font(.system(size: 12))
                    .foregroundStyle(.white.opacity(0.48))
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.top, 2)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 24)
        }
    }

    private var bottomBar: some View {
        HStack(spacing: 0) {
            ForEach(AppTab.allCases) { tab in
                Button {
                    selectedTab = tab
                } label: {
                    VStack(spacing: 6) {
                        Image(systemName: tab.icon)
                            .font(.system(size: 18, weight: .semibold))
                        Text(tab.label)
                            .font(.system(size: 10, weight: .medium))
                    }
                    .foregroundStyle(selectedTab == tab ? .cyan : .white.opacity(0.42))
                    .frame(maxWidth: .infinity)
                    .padding(.top, 13)
                    .padding(.bottom, 9)
                }
                .buttonStyle(.plain)
            }
        }
        .background(Color(red: 0.055, green: 0.065, blue: 0.085))
        .overlay(alignment: .top) {
            Rectangle().fill(Color.white.opacity(0.08)).frame(height: 1)
        }
    }
}

private enum AppTab: String, CaseIterable, Identifiable {
    case cameras, events, settings
    var id: String { rawValue }
    var title: String {
        switch self {
        case .cameras: "Камеры"
        case .events: "События"
        case .settings: "Настройки"
        }
    }
    var label: String {
        switch self {
        case .cameras: "Камеры"
        case .events: "События"
        case .settings: "Настройки"
        }
    }
    var icon: String {
        switch self {
        case .cameras: " видеокамера"
        case .events: "bell"
        case .settings: "gearshape"
        }
    }
}

private struct CameraCard: View {
    let name: String
    let detail: String
    let status: String
    let isOnline: Bool

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                LinearGradient(
                    colors: [Color(red: 0.10, green: 0.19, blue: 0.25), Color(red: 0.055, green: 0.075, blue: 0.10)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                Image(systemName: "video.slash")
                    .font(.system(size: 38, weight: .light))
                    .foregroundStyle(.white.opacity(0.28))
                VStack {
                    HStack {
                        Label(status, systemImage: "circle.fill")
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundStyle(isOnline ? .green : .orange)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 7)
                            .background(.black.opacity(0.35), in: Capsule())
                        Spacer()
                        Text("LIVE")
                            .font(.system(size: 10, weight: .bold))
                            .tracking(1)
                            .foregroundStyle(.white.opacity(0.4))
                    }
                    Spacer()
                    HStack {
                        Text("Видеопоток недоступен")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(.white.opacity(0.55))
                        Spacer()
                    }
                }
                .padding(14)
            }
            .frame(height: 185)
            .clipShape(RoundedRectangle(cornerRadius: 16))

            HStack(spacing: 12) {
                Image(systemName: "camera.fill")
                    .font(.system(size: 17))
                    .foregroundStyle(.cyan)
                    .frame(width: 40, height: 40)
                    .background(.cyan.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
                VStack(alignment: .leading, spacing: 4) {
                    Text(name)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(.white)
                    Text(detail)
                        .font(.system(size: 11))
                        .foregroundStyle(.white.opacity(0.48))
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(.white.opacity(0.35))
            }
            .padding(.horizontal, 4)
            .padding(.top, 13)
            .padding(.bottom, 5)
        }
        .padding(12)
        .background(Color(red: 0.075, green: 0.09, blue: 0.115), in: RoundedRectangle(cornerRadius: 20))
        .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.white.opacity(0.07), lineWidth: 1))
    }
}

private struct EventsScreen: View {
    var body: some View {
        ContentPlaceholder(
            icon: "bell.badge",
            title: "Пока нет событий",
            subtitle: "Здесь появятся уведомления о движении и другие события камеры после подключения."
        )
    }
}

private struct SettingsScreen: View {
    var body: some View {
        ContentPlaceholder(
            icon: "slider.horizontal.3",
            title: "Настройки Vision Pro",
            subtitle: "Качество видео, уведомления, звук и параметры подключения появятся на следующих этапах."
        )
    }
}

private struct ContentPlaceholder: View {
    let icon: String
    let title: String
    let subtitle: String

    var body: some View {
        VStack(spacing: 14) {
            Spacer()
            Image(systemName: icon)
                .font(.system(size: 36, weight: .light))
                .foregroundStyle(.cyan)
                .frame(width: 76, height: 76)
                .background(.cyan.opacity(0.10), in: RoundedRectangle(cornerRadius: 24))
            Text(title)
                .font(.system(size: 19, weight: .bold))
                .foregroundStyle(.white)
            Text(subtitle)
                .font(.system(size: 13))
                .foregroundStyle(.white.opacity(0.52))
                .multilineTextAlignment(.center)
                .frame(maxWidth: 280)
            Spacer()
        }
        .padding(24)
    }
}

private struct AddCameraSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var cameraName = "Дом"
    @State private var cameraModel = "HsXMQQFD"

    var body: some View {
        NavigationStack {
            Form {
                Section("Данные камеры") {
                    TextField("Название", text: $cameraName)
                    TextField("Модель", text: $cameraModel)
                        .disabled(true)
                }
                Section {
                    Label("Автоматическое подключение пока не реализовано.", systemImage: "info.circle")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                    Text("На следующем этапе добавим безопасный способ подключения после проверки протокола камеры.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Добавить камеру")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Готово") { dismiss() }
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
