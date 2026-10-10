import Foundation

extension NounParadigm {
    static let all: [NounParadigm] = [
        // MARK: Masculine animate
        NounParadigm(
            word: "pán", meaning: "gentleman, master",
            gender: .masculineAnimate, pattern: "hard stem",
            singular: ["pán", "pána", "pánovi / pánu", "pána", "pane!", "pánovi / pánu", "pánem"],
            plural: ["páni / pánové", "pánů", "pánům", "pány", "páni! / pánové!", "pánech", "pány"],
            note: "Accusative = genitive in the singular (animate). Vocative -e softens the stem: bratr → bratře, kluk → kluku, Petr → Petře."
        ),
        NounParadigm(
            word: "muž", meaning: "man, husband",
            gender: .masculineAnimate, pattern: "soft stem",
            singular: ["muž", "muže", "muži / mužovi", "muže", "muži!", "muži / mužovi", "mužem"],
            plural: ["muži / mužové", "mužů", "mužům", "muže", "muži! / mužové!", "mužích", "muži"],
            note: "Stems ending in ž, š, č, ř, c, j, ď, ť, ň. Also: učitel, přítel (pl. přátelé), král."
        ),
        NounParadigm(
            word: "předseda", meaning: "chairman",
            gender: .masculineAnimate, pattern: "ends in -a",
            singular: ["předseda", "předsedy", "předsedovi", "předsedu", "předsedo!", "předsedovi", "předsedou"],
            plural: ["předsedové", "předsedů", "předsedům", "předsedy", "předsedové!", "předsedech", "předsedy"],
            note: "Looks feminine but is masculine: táta, kolega, Honza. Adjectives agree in masculine: náš táta."
        ),
        NounParadigm(
            word: "soudce", meaning: "judge",
            gender: .masculineAnimate, pattern: "ends in -e",
            singular: ["soudce", "soudce", "soudci / soudcovi", "soudce", "soudce!", "soudci / soudcovi", "soudcem"],
            plural: ["soudci / soudcové", "soudců", "soudcům", "soudce", "soudci! / soudcové!", "soudcích", "soudci"],
            note: "Mostly agent nouns in -ce: průvodce (guide), zástupce (deputy), vůdce (leader)."
        ),

        // MARK: Masculine inanimate
        NounParadigm(
            word: "hrad", meaning: "castle",
            gender: .masculineInanimate, pattern: "hard stem",
            singular: ["hrad", "hradu", "hradu", "hrad", "hrade!", "hradě / hradu", "hradem"],
            plural: ["hrady", "hradů", "hradům", "hrady", "hrady!", "hradech", "hrady"],
            note: "Accusative = nominative (inanimate). Some have gen. -a: les → lesa, sýr → sýra, chléb → chleba. Locative after k/g/h/ch takes -u: v parku, v Praze but na břehu."
        ),
        NounParadigm(
            word: "stroj", meaning: "machine",
            gender: .masculineInanimate, pattern: "soft stem",
            singular: ["stroj", "stroje", "stroji", "stroj", "stroji!", "stroji", "strojem"],
            plural: ["stroje", "strojů", "strojům", "stroje", "stroje!", "strojích", "stroji"],
            note: "Also: čaj, klíč, pokoj, počítač, nůž (gen. nože), déšť."
        ),

        // MARK: Feminine
        NounParadigm(
            word: "žena", meaning: "woman, wife",
            gender: .feminine, pattern: "ends in -a",
            singular: ["žena", "ženy", "ženě", "ženu", "ženo!", "ženě", "ženou"],
            plural: ["ženy", "žen", "ženám", "ženy", "ženy!", "ženách", "ženami"],
            note: "The most common feminine type. Dat./loc. -ě softens or changes the stem: Praha → Praze, matka → matce, kniha → knize, sestra → sestře. Gen. pl. has no ending (žen); a fleeting -e- may appear: sestra → sester."
        ),
        NounParadigm(
            word: "růže", meaning: "rose",
            gender: .feminine, pattern: "ends in -e",
            singular: ["růže", "růže", "růži", "růži", "růže!", "růži", "růží"],
            plural: ["růže", "růží", "růžím", "růže", "růže!", "růžích", "růžemi"],
            note: "Also: ulice, práce, země, sklenice, restaurace. Nouns in -ice have gen. pl. -ic: ulice → ulic."
        ),
        NounParadigm(
            word: "píseň", meaning: "song",
            gender: .feminine, pattern: "ends in a soft consonant",
            singular: ["píseň", "písně", "písni", "píseň", "písni!", "písni", "písní"],
            plural: ["písně", "písní", "písním", "písně", "písně!", "písních", "písněmi"],
            note: "Feminine nouns ending in a consonant with gen. -e: postel, tramvaj, kancelář, mrkev (gen. mrkve). Nom. = acc. in the singular."
        ),
        NounParadigm(
            word: "kost", meaning: "bone",
            gender: .feminine, pattern: "ends in a consonant, gen. -i",
            singular: ["kost", "kosti", "kosti", "kost", "kosti!", "kosti", "kostí"],
            plural: ["kosti", "kostí", "kostem", "kosti", "kosti!", "kostech", "kostmi"],
            note: "Also: věc, noc, radost, myš, sůl (gen. soli). Many -st nouns of feeling: bolest, možnost, vlastnost."
        ),

        // MARK: Neuter
        NounParadigm(
            word: "město", meaning: "town, city",
            gender: .neuter, pattern: "ends in -o",
            singular: ["město", "města", "městu", "město", "město!", "městě / městu", "městem"],
            plural: ["města", "měst", "městům", "města", "města!", "městech", "městy"],
            note: "Nom. = acc. always (neuter). Gen. pl. has no ending; a fleeting -e- may appear: okno → oken, jablko → jablek. Locative after k/g/h/ch takes -u: v Německu, na jablku."
        ),
        NounParadigm(
            word: "moře", meaning: "sea",
            gender: .neuter, pattern: "ends in -e",
            singular: ["moře", "moře", "moři", "moře", "moře!", "moři", "mořem"],
            plural: ["moře", "moří", "mořím", "moře", "moře!", "mořích", "moři"],
            note: "Also: pole (field), srdce (heart), letiště (airport), vejce (egg, gen. pl. vajec)."
        ),
        NounParadigm(
            word: "kuře", meaning: "chicken",
            gender: .neuter, pattern: "ends in -e, stem -et-/-at-",
            singular: ["kuře", "kuřete", "kuřeti", "kuře", "kuře!", "kuřeti", "kuřetem"],
            plural: ["kuřata", "kuřat", "kuřatům", "kuřata", "kuřata!", "kuřatech", "kuřaty"],
            note: "Young animals and a few others: dítě (child; pl. děti is feminine!), zvíře, štěně, rajče (tomato), koště."
        ),
        NounParadigm(
            word: "stavení", meaning: "building",
            gender: .neuter, pattern: "ends in -í",
            singular: ["stavení", "stavení", "stavení", "stavení", "stavení!", "stavení", "stavením"],
            plural: ["stavení", "stavení", "stavením", "stavení", "stavení!", "staveních", "staveními"],
            note: "Almost invariable. Includes all verbal nouns in -ní/-tí: nádraží, náměstí, čtení, pití, umění."
        ),
    ]
}
