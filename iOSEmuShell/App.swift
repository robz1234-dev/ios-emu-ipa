import SwiftUI

@main
struct iOSEmuShellApp: App {
    var body: some Scene {
        WindowGroup { HomeView().preferredColorScheme(.light) }
    }
}

enum DemoApp: String, CaseIterable, Identifiable {
    case settings = "Réglages", notes = "Notes", files = "Fichiers", browser = "Navigateur", about = "À propos"
    var id: String { rawValue }
    var symbol: String {
        switch self {
        case .settings: "gear"
        case .notes: "note.text"
        case .files: "folder.fill"
        case .browser: "safari.fill"
        case .about: "info.circle.fill"
        }
    }
    var tint: Color {
        switch self {
        case .settings: .gray
        case .notes: .yellow
        case .files: .blue
        case .browser: .cyan
        case .about: .indigo
        }
    }
}

struct HomeView: View {
    @State private var selectedApp: DemoApp?
    private let columns = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 0.35, green: 0.68, blue: 0.96), Color(red: 0.66, green: 0.78, blue: 0.98), Color(red: 0.92, green: 0.72, blue: 0.85)], startPoint: .topLeading, endPoint: .bottomTrailing).ignoresSafeArea()
            VStack(spacing: 24) {
                HStack {
                    Text(Date.now, format: .dateTime.weekday(.wide).day().month(.wide))
                    Spacer()
                    Image(systemName: "wifi")
                    Image(systemName: "battery.100")
                }.font(.caption.weight(.semibold)).foregroundStyle(.white).padding(.horizontal)
                Spacer()
                LazyVGrid(columns: columns, spacing: 26) {
                    ForEach(DemoApp.allCases) { app in
                        Button { selectedApp = app } label: {
                            VStack(spacing: 7) {
                                Image(systemName: app.symbol).font(.system(size: 27, weight: .medium)).foregroundStyle(.white)
                                    .frame(width: 58, height: 58).background(app.tint.gradient, in: RoundedRectangle(cornerRadius: 15))
                                Text(app.rawValue).font(.system(size: 10, weight: .medium)).foregroundStyle(.white).lineLimit(1)
                            }
                        }.buttonStyle(.plain)
                    }
                }.padding(.horizontal, 12)
                Spacer()
                HStack(spacing: 18) {
                    dockButton("phone.fill", color: .green) { selectedApp = .about }
                    dockButton("message.fill", color: .green) { selectedApp = .notes }
                    dockButton("safari.fill", color: .blue) { selectedApp = .browser }
                    dockButton("music.note", color: .pink) { selectedApp = .about }
                }.padding(12).background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 25)).padding(.horizontal, 28).padding(.bottom, 8)
            }.padding(.top, 8)
        }
        .sheet(item: $selectedApp) { app in
            DemoAppView(app: app).presentationDetents([.large]).presentationDragIndicator(.visible)
        }
    }
    private func dockButton(_ symbol: String, color: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: symbol).font(.system(size: 25)).foregroundStyle(.white)
                .frame(maxWidth: .infinity).frame(height: 52).background(color.gradient, in: RoundedRectangle(cornerRadius: 14))
        }.buttonStyle(.plain)
    }
}

struct DemoAppView: View {
    let app: DemoApp
    @Environment(\.dismiss) private var dismiss
    @State private var note = ""
    @State private var airplaneMode = false
    @State private var wifiEnabled = true
    var body: some View {
        NavigationStack {
            Group {
                switch app {
                case .settings:
                    Form {
                        Section("Connectivité (simulation)") {
                            Toggle("Mode avion", isOn: $airplaneMode)
                            Toggle("Wi-Fi", isOn: $wifiEnabled)
                            Label("Bluetooth", systemImage: "bluetooth")
                            Label("Notifications", systemImage: "bell.badge")
                        }
                        Section("Système") {
                            Label("Général", systemImage: "gear")
                            Label("Affichage", systemImage: "sun.max")
                            Label("Confidentialité", systemImage: "hand.raised")
                        }
                        Section { Text("Ces réglages sont uniquement visuels et ne modifient pas iOS.").font(.footnote).foregroundStyle(.secondary) }
                    }
                case .notes:
                    VStack {
                        TextEditor(text: $note).padding(8)
                        Text("Note temporaire — non sauvegardée après fermeture.").font(.caption).foregroundStyle(.secondary)
                    }
                case .files:
                    List {
                        Label("Sur mon iPhone (démo)", systemImage: "iphone")
                        Label("Téléchargements", systemImage: "arrow.down.circle")
                        Label("Documents", systemImage: "doc.text")
                        Label("Images de démonstration", systemImage: "photo")
                    }
                case .browser:
                    VStack(spacing: 18) {
                        Image(systemName: "safari.fill").font(.system(size: 54)).foregroundStyle(.blue)
                        Text("Navigateur de démonstration").font(.title2.bold())
                        Text("Cette version ne charge pas encore de sites web.").foregroundStyle(.secondary)
                    }.frame(maxWidth: .infinity, maxHeight: .infinity)
                case .about:
                    VStack(spacing: 12) {
                        Image(systemName: "iphone.gen3").font(.system(size: 56)).foregroundStyle(.blue)
                        Text("iOS Emulator Shell").font(.title.bold())
                        Text("Une interface iOS simulée, pas un émulateur du système iOS.").multilineTextAlignment(.center).foregroundStyle(.secondary)
                    }.padding().frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
            .navigationTitle(app.rawValue).navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .topBarTrailing) { Button("Terminé") { dismiss() } } }
        }
    }
}
