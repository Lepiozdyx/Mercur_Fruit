import Foundation

struct GameData {

    static func items(for category: GameCategory) -> [GameItem] {
        switch category {
        case .fruits:      return fruits
        case .vegetables:  return vegetables
        case .berries:     return berries
        }
    }

    static let fruits: [GameItem] = [
        GameItem(name: "Apple",        imageName: "fruit_apple"),
        GameItem(name: "Apricot",      imageName: "fruit_apricot"),
        GameItem(name: "Avocado",      imageName: "fruit_avocado"),
        GameItem(name: "Banana",       imageName: "fruit_banana"),
        GameItem(name: "Cantaloupe",   imageName: "fruit_cantaloupe"),
        GameItem(name: "Cherries",     imageName: "fruit_cherries"),
        GameItem(name: "Coconut",      imageName: "fruit_coconat"),
        GameItem(name: "Dragon Fruit", imageName: "fruit_dragonFruit"),
        GameItem(name: "Fig",          imageName: "fruit_fig"),
        GameItem(name: "Grapes",       imageName: "fruit_grapes"),
        GameItem(name: "Guava",        imageName: "fruit_guava"),
        GameItem(name: "Kiwi",         imageName: "fruit_kiwi"),
        GameItem(name: "Lemon",        imageName: "fruit_lemon"),
        GameItem(name: "Lychee",       imageName: "fruit_lychee"),
        GameItem(name: "Mango",        imageName: "fruit_mango"),
        GameItem(name: "Melon",        imageName: "fruit_melon"),
        GameItem(name: "Nectarine",    imageName: "fruit_nectarine"),
        GameItem(name: "Papaya",       imageName: "fruit_papaya"),
        GameItem(name: "Peach",        imageName: "fruit_peach"),
        GameItem(name: "Pear",         imageName: "fruit_pear"),
        GameItem(name: "Persimmon",    imageName: "fruit_persimmon"),
        GameItem(name: "Plum",         imageName: "fruit_plum"),
        GameItem(name: "Pomegranate",  imageName: "fruit_pomegranate"),
        GameItem(name: "Tangerine",    imageName: "fruit_tangerine"),
        GameItem(name: "Watermelon",   imageName: "fruit_watermelon"),
    ]

    static let vegetables: [GameItem] = [
        GameItem(name: "Artichoke",        imageName: "vege_artichoke"),
        GameItem(name: "Asparagus",        imageName: "vege_asparagus"),
        GameItem(name: "Beetroot",         imageName: "vege_beetroot"),
        GameItem(name: "Bell Pepper",      imageName: "vege_bellPepper"),
        GameItem(name: "Broccoli",         imageName: "vege_broccoli"),
        GameItem(name: "Brussels Sprouts", imageName: "vege_brusselsSprouts"),
        GameItem(name: "Carrot",           imageName: "vege_carrot"),
        GameItem(name: "Cauliflower",      imageName: "vege_cauliflower"),
        GameItem(name: "Corn",             imageName: "vege_corn"),
        GameItem(name: "Cucumber",         imageName: "vege_cucumber"),
        GameItem(name: "Eggplant",         imageName: "vege_eggplant"),
        GameItem(name: "Green Beans",      imageName: "vege_greenBeans"),
        GameItem(name: "Kale",             imageName: "vege_kale"),
        GameItem(name: "Mushroom",         imageName: "vege_mashroom"),
        GameItem(name: "Onion",            imageName: "vege_onion"),
        GameItem(name: "Parsnip",          imageName: "vege_parsnip"),
        GameItem(name: "Peas",             imageName: "vege_peas"),
        GameItem(name: "Potato",           imageName: "vege_potato"),
        GameItem(name: "Pumpkin",          imageName: "vege_pumpkin"),
        GameItem(name: "Radish",           imageName: "vege_radish"),
        GameItem(name: "Spinach",          imageName: "vege_spinach"),
        GameItem(name: "Sweet Potato",     imageName: "vege_sweetPotato"),
        GameItem(name: "Tomato",           imageName: "vege_tomato"),
        GameItem(name: "Turnip",           imageName: "vege_turnip"),
        GameItem(name: "Zucchini",         imageName: "vege_zucchini"),
    ]

    static let berries: [GameItem] = [
        GameItem(name: "Acai",          imageName: "berri_acai"),
        GameItem(name: "Barberry",      imageName: "berri_barberry"),
        GameItem(name: "Blackberry",    imageName: "berri_blackberry"),
        GameItem(name: "Blueberry",     imageName: "berri_blueberry"),
        GameItem(name: "Boysenberry",   imageName: "berri_boysenberry"),
        GameItem(name: "Chokeberry",    imageName: "berri_chokeberry"),
        GameItem(name: "Cloudberry",    imageName: "berri_cloudberry"),
        GameItem(name: "Cranberry",     imageName: "berri_cranberry"),
        GameItem(name: "Currant",       imageName: "berri_currant"),
        GameItem(name: "Dewberry",      imageName: "berri_dewberry"),
        GameItem(name: "Elderberry",    imageName: "berri_elderberry"),
        GameItem(name: "Goji Berry",    imageName: "berri_goji"),
        GameItem(name: "Gooseberry",    imageName: "berri_gooseberry"),
        GameItem(name: "Huckleberry",   imageName: "berri_huckleberry"),
        GameItem(name: "Juniper Berry", imageName: "berri_juniper"),
        GameItem(name: "Lingonberry",   imageName: "berri_lingonberry"),
        GameItem(name: "Loganberry",    imageName: "berri_loganberry"),
        GameItem(name: "Marionberry",   imageName: "berri_marionberry"),
        GameItem(name: "Mulberry",      imageName: "berri_mulberry"),
        GameItem(name: "Raspberry",     imageName: "berri_raspberry"),
        GameItem(name: "Salmonberry",   imageName: "berri_salmonberry"),
        GameItem(name: "Schisandra",    imageName: "berri_schisandra"),
        GameItem(name: "Sea Buckthorn", imageName: "berri_sea_buckthorn"),
        GameItem(name: "Serviceberry",  imageName: "berri_serviceberry"),
        GameItem(name: "Strawberry",    imageName: "berri_strawberry"),
    ]
}
