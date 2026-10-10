import Foundation

extension VerbParadigm {
    static let all: [VerbParadigm] = [
        // MARK: Class 1 – present 3rd sg. ends in -e
        VerbParadigm(
            infinitive: "nést", meaning: "to carry", group: "Class 1 (-e)",
            present: ["nesu", "neseš", "nese", "neseme", "nesete", "nesou"],
            pastParticiple: "nesl", imperative: "nes!",
            note: "Consonant-stem verbs: vést (vedu, vedl), číst (čtu, četl), jet (jedu, jel), růst (rostu, rostl)."
        ),
        VerbParadigm(
            infinitive: "brát", meaning: "to take", group: "Class 1 (-e)",
            present: ["beru", "bereš", "bere", "bereme", "berete", "berou"],
            pastParticiple: "bral", imperative: "ber!",
            note: "Infinitive in -át but present stem changes: prát (peru), hnát (ženu), zvát (zvu)."
        ),
        VerbParadigm(
            infinitive: "mazat", meaning: "to smear, to delete", group: "Class 1 (-e)",
            present: ["mažu (maži)", "mažeš", "maže", "mažeme", "mažete", "mažou (maží)"],
            pastParticiple: "mazal", imperative: "maž!",
            note: "Infinitive -at, but stem consonant softens in the present: psát → píšu, plakat → pláču, ukázat → ukážu, kázat → kážu."
        ),
        VerbParadigm(
            infinitive: "péct", meaning: "to bake", group: "Class 1 (-e)",
            present: ["peču", "pečeš", "peče", "pečeme", "pečete", "pečou"],
            pastParticiple: "pekl", imperative: "peč!",
            note: "Infinitive in -ct: říct (řeknu, řekl), moct (můžu/mohu, mohl), téct (teču, tekl), utéct (uteču, utekl)."
        ),
        VerbParadigm(
            infinitive: "umřít", meaning: "to die", group: "Class 1 (-e)",
            present: ["umřu", "umřeš", "umře", "umřeme", "umřete", "umřou"],
            pastParticiple: "umřel", imperative: "umři!",
            note: "Also: třít (třu), otevřít (otevřu, otevřel), zavřít (zavřu, zavřel)."
        ),

        // MARK: Class 2 – present ends in -ne
        VerbParadigm(
            infinitive: "tisknout", meaning: "to print, to press", group: "Class 2 (-ne)",
            present: ["tisknu", "tiskneš", "tiskne", "tiskneme", "tisknete", "tisknou"],
            pastParticiple: "tiskl", imperative: "tiskni!",
            note: "Verbs in -nout with a consonant before -n-: the past loses -nu-: sednout → sedl, zapomenout → zapomněl (irregular), táhnout → táhl."
        ),
        VerbParadigm(
            infinitive: "minout", meaning: "to pass, to miss", group: "Class 2 (-ne)",
            present: ["minu", "mineš", "mine", "mineme", "minete", "minou"],
            pastParticiple: "minul", imperative: "miň!",
            note: "Verbs in -nout with a vowel before -n-: the past keeps -nu-: plynout → plynul, vinout → vinul, hnout → hnul."
        ),
        VerbParadigm(
            infinitive: "začít", meaning: "to begin", group: "Class 2 (-ne)",
            present: ["začnu", "začneš", "začne", "začneme", "začnete", "začnou"],
            pastParticiple: "začal", imperative: "začni!",
            note: "Infinitive in -ít, present in -nu: vzít (vezmu, vzal), přijmout (přijmu, přijal), stát se (stanu se, stal se)."
        ),

        // MARK: Class 3 – present ends in -je
        VerbParadigm(
            infinitive: "krýt", meaning: "to cover", group: "Class 3 (-je)",
            present: ["kryju (kryji)", "kryješ", "kryje", "kryjeme", "kryjete", "kryjou (kryjí)"],
            pastParticiple: "kryl", imperative: "kryj!",
            note: "Monosyllabic verbs: pít (piju, pil), žít (žiju, žil), mýt (myju, myl), hrát (hraju, hrál), smát se (směju se, smál se). Forms in brackets are formal/written."
        ),
        VerbParadigm(
            infinitive: "kupovat", meaning: "to buy", group: "Class 3 (-je)",
            present: ["kupuju (kupuji)", "kupuješ", "kupuje", "kupujeme", "kupujete", "kupujou (kupují)"],
            pastParticiple: "kupoval", imperative: "kupuj!",
            note: "Huge, regular group: all verbs in -ovat. pracovat → pracuju, studovat → studuju, děkovat → děkuju, jmenovat se → jmenuju se."
        ),

        // MARK: Class 4 – present ends in -í
        VerbParadigm(
            infinitive: "prosit", meaning: "to ask, to beg", group: "Class 4 (-í)",
            present: ["prosím", "prosíš", "prosí", "prosíme", "prosíte", "prosí"],
            pastParticiple: "prosil", imperative: "pros!",
            note: "Infinitive -it: mluvit, vařit, učit se, myslet (myslím, myslel). 3rd plural = 3rd singular (prosí)."
        ),
        VerbParadigm(
            infinitive: "trpět", meaning: "to suffer", group: "Class 4 (-í)",
            present: ["trpím", "trpíš", "trpí", "trpíme", "trpíte", "trpí"],
            pastParticiple: "trpěl", imperative: "trp!",
            note: "Infinitive -ět/-et with 3rd pl. -í: vidět (vidím, viděl), sedět, ležet, slyšet, držet, bydlet (bydlím)."
        ),
        VerbParadigm(
            infinitive: "sázet", meaning: "to plant, to bet", group: "Class 4 (-í)",
            present: ["sázím", "sázíš", "sází", "sázíme", "sázíte", "sázejí (sází)"],
            pastParticiple: "sázel", imperative: "sázej!",
            note: "Infinitive -et/-ět with 3rd pl. -ejí: rozumět (rozumějí), umět (umějí), házet (házejí), vracet (vracejí). Colloquially the 3rd pl. is often just -í."
        ),

        // MARK: Class 5 – present ends in -á
        VerbParadigm(
            infinitive: "dělat", meaning: "to do, to make", group: "Class 5 (-á)",
            present: ["dělám", "děláš", "dělá", "děláme", "děláte", "dělají"],
            pastParticiple: "dělal", imperative: "dělej!",
            note: "The most regular class: most verbs in -at. znát, hledat, čekat, dávat, říkat, snídat, obědvat, poslouchat."
        ),

        // MARK: Irregular
        VerbParadigm(
            infinitive: "být", meaning: "to be", group: "Irregular",
            present: ["jsem", "jsi", "je", "jsme", "jste", "jsou"],
            pastParticiple: "byl", imperative: "buď!",
            note: "Negative 3rd sg. is není (not \"neje\"). Future: budu, budeš, bude, budeme, budete, budou."
        ),
        VerbParadigm(
            infinitive: "mít", meaning: "to have", group: "Irregular",
            present: ["mám", "máš", "má", "máme", "máte", "mají"],
            pastParticiple: "měl", imperative: "měj!",
            note: "Also used for obligation: Máš to udělat = You're supposed to do it. Past: měl / měla / měli."
        ),
        VerbParadigm(
            infinitive: "chtít", meaning: "to want", group: "Irregular",
            present: ["chci", "chceš", "chce", "chceme", "chcete", "chtějí"],
            pastParticiple: "chtěl", imperative: "chtěj!",
            note: "Polite request: Chtěl bych… / Chtěla bych… (I would like…)."
        ),
        VerbParadigm(
            infinitive: "jít", meaning: "to go (on foot)", group: "Irregular",
            present: ["jdu", "jdeš", "jde", "jdeme", "jdete", "jdou"],
            pastParticiple: "šel (šla, šli)", imperative: "jdi! / pojď!",
            note: "Future: půjdu, půjdeš, půjde… Compare jet (to go by vehicle): jedu, jel, future pojedu."
        ),
        VerbParadigm(
            infinitive: "jíst", meaning: "to eat", group: "Irregular",
            present: ["jím", "jíš", "jí", "jíme", "jíte", "jedí"],
            pastParticiple: "jedl", imperative: "jez!",
            note: "Perfective sníst: sním, sníš… snědl. Imperative jez! / jezte!"
        ),
        VerbParadigm(
            infinitive: "vědět", meaning: "to know (a fact)", group: "Irregular",
            present: ["vím", "víš", "ví", "víme", "víte", "vědí"],
            pastParticiple: "věděl", imperative: "věz!",
            note: "vědět = to know a fact (Vím, že…). znát = to know a person/place (Znám Prahu). umět = to know how (Umím plavat)."
        ),
    ]
}
