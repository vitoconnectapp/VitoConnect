import SwiftUI

enum VitoConnectLanguage: String, CaseIterable {
    case en, fa

    static let preference = "vitoconnect.language"

    static var current: Self {
        UserDefaults.standard.string(forKey: preference).flatMap(Self.init(rawValue:)) ?? .en
    }

    var name: String {
        switch self {
        case .en: "English"
        case .fa: "فارسی"
        }
    }

    var locale: Locale { Locale(identifier: rawValue) }

    var direction: LayoutDirection { self == .fa ? .rightToLeft : .leftToRight }

    var bundle: Bundle? {
        Bundle.main.url(forResource: rawValue, withExtension: "lproj").flatMap { Bundle(url: $0) }
    }
}

func ezText(_ key: String, _ arguments: CVarArg...) -> String {
    guard !key.isEmpty else { return "" }
    let language = VitoConnectLanguage.current
    let format = language.bundle?.localizedString(forKey: key, value: key, table: nil) ?? key
    return arguments.isEmpty ? format : String(format: format, locale: language.locale, arguments: arguments)
}

func senderHealthText(_ key: String, _ arguments: CVarArg...) -> String {
    let language = VitoConnectLanguage.current
    let format = language.bundle?.localizedString(forKey: key, value: key, table: "SenderHealth") ?? key
    return arguments.isEmpty ? format : String(format: format, locale: language.locale, arguments: arguments)
}

enum VitoConnectAppearance: String, CaseIterable {
    case system = "System", light = "Light", dark = "Dark"

    static let preference = "vitoconnect.appearance"

    var colorScheme: ColorScheme? {
        switch self {
        case .system: nil
        case .light: .light
        case .dark: .dark
        }
    }
}

struct VitoConnectAppearancePicker: View {
    @AppStorage(VitoConnectAppearance.preference) private var appearance = VitoConnectAppearance.system

    var body: some View {
        Picker(selection: $appearance) {
            ForEach(VitoConnectAppearance.allCases, id: \.self) { choice in
                Text(LocalizedStringKey(choice.rawValue)).tag(choice)
            }
        } label: {
            Label("Appearance", systemImage: "circle.lefthalf.filled")
        }
    }
}

struct VitoConnectLanguagePicker: View {
    @AppStorage(VitoConnectLanguage.preference) private var language = VitoConnectLanguage.en

    var body: some View {
        Picker(selection: $language) {
            ForEach(VitoConnectLanguage.allCases, id: \.self) { choice in
                Text(verbatim: choice.name).tag(choice)
            }
        } label: {
            Label("Language", systemImage: "globe")
        }
    }
}
