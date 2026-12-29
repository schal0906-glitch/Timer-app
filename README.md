# Würfeltimer (Android-APK)

Die HTML-Web-App `app/src/main/assets/index.html` als eigenständige Android-App
(Würfeltimer für den Zauberwürfel, Paket `de.wuerfeltimer.app`).

`MainActivity` ist ein schlanker WebView-Wrapper: JavaScript und DOM-Speicher
(für das lokale Speichern der Zeiten) sind aktiv, der Foto-Upload des Lösers
wird über `onShowFileChooser` unterstützt. Die Internet-Berechtigung wird nur
für die Webfonts benötigt.

## Installieren

1. `releases/Wuerfeltimer.apk` auf das Handy laden (Datei auf GitHub öffnen und
   herunterladen).
2. Installation aus unbekannten Quellen erlauben, falls Android danach fragt.
3. APK antippen und installieren – danach erscheint „Würfeltimer“ auf dem
   Startbildschirm.

## Neu bauen

`build-apk.sh` baut das APK ohne Gradle (aapt2 + javac + d8 + apksigner).
Voraussetzungen: JDK, Android SDK mit `platforms;android-34` und
`build-tools;34.0.0`, `ANDROID_HOME` gesetzt.

```sh
./build-apk.sh
```

## Hinweis zu Updates

Die App ist mit einem lokalen Debug-Schlüssel signiert
(`build/debug.keystore`, Passwort `android`). Für ein Update über die
bestehende Installation muss derselbe Schlüssel verwendet werden. Das
Build-Skript legt den Schlüssel bei Bedarf an; er wird nicht versioniert.
Eine Veröffentlichung im Play Store ist nicht vorgesehen – die Installation
erfolgt ausschließlich direkt als APK.
