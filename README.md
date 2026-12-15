# Inventory App (InventoryV3)

A personal home inventory app for iPhone, iPad and Mac, built with SwiftUI, SwiftData and CloudKit.
Record what you own, room by room, with photos, prices, warranties and receipts. Everything is
stored in your own iCloud account.

**[Website](https://marcus1068.github.io/InventoryV3/)** · **[Privacy Policy](PRIVACY.md)** · **[License](LICENSE)**

<p>
  <img src="docs/images/inventory-light.jpg" width="240" alt="Inventory grid in light mode">
  <img src="docs/images/inventory-dark.jpg" width="240" alt="Inventory grid in dark mode">
  <img src="docs/images/accessibility.jpg" width="240" alt="Inventory at the largest accessibility text size">
</p>

## Features

### Inventory
- **Photo cards.** Items are grouped by room under pinned section headers. Each card shows the photo,
  name, brand · category, price, and badges for active warranty and attached document.
- **Colored placeholders.** Items without a photo get their category's symbol on a stable,
  per-category color.
- **Search and filters.** Full-text search, room and owner filter chips, and a live item count with
  the total value of all visible items.
- **Status.** Mark an item as sold (with sale price), disposed of or given away. It leaves the totals
  and reports but stays visible under the Gone filter.
- **Lent out.** Note who borrowed an item, since when and when it is due back. Lent items get a badge
  and their own filter.
- **Context menu.** Edit, duplicate or delete an item. Deleting asks for confirmation first.
- **Item details.** Name, price, serial number, purchase date, warranty, remarks, photo and a PDF document such as a
  receipt, with a preview of its first page.
- **Fast scrolling.** Photos are downsampled once in the background and kept in a memory-bounded
  thumbnail cache.

### iPad and Mac
- **Sidebar.** Rooms, collections and reports in a sidebar, with item counts per room.
- **Table and inspector.** A sortable table as an alternative to the cards. Choose its columns under
  View > Columns, and see the selected item in an inspector next to it.
- **Menus and keyboard shortcuts.** Add, edit, duplicate, print and find items, import and export CSV,
  switch views, show the inspector and open the report from the menu bar or the keyboard. ⌘P prints
  the selected item's data sheet, or opens the inventory report when nothing is selected.
- **Windows.** Open any item in a window of its own; on the Mac, double-click it. Settings and About
  open in windows of their own on the Mac. Windows can be resized freely, the main window remembers
  its size and position, and the sidebar keeps the width you drag it to.
- **Drag and drop.** Drag an item onto a room in the sidebar to move it there.
- **Status bar.** On the Mac, the item count and total value are shown at the bottom of the window.

### Organize
- **Manage.** Create, rename and delete rooms (with photos), brands, categories and owners. Names are
  checked for duplicates, ignoring case and surrounding spaces.
- **Inline creation.** Add new entries straight from the item form.

### Reports and data exchange
- **PDF report.** A printable inventory report with photos, prices, warranty status, and your name
  and address. Limit it to rooms, owners or categories, group it by room, category, owner or brand,
  and append the receipts. Share it or print it directly.
- **Print an item.** Print a one-page data sheet with an item's photo and every detail, optionally
  followed by its receipt, or print the stored receipt or photo on its own. From the item details,
  the context menu or, on the Mac, the Item menu.
- **Paper size.** Reports and data sheets print on US Letter in the US, Canada and other Letter
  countries, and on A4 everywhere else.
- **Warranty report.** Warranties that end soon, are still running or have ended.
- **Statistics.** Total and average value, value by room, category, owner or brand, the most valuable
  items and purchases per year, with charts. Compares the inventory value with your sum insured and
  warns when you are close to it or underinsured.
- **Completeness.** Items that still miss a photo, price, serial number, purchase date or receipt.
- **Damage claim.** Describe a loss, pick the affected items and get a PDF with a large photo and all
  details of each item, plus the receipts, for your insurance.
- **CSV export and import.** Round-trips all fields, including multi-line remarks, and matches existing
  rooms, brands, categories and owners case-insensitively.

### Settings and themes
- **Themes.** Standard, Ocean, Forest, Sunset and Graphite. Each theme sets the accent color, screen
  backgrounds and card surfaces.
- **Contrast.** Every theme color has light, dark and Increase Contrast variants. Accents meet 4.5:1
  contrast, or 7:1 with Increase Contrast, as in Apple's Human Interface Guidelines.
- **Appearance.** Follow the system, or always use light or dark.
- **Profile.** Your name and address for PDF reports, and your sum insured.
- **Reminders.** Local notifications a chosen number of days before a warranty ends, and on the day a
  lent item is due back. Tapping one opens the item.
- **Storage.** Shows how much space photos and documents take. Optimize Storage scales photos to 800
  pixels and stores scanned PDF documents at 150 dpi; documents with text stay as they are.
- **Data tools.** Load sample data, or delete all data.

### Platform
- **iCloud sync.** CloudKit keeps all devices up to date.
- **Spotlight.** Items can be found from the system search and open in the app.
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
- **Swift 6 concurrency.** Strict checking with `MainActor` default isolation. Image decoding runs
  `@concurrent` off the main actor.
- **Testable logic outside views.**
  - Filtering: `InventoryFilter`
  - Grouping: `RoomGroup`
  - Name matching: `NameMatching`
  - CSV: `CSVFormat`, `CSVRecordParser`
  - PDF layout and paper size: `PDFPageLayout`
  - Print choices: `ItemPrintJob`
  - Card text: `InventoryItemPresentation`
  - Themes: `ThemeManager`
  - Thumbnails: `ThumbnailCache`

## Project Structure

```
InventoryV3/
├── Models/                 InventoryItem, Room, Brand, ItemCategory, Owner, NameMatching
├── Views/
│   ├── Inventory/          Grid, cards, rows, filters, detail and edit views
│   ├── Manage/             Rooms, Brands, Categories, Owners
│   ├── Reports/            Inventory, warranty, statistics, completeness and damage claim reports
│   ├── Printing/           Item data sheets and printing of receipts and photos
│   ├── Export/             CSV import and export
│   ├── Settings/           Settings tab, ThemeManager, themes and appearance
│   ├── About/              About page (opened from Settings)
│   └── Launch/             Animated splash screen
├── Helpers/                Images, thumbnail cache, reminders, storage, sample data, camera, symbol picker
└── Assets.xcassets/Themes  Theme colors (light, dark, increased contrast)
InventoryV3Tests/           Swift Testing unit tests
docs/                       GitHub Pages website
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

## Data Model

```
InventoryItem
 ├── name, price, serialNumber, purchaseDate, warranty (months), remark, dateAdded
 ├── lentTo, lentDate, returnDate
 ├── disposalKind, disposalDate, salePrice
 ├── imageData (JPEG, max 800 px)
 ├── pdfData
 ├── room       → Room
 ├── brand      → Brand
 ├── category   → ItemCategory
 └── owner      → Owner

Room         — name, sfSymbol, photoData
Brand        — name, sfSymbol
ItemCategory — name, sfSymbol
Owner        — name, imageData
```

All relationships are optional and use `deleteRule: .nullify`, as CloudKit requires.

## Privacy

The app has no analytics, no tracking, no ads and no servers of its own. Your data stays on your
devices and in your private iCloud database. See the [Privacy Policy](PRIVACY.md).

## License

Copyright © 2026 Marcus Deuß. Licensed under the [Apache License, Version 2.0](LICENSE).
