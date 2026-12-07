**Tento překlad slouží pouze pro snazší porozumění. Anglický text je právně závaznou verzí a má před tímto překladem přednost.**

# Zásady ochrany osobních údajů OpenRes

Verze {version}

Tyto zásady se vztahují na hru OpenRes (aplikace „OpenRes“ pro Android a iPhone a jejich herní server) a vysvětlují, jaké osobní údaje hra používá, proč, kdo je dostává, jak jsou chráněny a jak dlouho jsou uchovávány. Správcem osobních údajů je {operator}. Hru provozujeme z Chorvatské republiky, náš server se nachází tam a řídíme se chorvatským právem a obecným nařízením EU o ochraně osobních údajů (GDPR).

Aplikaci OpenRes na Google Play a v App Store vydává Judith Deutsch. Hru vyvíjí a provozuje Ivan Vrabac.

## Stručně

Vaše údaje používáme pouze k provozování hry. Nepoužíváme je pro marketing ani reklamu, neprodáváme je ani neposkytujeme třetím stranám mimo případy uvedené zde. Ve hře nejsou reklamy ani nástroje pro analýzu či sledování.

## Jaké údaje zpracováváme a proč

Není-li níže uveden jiný právní základ, zpracováváme údaje k plnění smlouvy s vámi, tedy k provozování hry (čl. 6 odst. 1 písm. b GDPR).

- **Účet:** název vaší společnosti, ID a e-mailová adresa vašeho účtu Google, pokud se přihlašujete přes Google, nebo identifikátor vašeho účtu Apple a e-mailová adresa (kterou může být soukromá relay adresa Apple), pokud se přihlašujete přes Sign in with Apple (nikdy se nezobrazují ostatním hráčům), bezpečně hashované heslo, pokud ho váš účet má, a přihlašovací relace. Tyto údaje jsou potřebné k vytvoření a vedení vašeho účtu (GDPR čl. 6 odst. 1 písm. b), plnění naší smlouvy s vámi).
- **Země:** po umístění Campusu je vaší zemí ta, v níž stojí na mapě (na moři více než 370 km od jakéhokoli pobřeží jde o mezinárodní vody). Předtím Cloudflare sdělí serveru zemi vaší IP adresy. Server ji uchovává u účtu pro vlajku, žebříčky zemí a značky Campusů na oddálené mapě (čl. 6 odst. 1 písm. f GDPR, oprávněný zájem). Poloha telefonu se k tomu nepoužívá.
- **Herní údaje:** Campus, šestiúhelníky, závody, dozorci, uložené předměty, kredity, tržní objednávky, úkoly, úspěchy, žebříčky a protokol aktivit. Polohy Campusů a šestiúhelníků jsou vámi vybraná místa na mapě, viditelná ostatním.
- **Nákupy:** když koupíte plnou hru, číslo transakce obchodu, datum a případně datum vrácení peněz, propojené s vaší firmou, abychom mohli plnou hru odemknout a uplatnit vrácení (GDPR čl. 6 odst. 1 písm. b)). Mažou se spolu s vaším účtem.
- **Vaše poloha (přesná):** hra se odehrává na skutečné mapě. Aplikace používá polohu vašeho telefonu pouze tehdy, když je otevřená, aby zobrazila mapu ve vašem okolí. Když provedete akci závislou na vaší poloze (umístění nebo přesunutí Campusu, jeho návštěva či postavení šestiúhelníku), odešle se v daném okamžiku vaše poloha serveru ke kontrole vzdálenosti a poslední poloha se uchovává k odhalování nemožných skoků (podvádění). Když je aplikace zavřená, polohu neshromažďujeme a nevytváříme historii polohy. Aplikace to vysvětlí ještě předtím, než Android požádá o oprávnění. V systému Android pochází poloha z Google Play services, na iPhonu ze služeb určování polohy společnosti Apple. Aplikace nepoužívá rozpoznávání aktivity ani žádné jiné zdravotní či fitness údaje.
- **Protokol aktivit:** seznam činností společnosti (například stavba šestiúhelníku či prodej předmětů) včetně místa, uchovávaný 7 dní pro nahlédnutí v aplikaci.
- **Hlášení a moderování:** pokud hráč nahlásí jiného (například urážlivý název či podvod), uchováváme hlášení, záznamy moderátorů a skončené zákazy až 1 rok kvůli bezpečnosti hry (čl. 6 odst. 1 písm. f GDPR). Trvalý zákaz trvá po dobu existence účtu. Moderátoři mohou urážlivé názvy změnit bez souhlasu.
- **Oznámení:** oznámení, která vám hra zasílá, jsou uchovávána na serveru (nejvýše posledních 200), aby si je váš telefon mohl načíst; uchovává se také token pro push oznámení vašeho telefonu. Aby se oznámení zobrazilo okamžitě, i když je hra zavřená, odesílají se jeho název a text do vašeho telefonu prostřednictvím služby Firebase Cloud Messaging od Google a na telefonu iPhone také prostřednictvím služby push oznámení od Apple.
- **Kontaktní formulář:** vaše zpráva a adresa pro odpověď k vyřízení dotazu (čl. 6 odst. 1 písm. f GDPR), do vyřízení a nejvýše 1 rok.
- **Kontrola aplikace a zařízení:** aplikace žádá Google Play o potvrzení, že jde o skutečnou aplikaci z Google Play na pravém zařízení, a náš server uchovává výsledek (například zda zařízení kontrolou prošlo a zda Play Protect zjistil problém), aby hra zůstala férová (GDPR čl. 6 odst. 1 písm. f), oprávněný zájem). V systému Android je tato kontrola nutná k přihlášení. Pokud neprojde, nemusí být možné se přihlásit, některé herní akce (například průzkumy a obchody na trhu) mohou být zablokovány a pokud zjistíme podvádění nebo zneužívání, může být váš účet zablokován a jeho data smazána. Můžete nás požádat o prověření prostřednictvím kontaktního formuláře.
- **Kontrola zařízení iPhone:** Apple App Attest potvrzuje, že aplikace běží na skutečném iPhonu. Telefon získá klíč vydaný společností Apple. Náš server ukládá pouze identifikátor tohoto klíče a čítač, aby ověřil, že požadavky přicházejí z tohoto telefonu. Nikdy neukládá nic, co by identifikovalo vaše zařízení. Když se přihlásíte na iPhonu, aplikace také odešle podepsaný záznam společnosti Apple, že byla nainstalována z App Store; náš server jej ověří a uchová pouze výsledek (například prostředí, jako je Production, a verzi aplikace).
- **Kontroly podvodů:** při nemožném skoku polohy, neúspěšném ověření aplikace či zařízení nebo simulované GPS poloze server uchová stručný záznam (kdy, co, kde) pro moderátory (čl. 6 odst. 1 písm. f GDPR, oprávněný zájem), až 1 rok.
- **ID zařízení:** v systému Android jednosměrně hashovaná podoba ID systému Android pro tuto aplikaci ve vašem telefonu (aplikace pro iPhone žádné ID zařízení neodesílá), která slouží k rozpoznání více společností hraných z jednoho telefonu (jedna osoba, jedna společnost; GDPR čl. 6 odst. 1 písm. f), prevence podvádění). Nepoužívá se k reklamě a nikdy se nesdílí. Uchovává se po dobu existence vašeho účtu.
- **Technické údaje:** IP adresa, verze zařízení a aplikace a záznamy serveru nutné k provozu a ochraně služby (čl. 6 odst. 1 písm. f GDPR, oprávněný zájem). IP slouží k ochraně přihlášení a omezení požadavků a neukládá se spolu s účtem. Po dobu 30 dní také počítáme četnost a délku jednotlivých druhů požadavků bez identifikace hráče či IP.

## Kdo další dostává údaje

- **Ostatní hráči** vidí název společnosti, úroveň Campusu, zemi, veřejný profil, žebříčky a polohy Campusu a šestiúhelníků. Vaši skutečnou polohu nikdy nevidí.
- **OpenStreetMap** (OpenStreetMap Foundation, Spojené království) poskytuje mapové obrázky přímo do telefonu, a tím získává IP a prohlíženou oblast mapy (viz jeho zásady ochrany údajů).
- **Cloudflare** (Cloudflare, Inc., USA) stojí před herním serverem a webem: procházejí přes něj všechna spojení, a získává tak IP a přenášené údaje k ochraně před útoky a určení země. Ověření Turnstile chrání i webový kontaktní formulář (viz zásady Cloudflare).
- **ip-api.com** bylo ve verzích před 0.2.13 použito k určování země a dostávalo od těchto verzí IP. Nic jiného nezískává a od verze 0.2.13 se již nepoužívá.
- **Google** poskytuje služby určování polohy a distribuci aplikací na telefonech Android a zajišťuje nákup hry a jeho platbu; vaše platební údaje nikdy nevidíme. Jeho služba Firebase Cloud Messaging doručuje oznámení do vašeho telefonu. Pokud používáte Google Play Games, Google vás přihlašuje a dostává informace o získaných úspěších (viz zásady ochrany osobních údajů Google).
- **Apple** (Apple Inc., USA) zajišťuje distribuci aplikací na iPhonech a nákup hry i jeho platbu; vaše platební údaje nikdy nevidíme. Pokud používáte Sign in with Apple, Apple vás přihlašuje. Jeho služba push oznámení doručuje oznámení do vašeho iPhonu a potvrzuje, že aplikace běží na skutečném iPhonu (App Attest) a byla nainstalována z App Store (viz zásady ochrany osobních údajů Apple).
- **Náš hosting:** server běží na našem vlastním hardwaru v Chorvatsku. **Google** uchovává zálohy v našem soukromém účtu Google Drive.
- **Úřady:** pouze pokud to vyžaduje zákon.

Google, Apple a Cloudflare mohou zpracovávat údaje mimo Evropskou unii, včetně USA, a OpenStreetMap sídlí ve Spojeném království. Takové předávání údajů se opírá o rozhodnutí EU o odpovídající ochraně (v případě USA o rámec EU–USA pro ochranu osobních údajů pro certifikované společnosti) nebo o standardní smluvní doložky EU.

Osobní údaje neprodáváme ani nepronajímáme a nesdílíme je pro marketing („we do not sell or share your personal information“, také ve smyslu zákonů jednotlivých států USA, například CCPA).

## Jak údaje chráníme

- Veškerá spojení mezi aplikací a serverem jsou šifrována (HTTPS/TLS).
- Hesla se ukládají jen jako solené hash hodnoty; nikdo, ani my, je nemůže přečíst.
- Přihlašovací relace jsou podepsané a vyprší; opakovaná chybná hesla vedou k dočasné blokaci.
- Ostatní hráči dostávají jen náhodné veřejné ID, nikdy interní ID účtu.
- K serveru a zálohám má přístup pouze provozovatel; řídicí účty používají dvoufázové přihlášení.
- Každý hráč a adresa mají limit požadavků za minutu a každá herní akce má vlastní limit proti přetížení a zneužití skripty.
- Pokud porušení zabezpečení osobních údajů pravděpodobně ohrozí vaše práva, oznámíme je chorvatskému úřadu ochrany údajů (AZOP) do 72 hodin; při vysokém riziku bez zbytečného odkladu informujeme i dotčené hráče.

## Jak dlouho údaje uchováváme

- Údaje účtu a hry: po dobu existence účtu.
- Protokol aktivit: 7 dní. Hlášení, záznamy moderátorů, kontroly podvodů, skončené zákazy a kontaktní zprávy: až 1 rok.
- Záznamy serveru a zálohy: nejvýše 30 dní.
- Při smazání účtu (v aplikaci Nastavení › Účet › Smazat účet nebo na https://resources.vrabac.eu/delete.html) se odstraní společnost a všechny její herní údaje. Účty mladší 30 dní se odstraní ihned; starší po 30denní čekací lhůtě, během které přihlášení odstranění zruší (ochrana proti omylům a krádeži hesel). Po odstranění zmizí kopie v záznamech a zálohách do 30 dní. Záznamy moderátorů a kontaktní zprávy mohou obsahovat název společnosti až 1 rok; tržní obchody zůstanou druhé společnosti bez uvedení vaší společnosti. O smazaných účtech nic jiného neuchováváme.

## Vaše práva

Podle GDPR můžete žádat přístup, opravu, výmaz, omezení a přenositelnost údajů a vznést námitku proti zpracování na základě oprávněného zájmu. Účet můžete kdykoli smazat sami (viz výše). Pro další žádosti použijte kontaktní formulář. Můžete si také stěžovat u dozorového úřadu, v Chorvatsku u Agentury pro ochranu osobních údajů (AZOP, azop.hr).

## Děti

Musí vám být alespoň 16 let nebo musíte mít souhlas rodiče či opatrovníka. Vědomě neshromažďujeme údaje o dětech mladších 13 let (i ve smyslu amerického COPPA). Pokud se domníváte, že si dítě vytvořilo účet, kontaktujte nás a účet smažeme.

## Změny

Tyto zásady můžeme kdykoli změnit, například při využití nových služeb. Aktuální verze je vždy ve hře (Více › Zásady ochrany osobních údajů) a na https://resources.vrabac.eu/privacy.html. Změny se zobrazí při otevření hry: můžete je přijmout a pokračovat, nebo odmítnout, načež se hra zavře.

## Kontakt

{contact}
