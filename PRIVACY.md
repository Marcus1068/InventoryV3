# Privacy Policy

**Inventory App (InventoryV3)**
Effective date: December 16, 2026

[Deutsche Fassung](PRIVACY-de.md)

Inventory App helps you keep a record of the things you own. This policy explains what data the app
handles, where it is stored, and who can access it. In short: **your data is yours.** The developer
does not collect, receive or see any of it.

## Summary

- No account other than your Apple Account is needed.
- No analytics, tracking, advertising or third-party SDKs.
- The app has no servers of its own. Data is stored on your devices and in **your** private iCloud
  database.
- Nothing is shared with anyone unless you share it yourself, for example by exporting a CSV file, a
  backup or a PDF report.

## Data You Enter

The app stores the information you add:

- **Inventory items:** name, price, quantity, serial number, purchase date, warranty, remarks, date
  added, an optional photo, an optional PDF document such as a receipt, and any further photos and
  PDF documents you attach, with their titles.
- **Item status:** whether an item was sold, disposed of or given away, the date and an optional sale
  price, and, for lent items, the name of the person you lent it to, the date and an optional return
  date.
- **Rooms, brands, categories and owners**, including optional photos of rooms and owners.

### Where this data is stored

This data is stored on your device with Apple's SwiftData framework. If iCloud is enabled for the
app, it is synced through Apple's CloudKit service to the **private database of your iCloud
account**, so it is available on all your devices signed in with the same Apple Account.

- The private iCloud database can only be accessed by you. The developer has no access to it.
- Data in iCloud is governed by [Apple's Privacy Policy](https://www.apple.com/legal/privacy/).
- If you turn off iCloud for the app, your data stays on the device only.

### Spotlight search

So that you can find items with the system search, the app adds each item's name, photo, price,
serial number and the names of its room, brand, category and owner to the Spotlight index of the
device. This index stays on the device and is updated whenever the inventory changes; deleted
items are removed from it. You can turn this off under Settings → Siri (iPhone and iPad) or
System Settings → Spotlight (Mac).

### Widget

For the Inventory Overview widget, the app keeps a small summary in an app group container on the
device: the total value and currency, the number of items and rooms, and the names and dates of up to
five items whose warranty ends soon and up to five lent items, with the borrower's name. It
is updated after each change and read only by the app's own widget. It is not synced and is removed
when you uninstall the app. Widgets on the Lock Screen can be seen without unlocking the device; if
you don't want that, don't add the widget to the Lock Screen.

### Siri and Shortcuts

When you ask Siri or run a shortcut, the app answers on your device from your inventory, for example
with the total value or the names of items in a room. Siri processes your request as described in
[Apple's privacy information on Siri](https://www.apple.com/legal/privacy/data/en/ask-siri-dictation/).
The app itself sends nothing to the developer or anyone else. The names of your rooms are offered to
Siri and the Shortcuts app so you can say them; they stay on the device.

### Settings stored on the device only

These settings are kept in the app's local settings on each device and are not synced:

- The **name and address** you enter under Settings → Profile. They are used only to print the
  header of PDF reports.
- The **sum insured** you enter under Settings → Profile. It is used only to compare it with the value
  of your inventory.
- Your **reminder** choices.
- Your **app lock** choice.
- Your **theme** and **appearance** choice.
- Which **tips** you have already seen.

## Camera and Photos

- **Camera:** used only when you choose to take a photo of an item, room or owner, or to scan a
  serial number. Scanning uses Apple's Live Text on the device; the camera image is not stored, and
  only the text you tap is filled in.
- **Photo library:** you pick photos with the system photo picker. The app receives only the photos
  you select and has no access to the rest of your library.
- Photos are downscaled and stored with the item as described above. They are never uploaded
  anywhere else.

## Suggestions (Apple Intelligence)

On devices that support Apple Intelligence, the app can suggest a room, brand and category when you
tap the suggestion button. For this it gives the item's name and remarks and the names of your
rooms, brands and categories to the on-device language model of Apple's Foundation Models framework.
The model runs on your device; nothing is sent to a server, the developer or Apple. Suggestions are
made only when you tap the button.

## App Lock (Face ID, Touch ID or Passcode)

If you turn on the app lock under Settings → Privacy, the app asks the system to confirm that it is
you with Face ID, Touch ID or your device passcode (your password on the Mac). The check is done
entirely by the system. The app receives only whether it succeeded; it never receives your face or
fingerprint data, or your passcode.

## Notifications

The app registers for silent push notifications from Apple so that iCloud can tell it when your data
changed on another device. These notifications carry no personal content, are not shown to you, and
are not used for marketing.

If you turn on reminders under Settings → Reminders, the app asks for permission to show
notifications and schedules **local notifications** on your device: before a warranty ends and on the
day a lent item is due back. They contain the item's name, the warranty end date and the borrower's
name. They are created and shown on the device only and are never sent through a server.

## Export, Import and Reports

- **CSV export**, **backups** and **PDF reports** are created on your device. They leave the device
  only if you share or save them yourself, for example to Files, Mail or AirDrop.
- A **backup** contains your whole inventory, including photos, receipts and attachments. It is not
  encrypted by the app, so keep it somewhere safe.
- **CSV import** and **restoring a backup** read only the file you choose. Restoring replaces the
  inventory on all devices that share your iCloud account.

## Data Collection by the Developer

The developer does **not** collect any data:

- No usage statistics or analytics.
- No crash reports, other than those you choose to share with developers through Apple's own
  system settings.
- No identifiers, location data, contacts or advertising data.
- No data is sold or shared with third parties.

## Deleting Your Data

- **In the app:** Settings → Data → Delete All Data removes all items, rooms, brands, categories and
  owners. With iCloud sync, the deletion also applies to your other devices.
- **Single items:** delete them from the item's context menu (touch and hold, or right-click on Mac).
- **iCloud data:** you can also manage or remove the app's iCloud data in the iOS Settings app under
  your Apple Account → iCloud.
- **Uninstalling** the app removes its local data from that device. Data in iCloud remains until you
  delete it.

## Children

The app is not directed at children and does not knowingly collect any data from anyone.

## Changes to This Policy

If this policy changes, the updated version is published in this repository with a new effective
date.

## Contact

For questions about this policy, please open an issue at
[github.com/Marcus1068/InventoryV3](https://github.com/Marcus1068/InventoryV3/issues).
