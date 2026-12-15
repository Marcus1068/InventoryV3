//
//  SymbolCatalog+Entries.swift
//  InventoryV3
//
//  Created by Marcus Deuß on 15.12.26.
//
// Copyright 2026 Marcus Deuß
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

import Foundation

nonisolated extension SymbolCatalog {
    /// The symbols of each group. Symbols newer than iOS 26.2 name their release with `since`;
    /// a test checks that against the system's list.
    static let entries: [SymbolGroup: [SymbolEntry]] = [
        .general: [
            .init("square.grid.2x2", "Allgemein Raster"), .init("tag", "Etikett Marke label"),
            .init("tag.fill", "Etikett Marke"), .init("applelogo", "Apple"), .init("star", "Stern Favorit"),
            .init("star.fill", "Stern"), .init("heart", "Herz"), .init("heart.fill", "Herz"),
            .init("bookmark", "Lesezeichen"), .init("flag", "Fahne"), .init("bolt", "Blitz Strom"),
            .init("sparkles", "Glitzer neu"), .init("circle.grid.3x3", "Raster Punkte"),
            .init("square.stack.3d.up", "Stapel"), .init("seal", "Siegel"), .init("checkmark.seal", "geprüft Siegel"),
            .init("globe", "Welt international"), .init("building.2", "Firma Unternehmen company"),
            .init("storefront", "Laden Geschäft shop store"), .init("cart", "Einkaufswagen kaufen"),
            .init("bag", "Tasche Einkauf"), .init("basket", "Korb"), .init("shippingbox", "Paket Karton"),
            .init("archivebox", "Archiv Kiste"), .init("questionmark.square", "unbekannt"),
            .init("building.classical.columns", "Institution Behörde", since: .v27)
        ],
        .rooms: [
            .init("house", "Haus Wohnung home"), .init("house.fill", "Haus"),
            .init("house.lodge", "Hütte Ferienhaus cabin"), .init("building.2", "Wohnblock"),
            .init("sofa", "Wohnzimmer living room"), .init("tv", "Wohnzimmer Fernsehen"),
            .init("bed.double", "Schlafzimmer bedroom"), .init("bed.double.fill", "Schlafzimmer"),
            .init("fork.knife", "Küche Esszimmer kitchen dining"), .init("frying.pan", "Küche kitchen"),
            .init("bathtub", "Bad Badezimmer bathroom"), .init("shower", "Dusche Bad"),
            .init("toilet", "WC Toilette Gäste-WC"), .init("washer", "Waschküche Hauswirtschaftsraum laundry"),
            .init("studentdesk", "Arbeitszimmer Büro office"), .init("desktopcomputer", "Büro Arbeitszimmer office"),
            .init("teddybear", "Kinderzimmer kids room nursery"),
            .init("door.left.hand.closed", "Flur Diele Eingang hallway"),
            .init("stairs", "Treppe Keller Dachboden basement attic"), .init("door.garage.closed", "Garage"),
            .init("car", "Garage Carport"), .init("archivebox", "Abstellraum Lager storage"),
            .init("shippingbox", "Keller Lager Dachboden"), .init("tree", "Garten garden"),
            .init("leaf", "Garten Balkon"), .init("sun.max", "Terrasse Balkon Wintergarten patio"),
            .init("tent", "Gartenhaus Schuppen shed"), .init("dumbbell", "Fitnessraum gym"),
            .init("gamecontroller", "Spielzimmer game room"), .init("books.vertical", "Bibliothek library"),
            .init("wineglass", "Bar Weinkeller wine cellar"),
            .init("building.classical.columns", "Museum Halle Säulen", since: .v27),
            .init("homeview.wall.mounted", "Flur Smart Home Wand", since: .v27x3)
        ],
        .furniture: [
            .init("sofa", "Sofa Couch"), .init("sofa.fill", "Sofa Couch"), .init("chair", "Stuhl"),
            .init("chair.lounge", "Sessel Liegestuhl"), .init("table.furniture", "Tisch"),
            .init("cabinet", "Schrank"), .init("cabinet.fill", "Schrank"), .init("bed.double", "Bett"),
            .init("bed.double.fill", "Bett"), .init("lamp.table", "Tischlampe Lampe"),
            .init("lamp.floor", "Stehlampe Lampe"), .init("lamp.desk", "Schreibtischlampe"),
            .init("lamp.ceiling", "Deckenlampe Leuchte"), .init("chandelier", "Kronleuchter Lüster"),
            .init("lightbulb", "Glühbirne Licht"), .init("lightbulb.fill", "Glühbirne Licht"),
            .init("fan.ceiling", "Deckenventilator"), .init("photo.artframe", "Bild Gemälde Rahmen picture"),
            .init("clock", "Uhr Wanduhr"), .init("alarm", "Wecker"),
            .init("blinds.vertical.closed", "Jalousie Rollo"), .init("curtains.closed", "Vorhang Gardine"),
            .init("window.vertical.closed", "Fenster"), .init("spigot", "Wasserhahn"),
            .init("light.tube.rays", "Leuchtstoffröhre Neonröhre Licht", since: .v27),
            .init("ring.light", "Ringlicht Lampe", since: .v27)
        ],
        .kitchen: [
            .init("refrigerator", "Kühlschrank fridge"), .init("refrigerator.fill", "Kühlschrank"),
            .init("oven", "Backofen Herd"), .init("oven.fill", "Backofen"), .init("stove", "Herd Kochfeld"),
            .init("cooktop", "Kochfeld Ceranfeld"), .init("microwave", "Mikrowelle"),
            .init("dishwasher", "Geschirrspüler Spülmaschine"), .init("washer", "Waschmaschine"),
            .init("washer.fill", "Waschmaschine"), .init("dryer", "Trockner Wäschetrockner"),
            .init("dryer.fill", "Trockner"), .init("sink", "Spüle Waschbecken"), .init("frying.pan", "Pfanne Kochen"),
            .init("fork.knife.circle", "Essen Besteck"), .init("fork.knife", "Besteck Geschirr"),
            .init("cup.and.saucer", "Tasse Kaffee Kaffeemaschine coffee"), .init("mug", "Becher Tasse"),
            .init("wineglass", "Weinglas Gläser"), .init("waterbottle", "Flasche Trinkflasche"),
            .init("takeoutbag.and.cup.and.straw", "Essen Imbiss"), .init("birthday.cake", "Kuchen Backen"),
            .init("carrot", "Gemüse Lebensmittel"),
            .init("thermometer.snowflake", "Gefrierschrank Kühltruhe freezer"), .init("flame", "Gas Kamin Grill"),
            .init("flame.fill", "Kamin Ofen fireplace"), .init("fan", "Ventilator"),
            .init("air.conditioner.horizontal", "Klimaanlage"), .init("air.purifier", "Luftreiniger"),
            .init("humidifier", "Luftbefeuchter"), .init("dehumidifier", "Luftentfeuchter"),
            .init("heater.vertical", "Heizung Heizlüfter"), .init("wind", "Lüftung Föhn"),
            .init("trash", "Mülleimer Abfall"), .init("powerplug", "Steckdose Strom"),
            .init("bubbles.and.sparkles", "Putzen Reinigung cleaning"),
            .init("pizza.slice", "Pizza Essen", since: .v27),
            .init("vent.airflow.oscillating", "Lüftung Ventilator Klima", since: .v27),
            .init("vent.airflow.diffused", "Lüftung Luftauslass", since: .v27)
        ],
        .electronics: [
            .init("tv", "Fernseher TV"), .init("tv.fill", "Fernseher"), .init("display", "Bildschirm Monitor"),
            .init("desktopcomputer", "Computer PC iMac"), .init("laptopcomputer", "Laptop Notebook MacBook"),
            .init("pc", "PC Computer"), .init("macmini", "Mac mini"), .init("keyboard", "Tastatur"),
            .init("computermouse", "Maus"), .init("printer", "Drucker"), .init("printer.fill", "Drucker"),
            .init("scanner", "Scanner"), .init("iphone", "Handy Smartphone Telefon"), .init("ipad", "Tablet"),
            .init("applewatch", "Uhr Smartwatch"), .init("airpods", "Kopfhörer Ohrhörer"),
            .init("airpodspro", "Kopfhörer"), .init("headphones", "Kopfhörer"), .init("homepod", "Lautsprecher"),
            .init("homepod.mini", "Lautsprecher"), .init("hifispeaker", "Lautsprecher Boxen"),
            .init("hifispeaker.2", "Lautsprecher Stereo"), .init("appletv", "TV-Box Streaming"),
            .init("wifi.router", "Router WLAN"), .init("externaldrive", "Festplatte"),
            .init("internaldrive", "Festplatte SSD"), .init("cpu", "Prozessor Elektronik"),
            .init("memorychip", "Speicher Chip"), .init("cable.connector", "Kabel"),
            .init("battery.100", "Akku Batterie"), .init("server.rack", "Server NAS"),
            .init("antenna.radiowaves.left.and.right", "Antenne Funk"), .init("phone", "Telefon"),
            .init("gear.circle.fill", "Technik Zubehör"),
            .init("airpods.pro.gen3", "Kopfhörer Ohrhörer AirPods Pro", since: .v27),
            .init("airpods.pro.gen3.chargingcase.wireless", "Ladecase Kopfhörer", since: .v27),
            .init("beats.studio.pro", "Kopfhörer Beats", since: .v27x2),
            .init("iphone.duo", "Handy Smartphone faltbar", since: .v27x2),
            .init("iphone.duo.case", "Hülle Handyhülle", since: .v27x2),
            .init("homeview", "Smart Home Display Steuerung", since: .v27x3),
            .init("laptopcomputer.display.clean", "Laptop Notebook", since: .v27)
        ],
        .media: [
            .init("camera", "Kamera Fotoapparat"), .init("camera.fill", "Kamera"), .init("video", "Videokamera"),
            .init("film", "Film Kino"), .init("photo", "Foto Bild"), .init("photo.on.rectangle", "Fotos Bilder"),
            .init("music.note", "Musik"), .init("music.note.list", "Musik Playlist"),
            .init("music.mic", "Mikrofon Karaoke"), .init("guitars", "Gitarre Instrument"),
            .init("pianokeys", "Klavier Piano Keyboard"), .init("radio", "Radio"),
            .init("opticaldisc", "CD DVD Blu-ray Schallplatte"), .init("tv.and.mediabox", "Heimkino"),
            .init("videoprojector", "Beamer Projektor"), .init("speaker.wave.3", "Lautsprecher Ton"),
            .init("mic", "Mikrofon"), .init("book", "Buch"), .init("book.closed", "Buch"),
            .init("books.vertical", "Bücher Regal"), .init("newspaper", "Zeitung"),
            .init("magazine", "Zeitschrift Magazin"),
            .init("camera.aperture.open", "Kamera Objektiv Blende", since: .v27x2),
            .init("microphone.dynamic.on.stand", "Mikrofon Stativ Podcast", since: .v27),
            .init("ring.light", "Ringlicht Streaming", since: .v27)
        ],
        .hobby: [
            .init("gamecontroller", "Spielkonsole Controller"), .init("gamecontroller.fill", "Spielkonsole"),
            .init("puzzlepiece", "Puzzle Spiel"), .init("dice", "Würfel Brettspiel"),
            .init("suit.club", "Karten Kartenspiel"), .init("paintpalette", "Malen Farbe Kunst"),
            .init("paintbrush", "Pinsel Malen"), .init("paintbrush.pointed", "Pinsel"),
            .init("pencil.and.ruler", "Zeichnen Basteln"), .init("scissors", "Schere Basteln Nähen"),
            .init("theatermasks", "Theater Kostüm"), .init("party.popper", "Party Feier"),
            .init("balloon", "Ballon Party"), .init("gift", "Geschenk"), .init("binoculars", "Fernglas"),
            .init("globe.europe.africa", "Globus Reisen"), .init("map", "Karte Reisen"),
            .init("trophy", "Pokal Sammlung"), .init("medal", "Medaille"), .init("wand.and.stars", "Zauberstab Deko"),
            .init("sun.max.fill", "Sonne Deko"), .init("sunrise.fill", "Sonnenaufgang"),
            .init("leaf.fill", "Pflanze Blatt"),
            .init("ticket.perforated", "Ticket Eintrittskarte Konzert", since: .v27x2),
            .init("airplane.ticket.perforated", "Flugticket Reise", since: .v27x2),
            .init("cube.badge.paintbrush", "Modellbau 3D-Druck", since: .v27)
        ],
        .sports: [
            .init("figure.run", "Laufen Joggen"), .init("figure.walk", "Gehen Wandern"),
            .init("figure.hiking", "Wandern"), .init("bicycle", "Fahrrad Rad"),
            .init("figure.outdoor.cycle", "Radfahren"), .init("dumbbell", "Hantel Fitness"),
            .init("figure.strengthtraining.traditional", "Krafttraining"), .init("figure.yoga", "Yoga"),
            .init("tennis.racket", "Tennis Schläger"), .init("tennisball", "Tennis"), .init("soccerball", "Fußball"),
            .init("basketball", "Basketball"), .init("volleyball", "Volleyball"), .init("football", "Football Rugby"),
            .init("baseball", "Baseball"), .init("figure.golf", "Golf"),
            .init("figure.skiing.downhill", "Ski Skifahren"), .init("figure.snowboarding", "Snowboard"),
            .init("figure.pool.swim", "Schwimmen"), .init("figure.surfing", "Surfen"),
            .init("figure.climbing", "Klettern"), .init("skateboard", "Skateboard"), .init("sailboat", "Segeln Boot"),
            .init("fish", "Angeln"), .init("tent", "Zelt Camping"), .init("backpack", "Rucksack"),
            .init("mountain.2", "Berge"),
            .init("barbell", "Langhantel Gewichte", since: .v27x3),
            .init("dumbbell.adjustable", "Kurzhantel verstellbar", since: .v27x3),
            .init("kettlebell", "Kettlebell Kugelhantel", since: .v27x3),
            .init("squat.rack", "Kniebeugenständer Rack", since: .v27x3),
            .init("pullup.bar", "Klimmzugstange", since: .v27x3),
            .init("resistance.band", "Fitnessband Widerstandsband", since: .v27x3),
            .init("plyometric.box", "Sprungbox Fitness", since: .v27x3),
            .init("utility.bench.angled", "Hantelbank Trainingsbank", since: .v27x3),
            .init("cable.pulley.machine", "Kabelzug Fitnessgerät", since: .v27x3),
            .init("lat.pulldown.machine", "Latzug Fitnessgerät", since: .v27x3),
            .init("suspension.trainer", "Schlingentrainer", since: .v27x3),
            .init("curl.bar", "SZ-Stange Curlhantel", since: .v27x3),
            .init("shoe.running.and.shadow.fill", "Laufschuh Joggen", since: .v27)
        ],
        .clothing: [
            .init("tshirt", "T-Shirt Kleidung"), .init("tshirt.fill", "Kleidung"), .init("jacket", "Jacke"),
            .init("coat", "Mantel"), .init("shoe", "Schuh"), .init("shoe.2", "Schuhe"),
            .init("hat.cap", "Mütze Kappe"), .init("hat.widebrim", "Hut"), .init("eyeglasses", "Brille"),
            .init("sunglasses", "Sonnenbrille"), .init("handbag", "Handtasche"), .init("bag", "Tasche"),
            .init("backpack", "Rucksack"), .init("suitcase", "Koffer"), .init("suitcase.rolling", "Rollkoffer Reise"),
            .init("briefcase", "Aktentasche"), .init("watch.analog", "Armbanduhr Uhr"),
            .init("crown", "Krone Schmuck"), .init("comb", "Kamm Frisieren"), .init("mustache", "Rasierer Bart"),
            .init("shoe.running.and.shadow.fill", "Laufschuh Sneaker", since: .v27)
        ],
        .tools: [
            .init("hammer", "Hammer"), .init("hammer.fill", "Hammer"), .init("wrench", "Schraubenschlüssel"),
            .init("wrench.adjustable", "Rollgabelschlüssel"), .init("wrench.and.screwdriver", "Werkzeug"),
            .init("wrench.and.screwdriver.fill", "Werkzeug"), .init("screwdriver", "Schraubenzieher"),
            .init("level", "Wasserwaage"), .init("ruler", "Lineal Zollstock"),
            .init("paintbrush", "Pinsel Streichen"), .init("paintbrush.fill", "Farbe Streichen Renovieren"),
            .init("scissors", "Schere"), .init("flashlight.on.fill", "Taschenlampe"), .init("bolt", "Strom Elektrik"),
            .init("powercord", "Kabel Verlängerung"), .init("cone", "Baustelle"), .init("leaf", "Garten Pflanze"),
            .init("tree", "Baum Garten"), .init("camera.macro", "Blume Pflanze"),
            .init("sprinkler.and.droplets", "Rasensprenger Bewässerung"), .init("drop", "Wasser"),
            .init("carrot", "Gemüsegarten"), .init("circle.dotted.circle", "Sonstiges Werkzeug"),
            .init("windsock", "Windsack Wetter Garten", since: .v27x2),
            .init("light.tube.rays", "Leuchtstoffröhre Werkstatt", since: .v27)
        ],
        .vehicles: [
            .init("car", "Auto PKW"), .init("car.fill", "Auto"), .init("car.side", "Auto"),
            .init("suv.side", "SUV Geländewagen"), .init("truck.box", "Lkw Transporter"),
            .init("bus", "Bus Wohnmobil"), .init("bicycle", "Fahrrad"), .init("scooter", "Roller E-Scooter"),
            .init("motorcycle", "Motorrad"), .init("stroller", "Kinderwagen"), .init("sailboat", "Boot Segelboot"),
            .init("ferry", "Schiff Fähre"), .init("airplane", "Flugzeug"), .init("fuelpump", "Tankstelle Benzin"),
            .init("ev.charger", "Ladestation Wallbox"), .init("steeringwheel", "Lenkrad"), .init("tire", "Reifen"),
            .init("figure.roll", "Rollstuhl"),
            .init("ev.charging.plug", "Ladekabel E-Auto Stecker", since: .v27x2),
            .init("fuelpump.nozzle.and.drop", "Zapfpistole Tanken", since: .v27),
            .init("motor.electric.vehicle", "E-Motor Elektroauto", since: .v27),
            .init("car.card", "Fahrzeugschein Autoschlüssel", since: .v27)
        ],
        .valuables: [
            .init("doc", "Dokument"), .init("doc.text", "Dokument Vertrag"), .init("folder", "Ordner"),
            .init("tray.full", "Ablage"), .init("signature", "Unterschrift Vertrag"),
            .init("creditcard", "Kreditkarte Karte"), .init("banknote", "Geld Bargeld"),
            .init("eurosign.circle", "Euro Geld"), .init("dollarsign.circle", "Dollar Geld"),
            .init("lock", "Schloss Tresor"), .init("lock.shield", "Sicherheit"), .init("key", "Schlüssel"),
            .init("building.columns", "Bank Museum"), .init("umbrella", "Versicherung Schirm"),
            .init("diamond", "Diamant Schmuck"), .init("crown", "Krone Wertsache"), .init("medal", "Orden Medaille"),
            .init("envelope", "Brief Post"), .init("gift", "Geschenk"), .init("briefcase", "Aktenkoffer"),
            .init("eurosign.building.classical", "Bank Euro Konto", since: .v27),
            .init("dollarsign.building.classical", "Bank Dollar Konto", since: .v27),
            .init("ticket.perforated", "Gutschein Ticket", since: .v27x2),
            .init("creditcard.badge.plus", "Karte neue Kreditkarte", since: .v27)
        ],
        .health: [
            .init("cross.case", "Erste Hilfe Verbandskasten"), .init("pills", "Medikamente Tabletten"),
            .init("stethoscope", "Arzt Stethoskop"), .init("bandage", "Pflaster Verband"),
            .init("heart.text.square", "Gesundheit"), .init("medical.thermometer", "Fieberthermometer"),
            .init("facemask", "Maske"), .init("eye", "Auge Sehen"), .init("ear", "Hörgerät Ohr"),
            .init("figure.mind.and.body", "Wellness Massage"), .init("scalemass", "Waage"),
            .init("comb", "Kamm Haare"), .init("drop", "Pflege Lotion")
        ],
        .animals: [
            .init("pawprint", "Haustier Pfote"), .init("dog", "Hund"), .init("cat", "Katze"), .init("bird", "Vogel"),
            .init("fish", "Fisch Aquarium"), .init("hare", "Hase Kaninchen"), .init("tortoise", "Schildkröte"),
            .init("lizard", "Echse Terrarium"), .init("ladybug", "Marienkäfer"),
            .init("teddybear", "Teddy Kuscheltier Spielzeug"), .init("stroller", "Kinderwagen Baby"),
            .init("figure.2.and.child.holdinghands", "Familie Kinder"), .init("figure.child", "Kind"),
            .init("balloon.2", "Luftballons Kindergeburtstag"), .init("birthday.cake", "Geburtstag"),
            .init("figure.teen", "Jugendlicher Teenager Kind", since: .v27)
        ]
    ]
}
