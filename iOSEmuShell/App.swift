import SwiftUI

@main
struct iOSEmuShellApp: App {
    var body: some Scene {
        WindowGroup { HomeView() }
    }
}

enum DemoApp: String, CaseIterable, Identifiable {
    case phone = "Téléphone", messages = "Messages", photos = "Photos", camera = "Appareil photo"
    case safari = "Safari", music = "Musique", weather = "Météo", calendar = "Calendrier"
    case clock = "Horloge", calculator = "Calculatrice", settings = "Réglages", notes = "Notes"
    case files = "Fichiers", appStore = "App Store", cydia = "Cydia", sileo = "Sileo", about = "À propos"
    case mail = "Mail", maps = "Plans", contacts = "Contacts", reminders = "Rappels"
    case podcasts = "Podcasts", tv = "TV", shortcuts = "Raccourcis", wallet = "Cartes"

    var id: String { rawValue }
    var symbol: String {
        switch self {
        case .phone: "phone.fill"
        case .messages: "message.fill"
        case .photos: "photo.on.rectangle"
        case .camera: "camera.fill"
        case .safari: "safari.fill"
        case .music: "music.note"
        case .weather: "cloud.sun.fill"
        case .calendar: "calendar"
        case .clock: "clock.fill"
        case .calculator: "calculator.fill"
        case .settings: "gear"
        case .notes: "note.text"
        case .files: "folder.fill"
        case .appStore: "appstore.fill"
        case .cydia: "shippingbox.fill"
        case .sileo: "shippingbox"
        case .about: "iphone.gen3"
        case .mail: "envelope.fill"
        case .maps: "map.fill"
        case .contacts: "person.crop.circle.fill"
        case .reminders: "checklist"
        case .podcasts: "mic.fill"
        case .tv: "tv.fill"
        case .shortcuts: "command"
        case .wallet: "wallet.pass.fill"
        }
    }
    var tint: Color {
        switch self {
        case .phone, .messages: .green
        case .photos: .purple
        case .camera: .gray
        case .safari: .blue
        case .music: .pink
        case .weather: .cyan
        case .calendar: .red
        case .clock, .calculator: .orange
        case .settings: .gray
        case .notes: .yellow
        case .files: .blue
        case .appStore: .indigo
        case .cydia: .blue
        case .sileo: .purple
        case .about: .teal
        case .mail: .blue
        case .maps: .green
        case .contacts: .gray
        case .reminders: .orange
        case .podcasts: .purple
        case .tv: .black
        case .shortcuts: .blue
        case .wallet: .black
        }
    }
}

struct HomeView: View {
    @State private var selectedApp: DemoApp?
    @State private var showControlCenter = false
    @State private var darkMode = false
    @AppStorage("simulatedIOSVersion") private var iosVersion = 18
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 15), count: 4)

    var body: some View {
        ZStack {
            LinearGradient(
                colors: iosVersion <= 13
                    ? [Color(red: 0.12, green: 0.22, blue: 0.42), Color(red: 0.25, green: 0.42, blue: 0.68)]
                    : iosVersion <= 15
                    ? [Color(red: 0.08, green: 0.30, blue: 0.50), Color(red: 0.34, green: 0.58, blue: 0.76)]
                    : iosVersion >= 26
                    ? [Color(red: 0.30, green: 0.22, blue: 0.52), Color(red: 0.22, green: 0.55, blue: 0.68), Color(red: 0.75, green: 0.45, blue: 0.64)]
                    : [Color(red: 0.12, green: 0.28, blue: 0.53), Color(red: 0.32, green: 0.48, blue: 0.72), Color(red: 0.76, green: 0.52, blue: 0.64)],
                startPoint: .topLeading, endPoint: .bottomTrailing
            ).ignoresSafeArea()
            VStack(spacing: 0) {
                HStack {
                    Text(Date.now, format: .dateTime.weekday(.wide).day().month(.wide))
                    Spacer()
                    Menu {
                        Picker("Version iOS", selection: $iosVersion) {
                            ForEach(12...27, id: \.self) { version in
                                Text("iOS \(version)").tag(version)
                            }
                        }
                    } label: {
                        Text("iOS \(iosVersion)").font(.caption2.bold()).padding(.horizontal, 8).padding(.vertical, 5).background(.ultraThinMaterial, in: Capsule())
                    }
                    Image(systemName: "wifi")
                    Image(systemName: "cellularbars")
                    Image(systemName: "battery.100")
                }
                .font(.caption.weight(.semibold)).foregroundStyle(.white)
                .padding(.horizontal, 22).padding(.top, 8)

                Spacer(minLength: 25)
                LazyVGrid(columns: columns, spacing: 23) {
                    ForEach(DemoApp.allCases) { app in
                        Button {
                            withAnimation(.spring(response: 0.32, dampingFraction: 0.82)) { selectedApp = app }
                        } label: {
                            VStack(spacing: 6) {
                                Image(systemName: app.symbol)
                                    .font(.system(size: 26, weight: .medium))
                                    .foregroundStyle(.white)
                                    .frame(width: 58, height: 58)
                                    .background(LinearGradient(colors: [app.tint.opacity(0.9), app.tint], startPoint: .topLeading, endPoint: .bottomTrailing), in: RoundedRectangle(cornerRadius: 16))
                                    .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white.opacity(0.18), lineWidth: 1))
                                    .shadow(color: .black.opacity(0.18), radius: 5, y: 3)
                                Text(app.rawValue).font(.system(size: 9, weight: .medium)).foregroundStyle(.white).lineLimit(1)
                            }
                        }.buttonStyle(.plain)
                    }
                }.padding(.horizontal, 13)
                Spacer(minLength: 24)
                HStack(spacing: 17) {
                    dockIcon(.phone)
                    dockIcon(.messages)
                    dockIcon(.safari)
                    dockIcon(.music)
                }
                .padding(12)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 27))
                .overlay(RoundedRectangle(cornerRadius: 27).stroke(.white.opacity(0.2), lineWidth: 1))
                .padding(.horizontal, 25).padding(.bottom, 12)
            }
        }
        .preferredColorScheme(darkMode ? .dark : .light)
        .sheet(item: $selectedApp) { app in
            DemoAppView(app: app)
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        }
    }

    private func dockIcon(_ app: DemoApp) -> some View {
        Button { selectedApp = app } label: {
            Image(systemName: app.symbol).font(.system(size: 25, weight: .medium)).foregroundStyle(.white)
                .frame(maxWidth: .infinity).frame(height: 52)
                .background(app.tint.gradient, in: RoundedRectangle(cornerRadius: 15))
        }.buttonStyle(.plain)
    }
}


struct DemoPackage: Identifiable {
    let id: String
    let name: String
    let category: String
    let summary: String
    let version: String
    let symbol: String
    let tint: Color

    static let samples: [DemoPackage] = [
        .init(id: "winterboard-demo", name: "WinterBoard", category: "Thèmes", summary: "Aperçu de thèmes et personnalisation visuelle.", version: "1.0", symbol: "paintbrush.pointed.fill", tint: .purple),
        .init(id: "filza-demo", name: "Gestionnaire de fichiers", category: "Utilitaires", summary: "Interface fictive de navigation dans des fichiers.", version: "1.2", symbol: "folder.fill", tint: .blue),
        .init(id: "icleaner-demo", name: "Nettoyage", category: "Utilitaires", summary: "Exemple d’écran de maintenance sans accès système.", version: "2.0", symbol: "sparkles", tint: .cyan),
        .init(id: "classic-dock-demo", name: "Classic Dock", category: "Personnalisation", summary: "Modifie l’apparence du dock dans la simulation.", version: "1.1", symbol: "rectangle.bottomthird.inset.filled", tint: .orange),
        .init(id: "icon-shapes-demo", name: "Icon Shapes", category: "Thèmes", summary: "Prévisualisation de formes d’icônes.", version: "1.0", symbol: "square.grid.2x2.fill", tint: .pink),
        .init(id: "control-center-demo", name: "Control Center Plus", category: "Extensions", summary: "Ajoute des commandes fictives au centre de contrôle.", version: "1.3", symbol: "switch.2", tint: .green)
    ]
}
\nstruct DemoAppView: View {
    let app: DemoApp
    @Environment(\.dismiss) private var dismiss
    @AppStorage("demoNote") private var note = ""
    @State private var airplaneMode = false
    @State private var wifiEnabled = true
    @State private var bluetoothEnabled = true
    @State private var jailbreakEnabled = true
    @State private var searchText = ""
    @State private var calculatorDisplay = "0"
    @State private var messageText = ""
    @AppStorage("simulatedIOSVersion") private var iosVersion = 18
    @AppStorage("demoReminders") private var reminderStorage = ""
    @State private var reminderText = ""
    @State private var contactSearch = ""
    @State private var mailSubject = ""
    @State private var mailBody = ""
    @State private var showDemoAlert = false
    @State private var packageQuery = ""
    @State private var newPackageSource = ""
    @AppStorage("demoInstalledPackageIDs") private var installedPackageIDs = ""
    @AppStorage("demoPackageSources") private var packageSources = "Dépôt principal (démo)\\nThèmes (démo)\\nUtilitaires (démo)"

    var body: some View {
        NavigationStack {
            Group {
                switch app {
                case .settings: settingsPage
                case .notes:
                    TextEditor(text: $note).padding(10).overlay(alignment: .topLeading) {
                        if note.isEmpty { Text("Écrire une note…").foregroundStyle(.secondary).padding(.horizontal, 15).padding(.top, 18).allowsHitTesting(false) }
                    }
                case .files: filesPage
                case .safari: safariPage
                case .about: aboutPage
                case .mail: mailPage
                case .maps: mapsPage
                case .contacts: contactsPage
                case .reminders: remindersPage
                case .podcasts: mediaLibraryPage(title: "Podcasts", symbol: "mic.fill")
                case .tv: mediaLibraryPage(title: "TV", symbol: "tv.fill")
                case .shortcuts: shortcutsPage
                case .wallet: walletPage
                case .phone: phonePage
                case .messages: messagesPage
                case .photos: photosPage
                case .camera: cameraPage
                case .music: musicPage
                case .weather: weatherPage
                case .calendar: calendarPage
                case .clock: clockPage
                case .calculator: calculatorPage
                case .appStore: appStorePage
                case .cydia, .sileo: jailbreakStorePage
                }
            }
            .navigationTitle(app.rawValue)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .topBarTrailing) { Button("Fermer") { dismiss() } } }
        }
    }

    private var settingsPage: some View {
        Form {
            Section("Version du système") {
                Picker("Version iOS simulée", selection: $iosVersion) {
                    ForEach(12...27, id: \.self) { version in
                        Text("iOS \(version)").tag(version)
                    }
                }
                Text("La version choisie modifie la simulation, pas le système iOS réel de ton appareil.").font(.caption).foregroundStyle(.secondary)
            }
            Section {
                HStack(spacing: 12) {
                    Image(systemName: "person.crop.circle.fill").font(.system(size: 42)).foregroundStyle(.blue)
                    VStack(alignment: .leading) {
                        Text("Mon iPhone").font(.headline)
                        Text("Compte de démonstration").font(.caption).foregroundStyle(.secondary)
                    }
                }.padding(.vertical, 5)
            }
            Section("Connectivité") {
                Toggle("Mode avion", isOn: $airplaneMode)
                Toggle("Wi-Fi", isOn: $wifiEnabled)
                Toggle("Bluetooth", isOn: $bluetoothEnabled)
                Label("Réseau mobile", systemImage: "antenna.radiowaves.left.and.right")
            }
            Section("Personnalisation") {
                Label("Affichage et luminosité", systemImage: "sun.max")
                Label("Fond d’écran", systemImage: "photo")
                Label("Sons et vibrations", systemImage: "speaker.wave.2")
                Label("Notifications", systemImage: "bell.badge")
            }
            Section("Mode jailbreak (simulation)") {
                Toggle("Activer le mode jailbreak", isOn: $jailbreakEnabled)
                Label("Gestionnaire de paquets : Cydia / Sileo", systemImage: "shippingbox")
                Text("Mode visuel uniquement : aucun accès système ni modification de la sécurité iOS réelle.").font(.caption).foregroundStyle(.secondary)
            }
        }
    }

    private var filesPage: some View {
        List {
            Label("Sur mon iPhone", systemImage: "iphone")
            Label("iCloud Drive (démo)", systemImage: "cloud")
            Label("Téléchargements", systemImage: "arrow.down.circle")
            Label("Documents", systemImage: "doc.text")
            Label("Images", systemImage: "photo")
        }
    }

    private var safariPage: some View {
        VStack(spacing: 18) {
            HStack {
                Image(systemName: "magnifyingglass").foregroundStyle(.secondary)
                TextField("Rechercher ou saisir une adresse", text: $searchText)
                    .textInputAutocapitalization(.never)
            }.padding(12).background(Color(.secondarySystemBackground), in: Capsule()).padding(.horizontal)
            Image(systemName: "safari.fill").font(.system(size: 64)).foregroundStyle(.blue)
            Text("Safari").font(.largeTitle.bold())
            Text("Page de démarrage de démonstration").foregroundStyle(.secondary)
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]) {
                ForEach(["Favoris", "Lecture", "Historique"], id: \.self) { item in
                    VStack { Image(systemName: "bookmark.fill").font(.title2); Text(item).font(.caption) }.padding()
                }
            }
            Spacer()
        }.padding(.top, 25)
    }

    private var aboutPage: some View {
        VStack(spacing: 14) {
            Image(systemName: "iphone.gen3").font(.system(size: 62)).foregroundStyle(.blue)
            Text("iOS Emulator Shell").font(.title.bold())
            Text("Interface iPhone interactive créée avec SwiftUI.")
            Text("Les applications et réglages sont des démonstrations : ce projet n’exécute pas le vrai système iOS.").font(.footnote).foregroundStyle(.secondary).multilineTextAlignment(.center)
        }.padding().frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var phonePage: some View {
        VStack(spacing: 22) {
            Text("Favoris").font(.title2.bold())
            Image(systemName: "person.crop.circle.fill").font(.system(size: 72)).foregroundStyle(.secondary)
            Text("Aucun favori").foregroundStyle(.secondary)
            Spacer()
            HStack {
                ForEach(["Clavier", "Récents", "Contacts"], id: \.self) { name in
                    VStack { Image(systemName: name == "Clavier" ? "circle.grid.3x3.fill" : name == "Récents" ? "clock" : "person.crop.circle"); Text(name).font(.caption) }.frame(maxWidth: .infinity)
                }
            }.padding()
        }.padding(.top, 30)
    }

    private var messagesPage: some View {
        VStack(spacing: 15) {
            Label("Nouvelle conversation", systemImage: "square.and.pencil").foregroundStyle(.blue)
            HStack {
                Image(systemName: "person.circle.fill").font(.largeTitle).foregroundStyle(.green)
                VStack(alignment: .leading) { Text("Conversation de démonstration").font(.headline); Text("Bienvenue dans Messages !").font(.caption).foregroundStyle(.secondary) }
                Spacer()
            }.padding()
            Spacer()
            HStack {
                TextField("Message", text: $messageText).padding(10).background(Color(.secondarySystemBackground), in: Capsule())
                Button { messageText = "" } label: { Image(systemName: "arrow.up.circle.fill").font(.title).foregroundStyle(.blue) }
            }.padding()
            Text("Les messages ne sont pas envoyés.").font(.caption2).foregroundStyle(.secondary)
        }.padding(.top)
    }

    private var photosPage: some View {
        VStack(spacing: 12) {
            Image(systemName: "photo.on.rectangle.angled").font(.system(size: 58)).foregroundStyle(.purple)
            Text("Photothèque").font(.title2.bold())
            Text("Vos photos de démonstration apparaîtront ici.").foregroundStyle(.secondary)
            Spacer()
        }.frame(maxWidth: .infinity, maxHeight: .infinity).padding(.top, 45)
    }

    private var cameraPage: some View {
        ZStack {
            Color.black
            VStack {
                Spacer()
                Image(systemName: "camera.fill").font(.system(size: 65)).foregroundStyle(.white.opacity(0.8))
                Text("Aperçu caméra simulé").foregroundStyle(.white)
                Spacer()
                HStack {
                    Image(systemName: "photo").font(.title).foregroundStyle(.white)
                    Spacer()
                    Circle().fill(.white).frame(width: 68, height: 68).overlay(Circle().stroke(.gray, lineWidth: 5))
                    Spacer()
                    Image(systemName: "arrow.triangle.2.circlepath.camera").font(.title).foregroundStyle(.white)
                }.padding(30)
            }
        }.ignoresSafeArea()
    }

    private var musicPage: some View {
        VStack(spacing: 20) {
            Spacer()
            RoundedRectangle(cornerRadius: 24).fill(LinearGradient(colors: [.pink, .purple, .blue], startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(width: 230, height: 230).overlay(Image(systemName: "music.note").font(.system(size: 75)).foregroundStyle(.white))
            Text("Aucune lecture").font(.title2.bold())
            Text("Choisissez un morceau de démonstration").foregroundStyle(.secondary)
            HStack(spacing: 40) {
                Image(systemName: "backward.fill")
                Image(systemName: "play.fill").font(.largeTitle)
                Image(systemName: "forward.fill")
            }.padding()
            Spacer()
        }.padding()
    }

    private var weatherPage: some View {
        VStack(spacing: 15) {
            Text("Ma position").font(.title2)
            Image(systemName: "cloud.sun.fill").font(.system(size: 75)).symbolRenderingMode(.palette).foregroundStyle(.yellow, .gray)
            Text("18°").font(.system(size: 64, weight: .thin))
            Text("Conditions de démonstration").foregroundStyle(.secondary)
            HStack { Label("Vent 8 km/h", systemImage: "wind"); Spacer(); Label("Humidité 60 %", systemImage: "humidity") }.padding()
            Spacer()
        }.padding(.top, 35)
    }

    private var calendarPage: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text(Date.now.formatted(.dateTime.weekday(.wide))).font(.title2)
            Text(Date.now.formatted(.dateTime.day())).font(.system(size: 58, weight: .bold))
            Text("Aucun événement prévu").foregroundStyle(.secondary)
            Divider()
            Text("Calendrier").font(.headline)
            Label("Personnel", systemImage: "circle.fill").foregroundStyle(.blue)
            Spacer()
        }.padding()
    }

    private var clockPage: some View {
        VStack(spacing: 20) {
            Image(systemName: "clock").font(.system(size: 76, weight: .ultraLight))
            Text(Date.now.formatted(date: .omitted, time: .shortened)).font(.system(size: 48, weight: .light, design: .rounded))
            Text("Heure locale de l’appareil").foregroundStyle(.secondary)
            Spacer()
        }.padding(.top, 55)
    }

    private var calculatorPage: some View {
        VStack(spacing: 20) {
            Spacer()
            Text(calculatorDisplay).font(.system(size: 54, weight: .light, design: .rounded)).frame(maxWidth: .infinity, alignment: .trailing).lineLimit(1).minimumScaleFactor(0.5)
            let keys = ["7", "8", "9", "4", "5", "6", "1", "2", "3", "AC", "0", "⌫"]
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 12) {
                ForEach(keys, id: \.self) { key in
                    Button { calculatorKey(key) } label: {
                        Text(key).font(.title2).frame(maxWidth: .infinity).frame(height: 65)
                            .background(key == "AC" || key == "⌫" ? Color.orange.opacity(0.2) : Color(.secondarySystemBackground), in: Circle())
                    }.buttonStyle(.plain)
                }
            }
        }.padding(24)
    }

    private var appStorePage: some View {
        List {
            Section("Découvrir") {
                Label("Applications populaires", systemImage: "star.fill")
                Label("Jeux", systemImage: "gamecontroller.fill")
                Label("Utilitaires", systemImage: "wrench.and.screwdriver.fill")
            }
            Section("Bibliothèque") {
                Label("Applications installées", systemImage: "square.grid.2x2")
                Text("Boutique fictive : aucun téléchargement réel.")
            }
        }
    }

    private var jailbreakStorePage: some View {
        let packages = DemoPackage.samples.filter {
            packageQuery.isEmpty ||
            $0.name.localizedCaseInsensitiveContains(packageQuery) ||
            $0.summary.localizedCaseInsensitiveContains(packageQuery) ||
            $0.category.localizedCaseInsensitiveContains(packageQuery)
        }
        let installedIDs = Set(installedPackageIDs.split(separator: ",").map(String.init))

        return List {
            Section {
                HStack(spacing: 12) {
                    Image(systemName: app == .cydia ? "shippingbox.fill" : "shippingbox")
                        .font(.system(size: 34)).foregroundStyle(app == .cydia ? .blue : .purple)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(app.rawValue).font(.title2.bold())
                        Text(app == .cydia ? "Gestionnaire de paquets classique" : "Gestionnaire de paquets moderne")
                            .font(.caption).foregroundStyle(.secondary)
                    }
                    Spacer()
                    Text("DÉMO").font(.caption2.bold()).padding(6)
                        .background(Color.secondary.opacity(0.15), in: Capsule())
                }.padding(.vertical, 6)
                HStack {
                    Label("\(DemoPackage.samples.count) paquets", systemImage: "shippingbox")
                    Spacer()
                    Label("\(installedIDs.count) installés", systemImage: "checkmark.circle")
                }.font(.caption).foregroundStyle(.secondary)
            }

            Section("Paquets") {
                ForEach(packages) { package in
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(alignment: .top, spacing: 10) {
                            Image(systemName: package.symbol)
                                .font(.title2).foregroundStyle(package.tint)
                                .frame(width: 34, height: 34)
                                .background(package.tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 9))
                            VStack(alignment: .leading, spacing: 3) {
                                Text(package.name).font(.headline)
                                Text(package.category).font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer()
                            if installedIDs.contains(package.id) {
                                Text("Installé").font(.caption2.bold()).foregroundStyle(.green)
                            }
                        }
                        Text(package.summary).font(.subheadline).foregroundStyle(.secondary)
                        HStack {
                            Text(package.version).font(.caption2).foregroundStyle(.secondary)
                            Spacer()
                            Button(installedIDs.contains(package.id) ? "Désinstaller" : "Installer") {
                                toggleDemoPackage(package.id)
                            }
                            .font(.caption.bold()).buttonStyle(.bordered)
                            .tint(installedIDs.contains(package.id) ? .red : .accentColor)
                        }
                    }.padding(.vertical, 5)
                }
                if packages.isEmpty {
                    ContentUnavailableView.search(text: packageQuery)
                }
            }

            Section("Sources") {
                ForEach(packageSources.split(separator: "\\n").map(String.init), id: \\.self) { source in
                    Label(source, systemImage: "server.rack")
                        .font(.footnote)
                }
                HStack {
                    TextField("Nom de la source de démo", text: $newPackageSource)
                    Button("Ajouter") {
                        let value = newPackageSource.trimmingCharacters(in: .whitespacesAndNewlines)
                        if !value.isEmpty && !packageSources.split(separator: "\\n").contains(Substring(value)) {
                            packageSources = ([packageSources, value].filter { !$0.isEmpty }).joined(separator: "\\n")
                            newPackageSource = ""
                        }
                    }.disabled(newPackageSource.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }

            Section {
                Label("Recherche et catégories", systemImage: "magnifyingglass")
                TextField("Rechercher un paquet", text: $packageQuery)
            }

            Section {
                Text("Les installations, désinstallations et sources sont enregistrées localement dans le simulateur. Aucun dépôt distant n’est contacté et aucun fichier système ou tweak réel n’est installé.")
                    .font(.footnote).foregroundStyle(.secondary)
            }
        }
        .listStyle(.insetGrouped)
    }

    private func toggleDemoPackage(_ id: String) {
        var ids = Set(installedPackageIDs.split(separator: ",").map(String.init))
        if ids.contains(id) { ids.remove(id) } else { ids.insert(id) }
        installedPackageIDs = ids.sorted().joined(separator: ",")
    }


    private var mailPage: some View {
        Form {
            Section("Nouveau message") {
                TextField("Destinataire", text: $contactSearch)
                TextField("Objet", text: $mailSubject)
                TextEditor(text: $mailBody).frame(minHeight: 120)
                Button("Enregistrer le brouillon") { showDemoAlert = true }
            }
            Text("Brouillon local : aucun e-mail n’est envoyé.").font(.caption).foregroundStyle(.secondary)
        }.alert("Brouillon enregistré", isPresented: $showDemoAlert) { Button("OK", role: .cancel) {} }
    }

    private var mapsPage: some View {
        VStack(spacing: 18) {
            Image(systemName: "map.fill").font(.system(size: 60)).foregroundStyle(.green)
            Text("Plans").font(.largeTitle.bold())
            TextField("Rechercher un lieu", text: $searchText).textFieldStyle(.roundedBorder).padding(.horizontal)
            Button("Rechercher") { showDemoAlert = true }.buttonStyle(.borderedProminent)
            Text("Carte de démonstration, sans géolocalisation réelle.").font(.caption).foregroundStyle(.secondary)
            Spacer()
        }.padding(.top, 35)
        .alert("Recherche simulée", isPresented: $showDemoAlert) { Button("OK", role: .cancel) {} } message: { Text("Lieu recherché : \(searchText)") }
    }

    private var contactsPage: some View {
        List {
            TextField("Rechercher un contact", text: $contactSearch)
            Label("Contact de démonstration", systemImage: "person.crop.circle.fill")
            Label("Assistance", systemImage: "person.crop.circle")
            Label("Famille (exemple)", systemImage: "person.2")
        }
    }

    private var remindersPage: some View {
        VStack {
            HStack {
                TextField("Nouveau rappel", text: $reminderText).textFieldStyle(.roundedBorder)
                Button("Ajouter") {
                    let value = reminderText.trimmingCharacters(in: .whitespacesAndNewlines)
                    if !value.isEmpty {
                        reminderStorage = ([reminderStorage, value].filter { !$0.isEmpty }).joined(separator: "\n")
                        reminderText = ""
                    }
                }.buttonStyle(.borderedProminent)
            }.padding()
            List {
                ForEach(Array(reminderStorage.split(separator: "\n").enumerated()), id: \.offset) { index, item in
                    Text(String(item)).swipeActions {
                        Button("Supprimer", role: .destructive) {
                            var items = reminderStorage.split(separator: "\n").map(String.init)
                            if items.indices.contains(index) { items.remove(at: index) }
                            reminderStorage = items.joined(separator: "\n")
                        }
                    }
                }
            }
        }
    }

    private func mediaLibraryPage(title: String, symbol: String) -> some View {
        VStack(spacing: 18) {
            Image(systemName: symbol).font(.system(size: 60)).foregroundStyle(.purple)
            Text(title).font(.largeTitle.bold())
            Text("Bibliothèque").font(.headline)
            Label("Aucun contenu ajouté", systemImage: "square.stack")
            Text("Lecteur de démonstration").font(.caption).foregroundStyle(.secondary)
            Spacer()
        }.padding(.top, 45)
    }

    private var shortcutsPage: some View {
        List {
            Button { showDemoAlert = true } label: { Label("Routine du matin", systemImage: "sunrise.fill") }
            Button { showDemoAlert = true } label: { Label("Mode concentration", systemImage: "moon.fill") }
            Button { showDemoAlert = true } label: { Label("Ouvrir les favoris", systemImage: "star.fill") }
        }.alert("Raccourci exécuté", isPresented: $showDemoAlert) { Button("OK", role: .cancel) {} } message: { Text("Action locale simulée.") }
    }

    private var walletPage: some View {
        VStack(spacing: 18) {
            Image(systemName: "wallet.pass.fill").font(.system(size: 60))
            Text("Cartes").font(.largeTitle.bold())
            RoundedRectangle(cornerRadius: 18).fill(LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(height: 165).overlay(alignment: .topLeading) {
                    VStack(alignment: .leading) {
                        Text("CARTE FICTIVE").font(.caption.bold())
                        Spacer()
                        Text("••••  ••••  ••••  1234").font(.title3.monospaced())
                        Text("AUCUN PAIEMENT POSSIBLE").font(.caption2)
                    }.foregroundStyle(.white).padding(18)
                }.padding(.horizontal)
            Text("Carte de démonstration uniquement.").font(.caption).foregroundStyle(.secondary)
            Spacer()
        }.padding(.top, 35)
    }

    private func calculatorKey(_ key: String) {
        if key == "AC" { calculatorDisplay = "0" }
        else if key == "⌫" { calculatorDisplay = calculatorDisplay.count > 1 ? String(calculatorDisplay.dropLast()) : "0" }
        else { calculatorDisplay = calculatorDisplay == "0" ? key : calculatorDisplay + key }
    }
}
