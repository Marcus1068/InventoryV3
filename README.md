# Inventory App (InventoryV3)

A personal home inventory app for iPhone, iPad and Mac, built with SwiftUI, SwiftData and CloudKit.
Record what you own, room by room, with photos, prices, warranties, receipts and any other documents.
Everything is stored in your own iCloud account.

**[Website](https://marcus1068.github.io/InventoryV3/)** ([Deutsch](https://marcus1068.github.io/InventoryV3/index-de.html)) · **[Privacy Policy](PRIVACY.md)** ([Deutsch](PRIVACY-de.md)) · **[License](LICENSE)**

Current version: **[1.7.1](https://github.com/Marcus1068/InventoryV3/releases/tag/v1.7.1)**

<p>
  <img src="docs/images/iphone-inventory-en.jpg" width="240" alt="Inventory grid grouped by room with photo cards and filters">
  <img src="docs/images/iphone-receipts-en.jpg" width="240" alt="Item details with the purchase receipt and more photos and documents">
  <img src="docs/images/iphone-lent-en.jpg" width="240" alt="A lent cordless drill with the borrower and an overdue return date">
</p>
<p>
  <img src="docs/images/mac-inventory-en.png" width="740" alt="Inventory on the Mac with sidebar, photo grid and item details">
</p>

## Features

### Inventory
- **Photo cards.** Items are grouped by room under pinned section headers. Each card shows the photo,
  name, brand · category, price (as "6 × €89.00" for several pieces), and badges for active warranty
  and attached documents.
- **Colored placeholders.** Items without a photo get their category's symbol on a stable,
  per-category color.
- **Search and filters.** Search matches every word against name, serial number, remarks, lent to,
  brand, category, room and owner. Room and owner filter chips, and a live item count with the total
  value of all visible items.
- **Quantity.** Several identical pieces are one item. The price is per piece; totals, statistics,
  reports, the damage claim and CSV use price × quantity.
- **Status.** Mark an item as sold (with sale price), disposed of or given away. It leaves the totals
  and reports but stays visible under the Gone filter.
- **Lent out.** Note who borrowed an item, since when and when it is due back. Lent items get a badge
  and their own filter.
- **Context menu.** Edit, duplicate or delete an item. Deleting asks for confirmation first.
- **Undo.** Deleting and editing can be undone with Edit > Undo or ⌘Z on the Mac, or by shaking the
  iPhone. After a deletion, a note with an Undo button appears at the bottom.
- **Suggestions.** Where Apple Intelligence is available, the on-device Foundation Models framework
  suggests the room, brand and category from the item's name. It fills only empty fields and picks
  only existing rooms, brands and categories.
- **Item details.** Name, price, quantity, serial number, purchase date, warranty, remarks, photo and a
  PDF document such as a receipt, with a preview of its first page.
- **More photos and documents.** Any number of extra photos and PDFs per item, such as the type
  plate, invoice or manual, with titles and your own order. They open in Quick Look and are copied
  when an item is duplicated. Extra photos are kept at up to 1600 pixels so type plates stay readable.
- **Serial number scan.** On iPhones and iPads that support it, Live Text (VisionKit) reads the serial
  number or barcode from the type plate; labels such as "S/N:" are removed.
- **Fast scrolling.** Photos are downsampled once in the background and kept in a memory-bounded
  thumbnail cache.

### iPad and Mac
- **Sidebar.** Rooms, collections and reports in a sidebar, with item counts per room.
- **Table and inspector.** A sortable table as an alternative to the cards, with Price, Quantity and
  Value columns. Choose its columns under
  View > Columns, and see the selected item in an inspector next to it.
- **Menus and keyboard shortcuts.** Add, edit, duplicate, print and find items, import and export CSV,
  switch views, show the inspector and open the report from the menu bar or the keyboard. ⌘P prints
  the report on screen; otherwise it prints the selected item's data sheet, or opens the inventory
  report when nothing is selected. When ⌘P is taken, the inventory report moves to ⇧⌘P.
- **Windows.** Open any item in a window of its own; on the Mac, double-click it. Settings and About
  open in windows of their own on the Mac. Windows can be resized freely, the main window remembers
  its size and position, and the sidebar keeps the width you drag it to.
- **Drag and drop.** Drag an item onto a room in the sidebar to move it there.
- **Status bar.** On the Mac, the item count and total value are shown at the bottom of the window.

### Organize
- **Manage.** Create, rename and delete rooms (with photos), brands, categories and owners. Names are
  checked for duplicates, ignoring case and surrounding spaces.
- **Symbols and colors.** About 300 SF Symbols in 14 groups with search in English and German, the
  groups that fit shown first, and the symbols already in use. New iOS 27 symbols are offered with a
  fallback on older systems. Rooms, brands and categories can get a symbol color.
- **Inline creation.** Add new entries straight from the item form.

### Reports and data exchange
- **PDF report.** A printable inventory report with photos, prices, warranty status, and your name
  and address. Limit it to rooms, owners or categories, group it by room, category, owner or brand,
  and append the receipts. Share it or print it directly. Pages have a white margin. The first page
  opens with a rounded title card with your name and address, followed by four key figures: items,
  total value, rooms and active warranties. Later pages get a slim header. Each section heading
  shows its item count and subtotal above an accent line, items are separated by hairlines, and a
  summary at the end lists every group with its total. Warranty notes turn orange in the last
  90 days and red once the warranty has ended.
- **Print reports.** Every report has a print button on its page and in the PDF preview, and can be
  shared or saved as a PDF. On the Mac, ⌘P prints the report on screen.
- **Print an item.** Print a one-page data sheet with an item's photo and every detail, optionally
  followed by its receipt, or print the stored receipt or photo on its own. From the item details,
  the context menu or, on the Mac, the Item menu.
- **Paper size.** Reports and data sheets print on US Letter in the US, Canada and other Letter
  countries, and on A4 everywhere else.
- **Warranty report.** Warranties that end soon, are still running or have ended.
- **Statistics.** Total and average value, value by room, category, owner or brand, the most valuable
  items and purchases per year, with charts. Compares the inventory value with your sum insured and
  warns when you are close to it or underinsured.
- **Completeness.** Items that still miss a photo, price, serial number, purchase date or receipt,
  also as a PDF to print or share.
- **Damage claim.** Describe a loss, pick the affected items and get a PDF with a large photo and all
  details of each item, plus the receipts, for your insurance.
- **CSV export and import.** Round-trips all fields, including quantity and multi-line remarks, and
  matches existing rooms, brands, categories and owners case-insensitively. CSV holds no photos or
  documents; the complete backup does.
- **Complete backup.** One `.inventorybackup` file with every item, photo, receipt and attachment, and
  all rooms, brands, categories and owners. Restoring replaces the whole inventory after a warning,
  on all devices that share the iCloud account, and leaves it unchanged if anything fails.

### Settings and themes
- **Themes.** Standard, Ocean, Forest, Sunset and Graphite. Each theme sets the accent color, screen
  backgrounds and card surfaces.
- **Contrast.** Every theme color has light, dark and Increase Contrast variants. Accents meet 4.5:1
  contrast, or 7:1 with Increase Contrast, as in Apple's Human Interface Guidelines.
- **Appearance.** Follow the system, or always use light or dark.
- **Profile.** Your name and address for PDF reports, and your sum insured.
- **Reminders.** Local notifications a chosen number of days before a warranty ends, and on the day a
  lent item is due back. Tapping one opens the item.
- **App lock.** Optional: require Face ID, Touch ID or the passcode (the password on the Mac)
  immediately, after 1 minute or after 15 minutes in the background. Content is hidden in the app
  switcher while the lock is on, and changing the setting needs authentication too.
- **Storage.** Shows how much space photos and documents take, attachments included. Optimize Storage
  scales item photos to 800 pixels and extra photos to 1600 pixels, and stores scanned PDF documents
  at 150 dpi; documents with text stay as they are.
- **Data tools.** Load sample data, or delete all data.
- **Sample data.** A demo household: a family of four in a house with a garden, with 50 items in 10
  rooms. It is created in German when the app runs in German and in English otherwise, and shows
  every feature: quantities, lent, sold, disposed and given-away items, warranties that run, end soon
  or have ended, colored symbols, and sample receipts and type plates. The receipts are marked as
  samples.

### Platform
- **iCloud sync.** CloudKit keeps all devices up to date.
- **Spotlight.** Items can be found from the system search and open in the app.
- **Siri and Shortcuts.** App Intents for the inventory value (in total or per room), the items in a
  room, warranties that end soon, lent items, adding an item and opening an item, with phrases in
  English and German. Settings has a Siri & Shortcuts section.
- **Widget.** The Inventory Overview widget shows the total value, item and room counts, warranties
  that end soon and lent items, in small, medium and large sizes and on the Lock Screen. The app
  writes a small summary to a shared app group after each change; the widget reads only that.
- **Tips.** TipKit points to the sample data, serial number scanning and the reports.
- **Adaptive layout.** Built for iPhone, iPad, Mac (Catalyst), resizable windows and foldable
  iPhones. Column count follows the available width.
- **Accessibility.** Full Dynamic Type support. At accessibility text sizes cards become full-width
  rows and the filter chips move into a toolbar menu. Cards are read by VoiceOver as one combined
  label.
- **Liquid Glass.** Used for controls and badges, while content stays on solid surfaces.

## Requirements

|        | Minimum |
|--------|---------|
| iOS / iPadOS | 26.2 |
| macOS (Mac Catalyst) | 26 |
| Xcode  | 27.3 |
| Swift  | 6.2 |

## Architecture

- **SwiftUI.** Declarative UI with `@Observable` state and no third-party dependencies.
- **SwiftData + CloudKit.** `ModelConfiguration(cloudKitDatabase: .automatic)`, with a
  CloudKit-compatible schema: every property has a default, every relationship is optional, and there
  are no unique constraints.
- **Swift 6.** Swift 6 language mode with `MainActor` default isolation. Image decoding runs
  `@concurrent` off the main actor.
- **Testable logic outside views.**
  - Filtering and search: `InventoryFilter`
  - Quantities and price labels: `InventoryItem+Totals`, `ItemPriceText`
  - Attachments: `AttachmentDraft`, `AttachmentFiles`
  - Backup and restore: `InventoryBackup`
  - Scanned serial numbers: `SerialNumberText`
  - App lock timing: `AppLock`, `AppLockTimeout`
  - Grouping: `RoomGroup`
  - Name matching: `NameMatching`
  - CSV: `CSVFormat`, `CSVRecordParser`
  - PDF layout and paper size: `PDFPageLayout`
  - Print choices: `ItemPrintJob`, `PrintShortcut`
  - Report key figures: `ReportSummary`
  - Card text: `InventoryItemPresentation`
  - Themes: `ThemeManager`
  - Thumbnails: `ThumbnailCache`
  - Widget summary: `WidgetSnapshot`, `WidgetSnapshotStore`
  - Suggestions: `ItemSuggester`
  - Siri answers: `IntentListText`

## Project Structure

```
InventoryV3/
├── Models/                 InventoryItem, ItemAttachment, Room, Brand, ItemCategory, Owner, NameMatching
├── Views/
│   ├── Inventory/          Grid, cards, rows, filters, detail and edit views, attachments, scanning
│   ├── Manage/             Rooms, Brands, Categories, Owners
│   ├── Reports/            Inventory, warranty, statistics, completeness and damage claim reports
│   ├── Printing/           Item data sheets and printing of receipts and photos
│   ├── Export/             CSV import and export, backup and restore
│   ├── Settings/           Settings tab, ThemeManager, themes and appearance
│   ├── AppLock/            Face ID / Touch ID lock
│   ├── About/              About page (opened from Settings)
│   └── Launch/             Animated splash screen
├── Intents/                App Intents, entities and App Shortcuts for Siri and Shortcuts
├── Helpers/                Images, thumbnail cache, reminders, storage, sample data, camera, symbol picker,
│                           undo, widget updates
└── Assets.xcassets/Themes  Theme colors (light, dark, increased contrast)
InventoryWidget/            Widget extension (WidgetKit)
Shared/                     Widget summary shared by the app and the widget
InventoryV3Tests/           Swift Testing unit tests
docs/                       GitHub Pages website and support pages, in English and German
```

## Building and Testing

1. Open `InventoryV3.xcodeproj` and select the **InventoryV3** scheme.
2. To run on a device, set your team under **Signing & Capabilities**. The iCloud container is
   `iCloud.de.marcus-deuss.InventoryV3`.
3. Run the tests with ⌘U, or from the command line:

```sh
xcodebuild test -project InventoryV3.xcodeproj -scheme InventoryV3 \
  -destination 'platform=iOS Simulator,name=iPhone 17'
```

The project uses SwiftLint with default rules. `swiftlint lint` should report no issues.

### Screenshot mode

For App Store screenshots, launch a debug build with the argument `-ScreenshotMode`. The app then
keeps its data in memory only, without iCloud, fills it with the sample household and skips the
splash screen, Spotlight indexing and reminders. Your own data is not touched. Add
`-AppleLanguages "(de)" -AppleLocale de_DE` for German. Release builds ignore the argument.

```sh
xcrun simctl launch booted de.marcus-deuss.InventoryV3 -ScreenshotMode \
  -AppleLanguages "(en)" -AppleLocale en_US
```

## Data Model

```
InventoryItem
 ├── name, price (per piece), quantity, serialNumber, remark, dateAdded
 ├── purchaseDate, warranty (months)
 ├── lentTo, lentDate, returnDate
 ├── disposalKind, disposalDate, salePrice
 ├── imageData (JPEG, max 800 px)
 ├── pdfData
 ├── attachments → [ItemAttachment]  (cascade delete)
 ├── room       → Room
 ├── brand      → Brand
 ├── category   → ItemCategory
 └── owner      → Owner

ItemAttachment — kind (photo or document), title, data, dateAdded, sortIndex
Room           — name, sfSymbol, symbolColor, photoData
Brand          — name, sfSymbol, symbolColor
ItemCategory   — name, sfSymbol, symbolColor
Owner          — name, imageData
```

All relationships are optional, as CloudKit requires. Rooms, brands, categories and owners use
`deleteRule: .nullify`; attachments are deleted with their item.

## Privacy

The app has no analytics, no tracking, no ads and no servers of its own. Your data stays on your
devices and in your private iCloud database. See the [Privacy Policy](PRIVACY.md)
([Deutsch](PRIVACY-de.md)).

## License

Copyright © 2026 Marcus Deuß. Licensed under the [Apache License, Version 2.0](LICENSE).
