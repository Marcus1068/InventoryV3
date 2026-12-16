# Datenschutzerklärung

**Inventory App (InventoryV3)**
Gültig ab: 16. Dezember 2026

[English version](PRIVACY.md)

Die Inventory App hilft dir, festzuhalten, was du besitzt. Diese Erklärung beschreibt, welche Daten
die App verarbeitet, wo sie gespeichert werden und wer darauf zugreifen kann. Kurz gesagt: **Deine
Daten gehören dir.** Der Entwickler erhebt, empfängt oder sieht keine davon.

Diese deutsche Fassung ist eine Übersetzung. Bei Abweichungen gilt die
[englische Fassung](PRIVACY.md).

## Zusammenfassung

- Außer deinem Apple Account brauchst du kein Konto.
- Keine Analyse, kein Tracking, keine Werbung und keine SDKs von Drittanbietern.
- Die App hat keine eigenen Server. Die Daten liegen auf deinen Geräten und in **deiner** privaten
  iCloud-Datenbank.
- Nichts wird mit anderen geteilt, außer du teilst es selbst, zum Beispiel als CSV-Export, Sicherung
  oder PDF-Bericht.

## Daten, die du eingibst

Die App speichert die Angaben, die du hinzufügst:

- **Gegenstände:** Name, Preis, Menge, Seriennummer, Kaufdatum, Garantie, Bemerkungen, Datum des
  Hinzufügens, ein optionales Foto, ein optionales PDF-Dokument wie ein Beleg sowie weitere Fotos und
  PDF-Dokumente, die du anhängst, mit ihren Titeln.
- **Status eines Gegenstands:** ob er verkauft, entsorgt oder verschenkt wurde, das Datum und ein
  optionaler Verkaufspreis, und bei verliehenen Gegenständen der Name der Person, der du ihn geliehen
  hast, das Datum und ein optionales Rückgabedatum.
- **Räume, Marken, Kategorien und Besitzer**, einschließlich optionaler Fotos von Räumen und
  Besitzern.

### Wo diese Daten gespeichert werden

Die Daten werden mit Apples SwiftData-Framework auf deinem Gerät gespeichert. Ist iCloud für die App
aktiviert, werden sie über Apples CloudKit-Dienst mit der **privaten Datenbank deines
iCloud-Accounts** synchronisiert. So stehen sie auf allen Geräten zur Verfügung, die mit demselben
Apple Account angemeldet sind.

- Auf die private iCloud-Datenbank kannst nur du zugreifen. Der Entwickler hat keinen Zugriff darauf.
- Für Daten in iCloud gilt [Apples Datenschutzrichtlinie](https://www.apple.com/de/legal/privacy/).
- Schaltest du iCloud für die App aus, bleiben deine Daten nur auf dem Gerät.

### Spotlight-Suche

Damit du Gegenstände mit der Systemsuche findest, nimmt die App Name, Foto, Preis und Seriennummer
jedes Gegenstands sowie die Namen von Raum, Marke, Kategorie und Besitzer in den Spotlight-Index des
Geräts auf. Dieser Index bleibt auf dem Gerät und wird bei jeder Änderung am Inventar aktualisiert;
gelöschte Gegenstände werden daraus entfernt. Du kannst das unter Einstellungen → Siri (iPhone und
iPad) oder Systemeinstellungen → Spotlight (Mac) ausschalten.

### Widget

Für das Widget „Inventarübersicht“ legt die App eine kleine Zusammenfassung in einem App-Group-Container
auf dem Gerät ab: Gesamtwert und Währung, die Zahl der Gegenstände und Räume sowie Namen und Daten von bis zu fünf Gegenständen, deren Garantie bald endet, und von bis zu fünf verliehenen
Gegenständen mit dem Namen der Person, die sie geliehen hat. Sie wird nach jeder Änderung aktualisiert
und nur vom Widget der App gelesen. Sie wird nicht synchronisiert und beim Löschen der App entfernt.
Widgets auf dem Sperrbildschirm sind ohne Entsperren sichtbar; möchtest du das nicht, füge das Widget
nicht zum Sperrbildschirm hinzu.

### Siri und Kurzbefehle

Wenn du Siri fragst oder einen Kurzbefehl ausführst, antwortet die App auf deinem Gerät aus deinem
Inventar, zum Beispiel mit dem Gesamtwert oder den Namen der Gegenstände in einem Raum. Siri
verarbeitet deine Anfrage so, wie es in [Apples Datenschutzhinweisen zu Siri](https://www.apple.com/de/legal/privacy/data/de/ask-siri-dictation/)
beschrieben ist. Die App selbst schickt nichts an den Entwickler oder an andere. Die Namen deiner
Räume werden Siri und der Kurzbefehle-App angeboten, damit du sie aussprechen kannst; sie bleiben auf
dem Gerät.

### Einstellungen, die nur auf dem Gerät gespeichert werden

Diese Einstellungen liegen in den lokalen Einstellungen der App auf jedem Gerät und werden nicht
synchronisiert:

- Der **Name** und die **Adresse**, die du unter Einstellungen → Profil eingibst. Sie dienen nur als
  Kopfzeile von PDF-Berichten.
- Die **Versicherungssumme**, die du unter Einstellungen → Profil eingibst. Sie dient nur zum
  Vergleich mit dem Wert deines Inventars.
- Deine Auswahl für **Erinnerungen**.
- Deine Auswahl für die **App-Sperre**.
- Deine Auswahl für **Theme** und **Darstellung**.
- Welche **Tipps** du schon gesehen hast.

## Kamera und Fotos

- **Kamera:** wird nur verwendet, wenn du ein Foto von einem Gegenstand, Raum oder Besitzer
  aufnimmst oder eine Seriennummer scannst. Das Scannen nutzt Apples Live Text auf dem Gerät; das
  Kamerabild wird nicht gespeichert, und nur der Text, den du antippst, wird übernommen.
- **Fotomediathek:** Du wählst Fotos mit der Fotoauswahl des Systems aus. Die App erhält nur die
  Fotos, die du auswählst, und hat keinen Zugriff auf den Rest deiner Mediathek.
- Fotos werden verkleinert und wie oben beschrieben mit dem Gegenstand gespeichert. Sie werden
  nirgendwo anders hochgeladen.

## Vorschläge (Apple Intelligence)

Auf Geräten, die Apple Intelligence unterstützen, kann die App Raum, Marke und Kategorie vorschlagen,
wenn du auf die Vorschlagstaste tippst. Dafür gibt sie Name und Bemerkungen des Gegenstands sowie die
Namen deiner Räume, Marken und Kategorien an das Sprachmodell auf dem Gerät aus Apples Foundation
Models Framework. Das Modell läuft auf deinem Gerät; nichts wird an einen Server, den Entwickler oder
Apple geschickt. Vorschläge entstehen nur, wenn du auf die Taste tippst.

## App-Sperre (Face ID, Touch ID oder Code)

Schaltest du die App-Sperre unter Einstellungen → Datenschutz ein, lässt die App vom System mit Face
ID, Touch ID oder deinem Gerätecode (auf dem Mac deinem Passwort) bestätigen, dass du es bist. Die
Prüfung übernimmt vollständig das System. Die App erfährt nur, ob sie erfolgreich war; deine Gesichts-
oder Fingerabdruckdaten und deinen Code erhält sie nie.

## Mitteilungen

Die App meldet sich für stille Push-Mitteilungen von Apple an, damit iCloud ihr mitteilen kann, wenn
sich deine Daten auf einem anderen Gerät geändert haben. Diese Mitteilungen enthalten keine
persönlichen Inhalte, werden dir nicht angezeigt und nicht für Werbung verwendet.

Schaltest du unter Einstellungen → Erinnerungen Erinnerungen ein, fragt die App nach der Erlaubnis,
Mitteilungen zu zeigen, und plant **lokale Mitteilungen** auf deinem Gerät: bevor eine Garantie
endet und am Tag, an dem ein verliehener Gegenstand zurückkommen soll. Sie enthalten den Namen des
Gegenstands, das Ende der Garantie und den Namen der Person, die ihn geliehen hat. Sie werden nur auf
dem Gerät erstellt und angezeigt und nie über einen Server verschickt.

## Export, Import und Berichte

- **CSV-Export**, **Sicherungen** und **PDF-Berichte** werden auf deinem Gerät erstellt. Sie
  verlassen das Gerät nur, wenn du sie selbst teilst oder sicherst, zum Beispiel in Dateien, per Mail
  oder über AirDrop.
- Eine **Sicherung** enthält dein gesamtes Inventar mit Fotos, Belegen und Anhängen. Die App
  verschlüsselt sie nicht, bewahre sie also an einem sicheren Ort auf.
- **CSV-Import** und das **Wiederherstellen einer Sicherung** lesen nur die Datei, die du auswählst.
  Das Wiederherstellen ersetzt das Inventar auf allen Geräten, die deinen iCloud-Account nutzen.

## Datenerhebung durch den Entwickler

Der Entwickler erhebt **keine** Daten:

- Keine Nutzungsstatistiken oder Analysen.
- Keine Absturzberichte, außer denen, die du über Apples eigene Systemeinstellungen mit Entwicklern
  teilst.
- Keine Kennungen, Standortdaten, Kontakte oder Werbedaten.
- Es werden keine Daten verkauft oder an Dritte weitergegeben.

## Deine Daten löschen

- **In der App:** Einstellungen → Daten → Alle Daten löschen entfernt alle Gegenstände, Räume,
  Marken, Kategorien und Besitzer. Mit iCloud-Synchronisierung gilt das Löschen auch für deine
  anderen Geräte.
- **Einzelne Gegenstände:** Lösche sie über das Kontextmenü des Gegenstands (gedrückt halten, auf dem
  Mac rechts klicken).
- **Daten in iCloud:** Du kannst die iCloud-Daten der App auch in der Einstellungen-App von iOS unter
  deinem Apple Account → iCloud verwalten oder entfernen.
- **Löschen der App** entfernt ihre lokalen Daten von diesem Gerät. Daten in iCloud bleiben
  erhalten, bis du sie löschst.

## Kinder

Die App richtet sich nicht an Kinder und erhebt wissentlich von niemandem Daten.

## Änderungen dieser Erklärung

Ändert sich diese Erklärung, wird die neue Fassung mit einem neuen Gültigkeitsdatum in diesem
Repository veröffentlicht.

## Kontakt

Bei Fragen zu dieser Erklärung eröffne bitte ein Issue unter
[github.com/Marcus1068/InventoryV3](https://github.com/Marcus1068/InventoryV3/issues).
