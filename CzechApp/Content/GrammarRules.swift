import Foundation

extension GrammarRule {
    static let all: [GrammarRule] = [
        GrammarRule(
            title: "The seven cases",
            prompt: "What are the 7 cases and which question does each answer?",
            body: """
            **1. Nominativ** – kdo? co? – the subject. *Petr čte.*
            **2. Genitiv** – koho? čeho? – possession, "of", after most prepositions. *kniha Petra*
            **3. Dativ** – komu? čemu? – indirect object, "to/for". *Dám to Petrovi.*
            **4. Akuzativ** – koho? co? – direct object. *Vidím Petra.*
            **5. Vokativ** – oslovení – addressing someone. *Petře!*
            **6. Lokál** – o kom? o čem? – only after prepositions (v, na, o, při, po). *v Praze*
            **7. Instrumentál** – s kým? s čím? – means/instrument, "with/by". *s Petrem, autem*
            """
        ),
        GrammarRule(
            title: "Recognising gender",
            prompt: "How do you tell a noun's gender from its ending?",
            body: """
            **Masculine** – ends in a consonant: *muž, hrad, stůl*. (A few in -a/-e for people: *táta, soudce*.)
            **Feminine** – ends in **-a** or **-e**: *žena, ulice*. Also some in a consonant: *píseň, kost, věc, noc*.
            **Neuter** – ends in **-o**, **-e**, or **-í**: *město, moře, nádraží*.

            Masculine also splits into **animate** (people, animals) and **inanimate** (things). This affects the accusative singular and the nominative plural.

            Dictionaries mark gender: m., ž. (f.), s. (n.).
            """
        ),
        GrammarRule(
            title: "Hard and soft consonants",
            prompt: "Which consonants are hard, which are soft, and why does it matter?",
            body: """
            **Hard:** h, ch, k, r, d, t, n → followed by **y** (*hrady, domy*)
            **Soft:** ž, š, č, ř, c, j, ď, ť, ň → followed by **i** (*muži, stroje*)
            **Ambiguous:** b, f, l, m, p, s, v, z → y or i depending on the word (*byt / bít*)

            The stem's final consonant decides the declension pattern (pán vs. muž, hrad vs. stroj) and the spelling of endings.
            """
        ),
        GrammarRule(
            title: "Verb aspect",
            prompt: "What is the difference between imperfective and perfective verbs?",
            body: """
            Almost every verb comes in a pair.

            **Imperfective** – ongoing, repeated, or unfinished action. Has present, past and future (*budu* + infinitive).
            *dělat, psát, kupovat, číst*

            **Perfective** – a completed, one-time action seen as a whole. Has **no present tense**: its present-looking form means the **future**.
            *udělat, napsat, koupit, přečíst*

            *Píšu dopis.* – I am writing a letter.
            *Napíšu dopis.* – I will write (finish) a letter.
            *Psal jsem dopis.* – I was writing a letter.
            *Napsal jsem dopis.* – I wrote (finished) a letter.

            Perfectives are usually formed with a prefix (na-, u-, po-, za-, pře-, vy-, s-, z-) or a change of suffix (*dávat → dát, kupovat → koupit*).
            """
        ),
        GrammarRule(
            title: "Past tense",
            prompt: "How do you form the past tense?",
            body: """
            **-l participle + present of být** (auxiliary), except in the 3rd person which has no auxiliary.

            Participle: infinitive minus -t, plus -l / -la / -lo / -li / -ly / -la.
            *dělat → dělal, dělala, dělalo; dělali, dělaly, dělala*

            já – dělal(a) **jsem**
            ty – dělal(a) **jsi**
            on/ona/ono – dělal / dělala / dělalo
            my – dělali **jsme**
            vy – dělali **jste**
            oni – dělali

            The auxiliary sits in **second position**: *Včera jsem dělal úkol.* Not: ~~Včera dělal jsem~~.
            With ty + se: *jsi se* → **ses**; *jsi si* → **sis**. *Umyl ses?*

            Irregular participles: *být → byl, jít → šel, jíst → jedl, číst → četl, mít → měl, chtít → chtěl, moct → mohl, říct → řekl.*
            """
        ),
        GrammarRule(
            title: "Future tense",
            prompt: "How do you express the future?",
            body: """
            **Imperfective verbs:** budu + infinitive.
            *budu, budeš, bude, budeme, budete, budou*
            *Budu se učit česky.*

            **Perfective verbs:** just conjugate them – the "present" form is future.
            *Naučím se česky.* – I will learn Czech.
            *Koupím chleba.* – I'll buy bread.

            **Verbs of motion** use the prefix po-/pů- instead of budu:
            *jít → půjdu, jet → pojedu, letět → poletím, nést → ponesu.*
            """
        ),
        GrammarRule(
            title: "Negation",
            prompt: "How does negation work?",
            body: """
            Add the prefix **ne-** directly to the verb, written as one word.
            *Nevím. Nemám čas. Nechci.*

            Exception: **je → není** (not "neje").

            Czech uses **multiple negation** – every negative word goes negative, and the verb too:
            *Nikdo nic neví.* – Nobody knows anything.
            *Nikdy tam nechodím.* – I never go there.

            nikdo (nobody), nic (nothing), nikdy (never), nikde (nowhere), nikam (to nowhere), žádný (no/none), ani … ani (neither … nor).
            """
        ),
        GrammarRule(
            title: "Word order & second position",
            prompt: "Where do short words like se, jsem, mi, ti go in a sentence?",
            body: """
            Word order is flexible (new information goes last), but **unstressed short words (clitics) go in second position** – after the first stressed word or phrase.

            Order inside that cluster:
            1. auxiliary: jsem, jsi, jsme, jste, bych, bys…
            2. reflexive: se, si
            3. dative pronoun: mi, ti, mu, jí, nám, vám, jim
            4. accusative pronoun: ho, ji, je, tě, mě

            *Včera **jsem se mu** to snažil vysvětlit.*
            *Líbí **se mi** to.*
            *Dal **jsem ti** to.*

            Never start a sentence with a clitic: ~~Se mi to líbí~~ → *Líbí se mi to.* / *To se mi líbí.*
            """
        ),
        GrammarRule(
            title: "Prepositions and their cases",
            prompt: "Which case does each common preposition take?",
            body: """
            **Genitive:** do (into), z/ze (from, out of), od (from a person), u (at, near), bez (without), vedle (next to), kromě (except), během (during), podle (according to)
            **Dative:** k/ke (towards), kvůli (because of), proti (against), díky (thanks to)
            **Accusative:** pro (for), přes (across), za (for a price), mimo (outside)
            **Locative:** při (during, at), o (about – *mluvit o Praze*)
            **Instrumental:** s/se (with), mezi (between), před (in front of), za (behind), nad (above), pod (under)

            **Two cases – motion vs. location:**
            **v/ve, na** → accusative for direction, locative for position.
            *Jdu na poštu.* (acc.) / *Jsem na poště.* (loc.)
            *Jedu do Prahy.* (gen.) / *Jsem v Praze.* (loc.)
            """
        ),
        GrammarRule(
            title: "Numbers and case",
            prompt: "Which case does a noun take after a number?",
            body: """
            **1** → nominative singular: *jeden dům, jedna žena, jedno auto*
            **2, 3, 4** → nominative plural: *dva domy, tři ženy, čtyři auta*
            **5 and up** → **genitive plural**: *pět domů, šest žen, deset aut*

            The same for compound numbers ending in 5–9, 0, or 11–19: *dvacet pět domů*, but *dvacet dva domy*.

            After 5+, the phrase acts as **neuter singular** for the verb: *Pět studentů **bylo** v hospodě.*

            **jeden / jedna / jedno** and **dva / dvě** agree in gender:
            *dva muži, dva hrady* (masc.) – *dvě ženy, dvě města* (fem./neut.)
            """
        ),
        GrammarRule(
            title: "Adjective agreement",
            prompt: "How do adjectives agree with nouns in the nominative?",
            body: """
            Adjectives agree in **gender, number and case**.

            **Hard adjectives** (dictionary form -ý):
            masc. **-ý** *mladý muž, nový dům*
            fem. **-á** *mladá žena*
            neut. **-é** *mladé město*
            plural: masc. anim. **-í** *mladí muži* (with softening: dobrý → dobří, český → čeští, velký → velcí), masc. inan. & fem. **-é** *nové domy, mladé ženy*, neut. **-á** *mladá města*

            **Soft adjectives** (dictionary form -í) never change in the nominative: *moderní muž, moderní žena, moderní město, moderní lidé*.

            Possessives: můj/moje, tvůj/tvoje, náš/naše, váš/vaše; jeho, její, jejich (jeho and jejich never change).
            """
        ),
        GrammarRule(
            title: "Personal pronouns",
            prompt: "How are the personal pronouns declined?",
            body: """
            **já:** mě (gen./acc.), mně / mi (dat.), mně (loc.), mnou (instr.)
            **ty:** tebe / tě, tobě / ti, tobě, tebou
            **on:** jeho / ho / něho / něj, jemu / mu / němu, něm, jím / ním
            **ona:** jí / ní, jí / ní, ní, jí / ní
            **ono:** like on, but acc. je / ho
            **my:** nás, nám, nás, nás, námi
            **vy:** vás, vám, vás, vás, vámi
            **oni:** jich / nich, jim / nim, je / ně, nich, jimi / nimi

            **Short forms** (mi, ti, mu, ho, tě, mě) are unstressed and go in second position.
            **Long forms** (mně, tobě, jemu, jeho) are for emphasis or after prepositions.
            After a preposition, 3rd-person forms start with **n-**: *pro něj, s ní, o nich, k nim.*
            """
        ),
        GrammarRule(
            title: "Reflexive se and si",
            prompt: "What do se and si mean, and when are they used?",
            body: """
            **se** – accusative reflexive ("oneself"); many verbs simply require it.
            *jmenovat se, učit se, dívat se, smát se, bát se, ptát se, vrátit se*
            *Jmenuju se Petr. Učím se česky.*

            **si** – dative reflexive ("to/for oneself").
            *dát si (to have food/drink), koupit si, vzít si, myslet si, přát si, sednout si*
            *Dám si kávu. Co si myslíš?*

            Both are clitics → **second position**: *Včera **jsem se** vrátil pozdě.*
            Impersonal / passive use: *Tady **se** mluví česky.* – Czech is spoken here.
            """
        ),
        GrammarRule(
            title: "Modal verbs",
            prompt: "How do you say must, can, may, want, should?",
            body: """
            Modal + **infinitive**:

            **muset** – must, have to: *musím, musíš, musí … musejí/musí*. *Musím jít.*
            **moct / moci** – can, be able: *můžu (mohu), můžeš, může … můžou (mohou)*. *Můžu vám pomoct?*
            **smět** – may, be allowed: *smím, smíš, smí … smějí*. *Tady se nesmí kouřit.*
            **chtít** – want: *chci, chceš, chce … chtějí*. *Chci jet do Prahy.*
            **umět** – know how to: *umím, umíš, umí … umějí*. *Umím plavat.*
            **mít** – be supposed to, should: *Máš tam být v osm.* / conditional **měl bych** = I should.

            *nemuset* = don't have to (not "must not"). *Nemusíš to dělat.*
            *nesmět* = must not. *Nesmíš to dělat.*
            """
        ),
        GrammarRule(
            title: "Conditional",
            prompt: "How do you say \"I would…\"?",
            body: """
            **-l participle + bych / bys / by / bychom / byste / by**

            já – dělal(a) **bych**
            ty – dělal(a) **bys**
            on/ona – dělal / dělala **by**
            my – dělali **bychom** (colloquially *bysme*)
            vy – dělali **byste**
            oni – dělali **by**

            The particle is a clitic → second position: *Rád **bych** šel.* *Co **bys** chtěl?*
            With se/si: *bys + se → **by ses***, *bys + si → **by sis***. *Co by sis dal?*

            Polite requests: *Chtěl bych kávu. Mohl byste mi pomoct?*
            "If": **kdyby** (kdybych, kdybys, kdyby…): *Kdybych měl čas, přišel bych.*
            """
        ),
        GrammarRule(
            title: "Formal vs. informal you",
            prompt: "When do you use ty and when vy?",
            body: """
            **ty** (tykání) – family, friends, children, peers who agreed to it, animals, God.
            **vy** (vykání) – strangers, older people, officials, shop staff, colleagues you don't know well. Always use vy first with adults you've just met.

            With **vy** to one person the verb is plural but the participle/adjective is **singular**:
            *Byl jste v Praze?* (to one man) / *Byla jste v Praze?* (to one woman)
            *Byli jste v Praze?* (to several people)

            Greetings follow suit: *Ahoj / Čau* (ty) vs. *Dobrý den / Na shledanou* (vy).
            Switching to ty is offered by the older or higher-status person: *Můžeme si tykat?*
            """
        ),
    ]
}
