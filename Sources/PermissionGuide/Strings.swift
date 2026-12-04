import Foundation

/// Built-in UI strings, resolved from the user's preferred languages (English fallback).
/// Embedded in code rather than a resource bundle so static-library and xcframework consumers need nothing extra.
enum Strings {
    enum Key: Int { case dragTitle, dragHint, doneTitle, doneHint, close, audioDragTitle, audioDragHint, warnHint }

    /// `doneHint` contains a single `%@` for the app name.
    private static let table: [String: [String]] = [
        "en": ["Drag into the list above", "Then turn it on.", "All set", "%@ has access.", "Close", "Drag into the audio-only list", "“System Audio Recording Only”", "Turn it on, then review any macOS prompts."],
        "es": ["Arrastra a la lista de arriba", "Luego actívalo.", "Todo listo", "%@ tiene acceso.", "Cerrar", "Arrastra a la lista solo de audio", "«Solo grabación de audio del sistema»", "Actívalo y revisa los avisos de macOS."],
        "fr": ["Faites glisser dans la liste ci-dessus", "Puis activez-la.", "C’est prêt", "%@ a accès.", "Fermer", "Glissez dans la liste audio seul", "« Enregistrement audio système seulement »", "Activez-la, puis vérifiez les invites macOS."],
        "de": ["In die Liste oben ziehen", "Dann einschalten.", "Fertig", "%@ hat Zugriff.", "Schließen", "In die reine Audio-Liste ziehen", "„Nur Systemaudioaufnahme“", "Einschalten, dann macOS-Hinweise prüfen."],
        "pt": ["Arraste para a lista acima", "Depois ative.", "Tudo pronto", "%@ tem acesso.", "Fechar", "Arraste para a lista só de áudio", "“Somente gravação de áudio do sistema”", "Ative e revise os avisos do macOS."],
        "ja": ["上のリストにドラッグ", "その後オンにします。", "完了", "%@ にアクセスが許可されました。", "閉じる", "音声のみのリストにドラッグ", "「システムオーディオの録音のみ」", "オンにして、macOSの案内を確認します。"],
        "ko": ["위 목록으로 드래그하세요", "그런 다음 켜세요.", "완료", "%@에 접근 권한이 있습니다.", "닫기", "오디오 전용 목록으로 드래그", "“시스템 오디오 녹음 전용”", "켠 다음 macOS 안내를 확인하세요."],
        "zh": ["拖到上方列表中", "然后打开开关。", "已完成", "%@ 已获得权限。", "关闭", "拖到仅音频列表中", "“仅系统音频录制”", "打开后，请查看 macOS 的提示。"],
    ]

    static func string(_ key: Key, languages: [String] = Locale.preferredLanguages) -> String {
        let strings = languages.lazy
            .compactMap { Locale(identifier: $0).language.languageCode?.identifier }
            .compactMap { table[$0] }
            .first ?? table["en"]!
        return strings[key.rawValue]
    }
}
