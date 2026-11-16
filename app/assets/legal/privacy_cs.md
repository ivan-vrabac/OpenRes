**Tento překlad slouží pouze pro snazší porozumění. Anglický text je právně závaznou verzí a má před tímto překladem přednost.**

# Zásady ochrany osobních údajů OpenRes

Verze {version}

Tyto zásady platí pro OpenRes (aplikaci Android „OpenRes“ a její herní server) a vysvětlují, jaké osobní údaje hra používá, proč, kdo je dostává, jak jsou chráněny a jak dlouho se uchovávají. Správcem je {operator}. Hru provozujeme z Chorvatské republiky, kde je i náš server, a dodržujeme chorvatské právo a obecné nařízení EU o ochraně osobních údajů (GDPR).

## Stručně

Vaše údaje používáme pouze k provozování hry. Nepoužíváme je pro marketing ani reklamu, neprodáváme je ani neposkytujeme třetím stranám mimo případy uvedené zde. Ve hře nejsou reklamy ani nástroje pro analýzu či sledování.

## Jaké údaje zpracováváme a proč

Není-li níže uveden jiný právní základ, zpracováváme údaje k plnění smlouvy s vámi, tedy k provozování hry (čl. 6 odst. 1 písm. b GDPR).

- **Účet:** název společnosti, ID a e-mail účtu Google, pokud se přihlásíte přes Google (nikdy je nevidí ostatní hráči), bezpečně hašované heslo, pokud existuje, a přihlašovací relace. Nutné k poskytování účtu (čl. 6 odst. 1 písm. b GDPR, plnění smlouvy).
- **Země:** po umístění Campusu je vaší zemí ta, v níž stojí na mapě (na moři více než 370 km od jakéhokoli pobřeží jde o mezinárodní vody). Předtím Cloudflare sdělí serveru zemi vaší IP adresy. Server ji uchovává u účtu pro vlajku, žebříčky zemí a značky Campusů na oddálené mapě (čl. 6 odst. 1 písm. f GDPR, oprávněný zájem). Poloha telefonu se k tomu nepoužívá.
- **Herní údaje:** Campus, šestiúhelníky, závody, dozorci, uložené předměty, kredity, tržní objednávky, úkoly, úspěchy, žebříčky a protokol aktivit. Polohy Campusů a šestiúhelníků jsou vámi vybraná místa na mapě, viditelná ostatním.
- **Vaše poloha (přesná):** hra se odehrává na skutečné mapě. Aplikace používá polohu telefonu jen při otevření, aby ukázala okolní mapu. Při akcích závislých na poloze (umístění, přesun či návštěva Campusu, stavba šestiúhelníku) se okamžitá poloha posílá na server k ověření vzdálenosti a poslední poloha se uchovává pro odhalení nemožných skoků (podvodů). Při zavřené aplikaci polohu nesbíráme ani netvoříme její historii. Aplikace to vysvětlí, než Android požádá o oprávnění. Na Androidu polohu poskytují služby Google Play. Aplikace nepoužívá rozpoznávání aktivit ani zdravotní a fitness údaje.
- **Protokol aktivit:** seznam činností společnosti (například stavba šestiúhelníku či prodej předmětů) včetně místa, uchovávaný 7 dní pro nahlédnutí v aplikaci.
- **Hlášení a moderování:** pokud hráč nahlásí jiného (například urážlivý název či podvod), uchováváme hlášení, záznamy moderátorů a skončené zákazy až 1 rok kvůli bezpečnosti hry (čl. 6 odst. 1 písm. f GDPR). Trvalý zákaz trvá po dobu existence účtu. Moderátoři mohou urážlivé názvy změnit bez souhlasu.
- **Oznámení:** oznámení, která vám hra zasílá, jsou uchovávána na serveru (nejvýše posledních 200), aby si je váš telefon mohl načíst; uchovává se také token pro push oznámení vašeho telefonu. Aby se oznámení zobrazilo okamžitě, i když je hra zavřená, odesílají se jeho název a text do vašeho telefonu prostřednictvím služby Firebase Cloud Messaging od Google a na telefonu iPhone také prostřednictvím služby push oznámení od Apple.
- **Kontaktní formulář:** vaše zpráva a adresa pro odpověď k vyřízení dotazu (čl. 6 odst. 1 písm. f GDPR), do vyřízení a nejvýše 1 rok.
- **Ověření aplikace a zařízení:** aplikace žádá Google Play o potvrzení, že jde o skutečnou aplikaci z Google Play na pravém zařízení. Server uchovává výsledek (např. úspěšné ověření či problém nalezený Play Protect) pro férovost hry (čl. 6 odst. 1 písm. f GDPR, oprávněný zájem). Při neúspěchu se některé akce (průzkumy, obchody) blokují do úspěšného ověření. O přezkum můžete požádat přes kontaktní formulář.
- **Kontrola zařízení iPhone:** Funkce Apple App Attest potvrzuje, že aplikace běží na skutečném iPhonu. Telefon získá klíč vydaný společností Apple. Náš server ukládá pouze identifikátor tohoto klíče a počítadlo, aby ověřil, že požadavky pocházejí z tohoto telefonu. Nikdy neukládá nic, co by umožnilo identifikovat vaše zařízení.
- **Kontroly podvodů:** při nemožném skoku polohy, neúspěšném ověření aplikace či zařízení nebo simulované GPS poloze server uchová stručný záznam (kdy, co, kde) pro moderátory (čl. 6 odst. 1 písm. f GDPR, oprávněný zájem), až 1 rok.
- **ID zařízení:** jednosměrně hašovaná podoba Android ID pro tuto aplikaci v telefonu k odhalení několika společností z jednoho telefonu (jedna osoba, jedna společnost; čl. 6 odst. 1 písm. f GDPR, prevence podvodů). Není používáno pro reklamu ani sdíleno. Uchovává se po dobu účtu.
- **Technické údaje:** IP adresa, verze zařízení a aplikace a záznamy serveru nutné k provozu a ochraně služby (čl. 6 odst. 1 písm. f GDPR, oprávněný zájem). IP slouží k ochraně přihlášení a omezení požadavků a neukládá se spolu s účtem. Po dobu 30 dní také počítáme četnost a délku jednotlivých druhů požadavků bez identifikace hráče či IP.

## Kdo další dostává údaje

- **Ostatní hráči** vidí název společnosti, úroveň Campusu, zemi, veřejný profil, žebříčky a polohy Campusu a šestiúhelníků. Vaši skutečnou polohu nikdy nevidí.
- **OpenStreetMap** (OpenStreetMap Foundation, Spojené království) poskytuje mapové obrázky přímo do telefonu, a tím získává IP a prohlíženou oblast mapy (viz jeho zásady ochrany údajů).
- **Cloudflare** (Cloudflare, Inc., USA) stojí před herním serverem a webem: procházejí přes něj všechna spojení, a získává tak IP a přenášené údaje k ochraně před útoky a určení země. Ověření Turnstile chrání i webový kontaktní formulář (viz zásady Cloudflare).
- **ip-api.com** bylo ve verzích před 0.2.13 použito k určování země a dostávalo od těchto verzí IP. Nic jiného nezískává a od verze 0.2.13 se již nepoužívá.
- **Google** poskytuje polohové služby a distribuci aplikace pro Android a zpracovává nákup a platbu; platební údaje nikdy nevidíme. S Google Play Games vás Google přihlašuje a získává dosažené úspěchy (viz jeho zásady).
- **Náš hosting:** server běží na našem vlastním hardwaru v Chorvatsku. **Google** uchovává zálohy v našem soukromém účtu Google Drive.
- **Úřady:** pouze pokud to vyžaduje zákon.

Google a Cloudflare mohou zpracovávat údaje mimo EU, včetně USA, a OpenStreetMap sídlí ve Spojeném království. Přenosy jsou založeny na rozhodnutí EU o odpovídající ochraně (pro USA: rámec EU-US Data Privacy Framework pro certifikované společnosti) nebo standardních smluvních doložkách EU.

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
