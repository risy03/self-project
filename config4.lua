--[[
╔══════════════════════════════════════════════════════════════╗
║          JWTG ULTIMATE HACK TOOL v3.2                       ║
║          Jurassic World The Game - Game Guardian            ║
║          Script by : ZydXie [GG]                            ║
║          Modified : Optimized Memory Regions                ║
║          Game ver  : 1.95.9                                ║
║          Contact   : t.me/zydxie                            ║
╚══════════════════════════════════════════════════════════════╝
--]]
--          Modified : Optimized Memory Regions
--          DB synced: 2026-12-16 (full dino/building/deco/mod/S-DNA audit)
--          Game ver  : 1.95.9
HackingIsTheGame = 1776
-- ============================================================
-- STANDBY FUNCTION
-- ============================================================
function standby()
    gg.processResume()
    gg.setVisible(false)
    while true do
        if gg.isVisible(true) then
            gg.setVisible(false)
            return
        end
        gg.sleep(100)
    end
end

-- ============================================================
-- PERSISTENT DATA
-- ============================================================
local saved = {
    id_addr = nil,
    lvl_addr = nil,
    flags = nil,
    first_dino_id = nil,   -- special offer dino ID (for revert)
    first_level = nil      -- special offer level (for revert)
}

-- ============================================================
-- UTILITY
-- ============================================================
function sortByName(t)
    table.sort(t, function(a, b) return a.name:lower() < b.name:lower() end)
end

function getNumber(prompt_text, default_val)
    while true do
        local result = gg.prompt({prompt_text}, {default_val}, {"number"})
        if result == nil then standby() else return result[1] end
    end
end

function getNumbers(prompt_texts, defaults)
    while true do
        local res = gg.prompt(prompt_texts, defaults, { "number", "number" })
        if res == nil then standby() else return res end
    end
end

-- ============================================================
-- OPTIMIZED MEMORY REGIONS FOR JWTG
-- ============================================================
-- An (64) = Anonymous     ← Unity IL2CPP heap, MOST data here
-- Ca (4)  = C++ Alloc     ← Native allocations from libil2cpp
-- Cb (16) = C++ BSS       ← Static vars
-- Cd (8)  = C++ Data      ← Constants / initialized data
-- Total   = 92
-- local REGION_MASK = 64 + 4 + 16 + 8
--function setRegions()
--    gg.setRanges(REGION_MASK)
--end

-- ============================================================
-- MEMORY REGION SELECTION
-- ============================================================
local REGION_OPTIONS = {
    { label = "Ca: C++ alloc",   const = "REGION_C_ALLOC",   fallback = 0x4 },
    { label = "A: Anonymous", const = "REGION_ANONYMOUS", fallback = 0x40 },
    { label = "O: Other(slow)",     const = "REGION_OTHER",     fallback = 0x4000000 },
    { label = "Jh: Java heap",      const = "REGION_JAVA_HEAP", fallback = 0x10000 },
}

local REGION_FLAGS = nil
local REGION_LABEL = nil
local DEFAULT_MASK = 64 + 4 + 16 + 8

function regionFlag(opt)
    local v = gg[opt.const]
    if type(v) == "number" then return v end
    return opt.fallback
end

function setRegions()
    gg.setRanges(REGION_FLAGS or DEFAULT_MASK)
end

function chooseRegion()
    while true do
        local list = {}
        for i, o in ipairs(REGION_OPTIONS) do
            table.insert(list, i .. ". " .. o.label .. ((REGION_LABEL == o.label) and "  ✔" or ""))
        end
        local title = "🌐 SELECT MEMORY REGION"
        if REGION_LABEL then title = title .. "\n\nCurrent: " .. REGION_LABEL end
        local ch = gg.choice(list, nil, title)
        if ch == nil then standby() else
            local opt = REGION_OPTIONS[ch]
            REGION_FLAGS = regionFlag(opt)
            REGION_LABEL = opt.label
            setRegions()
            gg.toast("🌐 Region: " .. opt.label)
            return
        end
    end
end

-- ============================================================
-- BIG ASCII BANNER
-- ============================================================
function showBanner()
    print("")
    print("╔═══════════════════════════╗")
    print("        JURASSIC WORLD - THE GAME")
    print("        ULTIMATE HACK TOOL")
    print("╚═══════════════════════════╝")
    print("")
    gg.toast("🔥 JWTG ULTIMATE HACK - By ZydXie[GG]")
end

-- ============================================================
-- DINOSAUR DATABASE (COMPLETE)
-- ============================================================
local dino_data = {}

-- CARNIVORES
dino_data["CARNIVORES 🍖"] = {
    {name="Acrocanthosaurus", id=-1923421315}, {name="Albertosaurus", id=772223371},
    {name="Allosaurus", id=899619543}, {name="Baryonyx", id=-1990641468},
    {name="Beckle Blondie", id=96331977}, {name="Beckle Brunette", id=-1325467529},
    {name="Beta", id=188668218}, {name="Big Eatie", id=1891732937},
    {name="Blue", id=-1640810987}, {name="Buck", id=1418401004},
    {name="Carnotaurus", id=1101086427}, {name="Carnotaurus Toy", id=-1279050091}, 
    {name="Ceratosaurus", id=-928015656}, {name="Ceratosaurus Toy", id=-1099703480},
    {name="Charlie", id=-1587119046}, {name="Compso Gen 2", id=280157698},
    {name="Compso JP2", id=1739976340}, {name="Compsognathus", id=2092190703},
    {name="Concavenator", id=320108132}, {name="Cryolophosaurus", id=-900772437},
    {name="Dakotaraptor", id=-231573096}, {name="Deinonychus", id=-1410955683},
    {name="Delta", id=1631523813}, {name="Dilophosaurus", id=428628137},
    {name="Dilophosaurus Gen 2", id=206992864}, {name="Dimetrodon", id=-59391110},
    {name="Doe", id=1881417407}, {name="Dracovenator", id=-516562060},
    {name="Echo", id=1561266457}, {name="Edaphosaurus", id=-1157956613},
    {name="Ghost", id=752040276}, {name="Giganotosaurus", id=1828181319},
    {name="Giganotosaurus Gen 2", id=-213372446}, {name="Gorgosaurus", id=-1112694027},
    {name="Guanlong", id=824631109}, {name="Irritator", id=274868500},
    {name="Irritator Gen 2", id=685802450}, {name="Indominus Toy", id=801928164}, {name="Junior", id=1776749182},
    {name="Leucistic Baryonyx", id=1243809399}, {name="Little Eatie", id=-1112746156},
    {name="Lythronax", id=-550468976}, {name="Majungasaurus", id=-1506057474},
    {name="Major", id=2030971959}, {name="Masiakasaurus", id=1995274011},
    {name="Megalosaurus", id=581241791}, {name="Metriacanthosaurus", id=-1028202083},
    {name="Monolophosaurus", id=-134714335}, {name="One-Armed Baryonyx", id=-352094913},
    {name="One-Eyed Allosaurus", id=-584593692}, {name="Ophiacodon", id=296334992},
    {name="Ostafrikasaurus", id=1215039218}, {name="Oviraptor", id=-1778244387},
    {name="Panthera", id=1594556859}, {name="Proceratosaurus", id=-1560125181},
    {name="Pyroraptor", id=156608990}, {name="Pyroraptor Dominion", id=-1853388446},
    {name="Rajasaurus", id=-1331163703}, {name="Red", id=-1678996102},
    {name="Rexy", id=1019074437}, {name="Rinchenia", id=-49765994}, {name="Sarcosaurus", id=-1688933361},
    {name="Secodontosaurus", id=1829634238}, {name="Sinosauropteryx", id=-271362589},
    {name="Sphenacodon", id=-874670586}, {name="Spinosaurus", id=-1232845953},
    {name="Spinosaurus Gen 2", id=1155941169}, {name="Spinosaurus Rebirth (Spino Gen 3)", id=870413223},
    {name="Suchomimus", id=1393042012}, {name="T-Rex Bull", id=1259125636},
    {name="Tanycolagreus", id=1436272509}, {name="Tarbosaurus", id=-430983708},
    {name="The Big One", id=-568645282}, {name="The Cerato (Cerato Gen 2)", id=-915084322},
    {name="The Spino JP3", id=-858940349}, {name="Tiger", id=-264875118},
    {name="Toro", id=-1053503173}, {name="Troodon", id=1938481426},
    {name="Tyrannosaurus Rex", id=40481232}, {name="Tyrannosaurus Rex Gen 2", id=397647001},
    {name="Tyrannotitan", id=-1285400332}, {name="Utahraptor", id=1566851148},
    {name="Velociraptor", id=-93170300}, {name="Velociraptor Gen 2", id=-1934748652},
    {name="Yutyrannus", id=-348984074},
}
sortByName(dino_data["CARNIVORES 🍖"])

-- HERBIVORES
dino_data["HERBIVORES 🌿"] = {
    {name="Amargasaurus", id=1449929752}, {name="Angel", id=-831693255}, {name="Animantarx", id=-175921312},
    {name="Ankylosaurus", id=-543227015}, {name="Ankylosaurus Gen 2", id=-565939585},
    {name="Antarctopelta", id=-1930745713}, {name="Apatosaurus", id=1225863842},
    {name="Aquilops", id=1004510449}, {name="Argentinosaurus", id=593764913},
    {name="Australotitan", id=289889214}, {name="Bajadasaurus", id=662471111},
    {name="Bonitasaura", id=828689896}, {name="Borealopelta", id=1709198154},
    {name="Brachiosaurus", id=-1440405685}, {name="Bumpy", id=-1592891285},
    {name="Corythosaurus", id=-1478947770}, {name="Deinocheirus", id=1962465506},
    {name="Diabloceratops", id=1086178365}, {name="Diplodocus", id=367404677},
    {name="Dodo", id=1229598679}, {name="Dracorex", id=-2057755024},
    {name="Dracorex Gen 2", id=1884742183}, {name="Dreadnoughtus", id=-802745447},
    {name="Edmontosaurus", id=-825574828}, {name="Einiosaurus", id=-1180410511},
    {name="Eolambia", id=-1911571793}, {name="Erlikosaurus", id=-1196263296},
    {name="Euplocephalus", id=1884519706}, {name="Fukuisaurus", id=721067753},
    {name="Gallimimus", id=1365354040}, {name="Homalocephale", id=-2046750789},
    {name="Iguanodon", id=22354924}, {name="Kentrosaurus", id=1025144099},
    {name="Koreanosaurus", id=-1035047909}, {name="Nasutoceratops", id=-851099630},
    {name="Nodosaurus", id=1966297937}, {name="Pachycephalosaurus", id=1966720555},
    {name="Pachyrhinosaurus", id=1481742726}, {name="Parasaurolophus", id=2007482531},
    {name="Parasaurolophus Gen 2", id=-1625353072}, {name="Pelecanimimus", id=717706909},
    {name="Pierce", id=571250531}, {name="Rebel", id=981247961},
    {name="Rodrigues Solitaire", id=819309449}, {name="Scelidosaurus", id=-1165376541},
    {name="Scolosaurus", id=378474081}, {name="Segnosaurus", id=1521446454},
    {name="Shunosaurus", id=-65947382}, {name="Sinoceratops", id=167618100},
    {name="Smoothie", id=-1985032250}, {name="Sonorasaurus", id=-785679876},
    {name="Stegosaurus", id=-1779588126}, {name="Stegosaurus Gen 2", id=1737466796},
    {name="Stegourus", id=1191790010}, {name="Struthiomimus", id=178485341},
    {name="Stygimoloch", id=126465803}, {name="Styracosaurus Lux", id=-253858672},
    {name="Supersaurus", id=1212583965}, {name="Therizinosaurus", id=-1743931416},
    {name="Therizinosaurus Gen 2", id=1689534356}, {name="Toujiangosaurus", id=-821387451},
    {name="Triceratops", id=-670191440}, {name="Triceratops Gen 2", id=711962878},
    {name="Tsintaosaurus", id=2055740954}, {name="Unaysaurus", id=1713688563},
    {name="Wuerhosaurus", id=-575092375}, {name="Yuxisaurus", id=-176360013},
    {name="Zalmoxes", id=-715461922},
}
sortByName(dino_data["HERBIVORES 🌿"])

-- PTEROSAURS
dino_data["PTEROSAURS 🕊️"] = {
    {name="Aerotitan", id=2010238695}, {name="Alanqa", id=669609303},
    {name="Anurognathus", id=2128082195}, {name="Arambourgiania", id=-574778929},
    {name="Cearadactylus", id=-1478277405}, {name="Coloborhynchus", id=966199354},
    {name="Darwinopterus", id=-99634386}, {name="Dimorphodon", id=991406221},
    {name="Dsungaripterus", id=-987723353}, {name="Eudimorphodon", id=-431140899},
    {name="Geosternbergia", id=-748115216}, {name="Haast Eagle", id=-2059442256}, {name="Hatzegopteryx", id=-1738689014},
    {name="Monkeydactyl", id=1896456531}, {name="Nyctosaurus", id=-493469469},
    {name="Ornithocheirus", id=708336235}, {name="Poukadei", id=-750876733}, {name="Preondactylus", id=-1280730068},
    {name="Pteranodon", id=-779586877}, {name="Pteranodon Gen 2", id=-1001234550},
    {name="Pterodaustro", id=446142347}, {name="Pterodactylus", id=-968779196},
    {name="Quetzal Gen 2", id=469338137}, {name="Quetzalcoatlus", id=-1758792470},
    {name="Rhamphorhynchus", id=-2075709758}, {name="Scaphonagtus", id=-1188317494},
    {name="Tapejara", id=-69653029}, {name="Thalassodremius", id=-515569},
    {name="Tropeognathus", id=65958984}, {name="Tupandactylus", id=305981254},
    {name="Tupuxuara", id=-2043290788}, {name="Zhejiangopterus", id=1791880700},
}
sortByName(dino_data["PTEROSAURS 🕊️"])

-- AMPHIBIANS
dino_data["AMPHIBIANS 🐊"] = {
    {name="Acanthostega", id=-1391829152}, {name="Bageherpeton", id=1258282711},
    {name="Deinosuchus", id=1564255850}, {name="Diploceraspis", id=-1166911140},
    {name="Diplocaulus", id=-1122001595}, {name="Diplocaulus Gen 2", id=1333632267},
    {name="Eryops", id=2069924717}, {name="Gerrothorax", id=1298925661},
    {name="Gryposuchus", id=-1574880774}, {name="Ichthyostega", id=-357253751},
    {name="Kaprosuchus", id=1205504321}, {name="Kaprosuchus Gen 2", id=-1352508046},
    {name="Koolasuchus", id=624485828}, {name="Labyrinthhodontia", id=1642788664},
    {name="Limnoscelis", id=407190503}, {name="Mastodonsaurus", id=-1105140581},
    {name="Metoposaurus", id=-267990070}, {name="Metriorhynchus", id=914746593},
    {name="Microposaurus", id=961968637}, {name="Nundasuchus", id=765061825},
    {name="Pederpes Lux", id=-1017631101}, {name="Postosuchus", id=2059535625},
    {name="Prestosuchus", id=-1466238418}, {name="Prionosuchus", id=1712642478}, 
    {name="Proterogyrinus", id=-1988877534}, {name="Purussaurus", id=1387652168}, {name="Sarcosuchus", id=-2121385870},
    {name="Seymouria", id=1160646243},
}
sortByName(dino_data["AMPHIBIANS 🐊"])

-- SURFACES
dino_data["SURFACES 🌊"] = {
    {name="Barracudasaurus", id=-388063063}, {name="Edestus", id=-119647718},
    {name="Elasmosaurus", id=1121391763}, {name="Hainosaurus", id=467098229},
    {name="Helicoprion", id=1353460577}, {name="Kaiwhekea", id=-30666063},
    {name="Mauisaurus", id=104515922}, {name="Megalodon", id=-1586065800},
    {name="Mosasaurus", id=1992586605}, {name="Mosasaurus Gen 2", id=-1635999394},
    {name="Mosasaurus Rebirth (Gen 3)", id=-377777720}, {name="Onchopristis", id=-277970098},
    {name="Platecarpus", id=-1141247809}, {name="Plesiosaurus", id=-2051495450},
    {name="Plotosaurus", id=1134352729}, {name="Prognathodon", id=738704588},
    {name="Styxosaurus", id=948412072}, {name="Tylosaurus", id=1398946454},
}
sortByName(dino_data["SURFACES 🌊"])

-- REEF
dino_data["REEF 🐚"] = {
    {name="Archelon", id=1134792353}, {name="Dolichorhynchops", id=-186713791},
    {name="Goronyosaurus", id=1686906272}, {name="Hauffiosaurus", id=590865482},
    {name="Henodus", id=594319929}, {name="Kronosaurus", id=540919165},
    {name="Leptocleidus", id=305008788}, {name="Liopleurodon", id=944371444},
    {name="Ophthalmosaurus", id=389296485}, {name="Platypterygius", id=-1560866862},
    {name="Pliosaurus", id=1020658397}, {name="Protostega", id=396189273},
    {name="Psephoderma", id=-409183818}, {name="Rhomaleosaurus", id=-1574275586},
    {name="Temnodontosaurus", id=931389832}, {name="Trinacromerum", id=-100031873},
    {name="Umoonasaurus", id=-680550807},
}
sortByName(dino_data["REEF 🐚"])

-- CAVE
dino_data["CAVE ⛰️"] = {
    {name="Ammonite", id=1753442943}, {name="Baculites", id=-716348083},
    {name="Bananogmius", id=1530026786}, {name="Cameroceras", id=1124512546},
    {name="Dakosaurus", id=1763310270}, {name="Dunkleosteus", id=950565415},
    {name="Geosaurus", id=-2092443334}, {name="Gillicus", id=934303124},
    {name="Hyneria", id=899697514}, {name="Leedsichthys", id=-1789136650},
    {name="Orthacanthus", id=-1502271622}, {name="Plesiosuchus", id=1471491099},
    {name="Rhizodus", id=1062492190}, {name="Suchodus", id=-1765030566},
    {name="Tusoteuthis", id=-1489819329}, {name="Xiphactinus", id=-180341431},
}
sortByName(dino_data["CAVE ⛰️"])

-- SNOW
dino_data["SNOW ❄️"] = {
    {name="Ailurarctos", id=-984562933}, {name="Arctodus", id=1631621154},
    {name="Cervalces", id=689362882}, {name="Deinotherium", id=1903910004},
    {name="Diprotodon", id=-270396296}, {name="Eucladoceros", id=-363122807},
    {name="Marsupial Lion", id=-924081836}, {name="Mastodon", id=-230034235},
    {name="Megaloceros", id=1058151387}, {name="Mylodon", id=-1398033892},
    {name="Panthera Blytheae", id=2043818263}, {name="Sarkastodon", id=966987009},
    {name="Smilodon", id=1107178272}, {name="Synthetoceras", id=1745174245},
    {name="Thylacosmilus", id=-240406446}, {name="Woolly Mammoth", id=-1740156257},
    {name="Woolly Rhinoceros", id=-1294393739},
}
sortByName(dino_data["SNOW ❄️"])

-- SAVANNAH
dino_data["SAVANNAH 🌾"] = {
    {name="Archaeotherium", id=-1788306124}, {name="Brontotherium", id=779908489},
    {name="Elasmotherium", id=-592215760}, {name="Entelodon", id=1350322905},
    {name="Gastornis", id=1909407380}, {name="Indricotherium", id=123636838},
    {name="Kelenken", id=721108216}, {name="Phorusrhacos", id=1751753707},
    {name="Procoptodon", id=-243375428}, {name="Uintatherium", id=1074417044},
    {name="Urtinotherium", id=391343941},
}
sortByName(dino_data["SAVANNAH 🌾"])

-- CAVERN
dino_data["CAVERN 🏔️"] = {
    {name="Amphicyon", id=-332037305}, {name="Amphicyon Gen 2", id=221977439}, {name="Andrewsarchus", id=117747839},
    {name="Carbonemys", id=-1137197151}, {name="Doedicurus", id=413525642},
    {name="Eremotherium", id=513419020}, {name="Gigantophis", id=1336203057},
    {name="Glyptodon", id=122252079}, {name="Hyaenodon", id=-2063805018},
    {name="Megalania", id=-551531800}, {name="Megatherium", id=-1962550559}, {name="Megistotherium", id=1297895624},
    {name="Meiolania", id=-2133883974}, {name="Panochthus", id=-2004097604},
    {name="Titanoboa", id=-380302569}, {name="Titanoboa Gen 2", id=-2109842717},
}
sortByName(dino_data["CAVERN 🏔️"])

-- HYBRIDS
dino_data["HYBRIDS 🧬"] = {
    {name="Alangasaurus", id=-1550549753}, {name="Allonogmius", id=1715886499},
    {name="Andrewtherium", id=1028936594}, {name="Ankylodocus", id=-1412657350},
    {name="Archaeophicyon", id=-2080931006}, {name="Armormata", id=156445524},
    {name="Bagehesaurus", id=1952162803}, {name="Carnoraptor", id=403122970},
    {name="Cerazinosaurus", id=1527506207}, {name="Chromaspinus", id=-1570963456},
    {name="Compsovenator", id=1015311692}, {name="Cryolobourgiania", id=-1582361500},
    {name="Dakoderma", id=1240872332}, {name="Dilophoboa", id=-1269895908},
    {name="Diplotator", id=1973217715}, {name="Draco Lux", id=-1841717071},
    {name="Dracoceratops", id=1748409810}, {name="Dreadactylus", id=-2087041282},
    {name="Dunkleosaurus", id=613996072}, {name="Entelorhacos", id=756797681},
    {name="Erliphosaurus", id=1823466648}, {name="Fukuimimus", id=999978268},
    {name="Geolasmosaurus", id=1046841848}, {name="Giganocephalus", id=-1520394299},
    {name="Gillirhynchops", id=1459515785}, {name="Glythronax", id=-218653987},
    {name="Gorgosuchus", id=1148247156}, {name="Hynecoprion", id=-75947127},
    {name="Iguanosuchus", id=-632627264}, {name="Indominus Rex", id=-147892553},
    {name="Indominus Rex Gen 2", id=194436811}, {name="Indricoceros", id=1734888078},
    {name="Kaprodachtylus", id=-1078620487}, {name="Koolasaurus", id=51859746},
    {name="Labyrinthosaurus", id=-718741931}, {name="Leptostega", id=-798039628},
    {name="Limnorhynchus", id=-782527033}, {name="Liosichtodon", id=1397156379},
    {name="Mammotherium", id=-1051584817}, {name="Megarchelion", id=785006804},
    {name="Megistocurus", id=-1173248534}, {name="Metrialong", id=893259578},
    {name="Metriaphodon", id=1692405504}, {name="Nundagosaurus", id=-704664302},
    {name="Ophthacerapsis", id=-676392169}, {name="Ophiacomimus", id=-56755887},
    {name="Ostaposaurus", id=-175221467}, {name="Pachyceratops", id=121995842},
    {name="Pachygalosaurus", id=2639451}, {name="Parasaura", id=-187694959},
    {name="Pelecanipteryx", id=-60998544}, {name="Priotrodon", id=-1779841202},
    {name="Pteraquetzal", id=-365098277}, {name="Rajastega", id=1097349633},
    {name="Rhinoprotodon", id=-1265948185}, {name="Rinchicyon", id=936285626}, 
    {name="Sah Panthera", id=-1202757183}, {name="Sarcomantarx", id=-1644054745},
    {name="Scorpios Rex", id=-1515170250}, {name="Scorpios Rex Gen 2", id=-708142142},
    {name="Secodontognathus", id=-2017173346}, {name="Segnosuchus", id=-24045446},
    {name="Skoolasaurus", id=1564722760}, {name="Smithetoceras", id=-2078662216},
    {name="Spinoceratops", id=-1409718305}, {name="Spinoraptor", id=-1052162259},
    {name="Stegoceratops", id=461260072}, {name="Suchoripterus", id=1654215819},
    {name="Suprannotitan", id=-1157170275}, {name="Tapejalosaurus", id=1497467848},
    {name="Tropeogopterus", id=213283072}, {name="Tyrannolophosaur", id=1342369609},
    {name="Unayrhynchus", id=370378159}, {name="Xinathodon", id=77664121},
    {name="Yudon", id=-1925448439}, {name="Zalmonodon", id=-1705002253},
}
sortByName(dino_data["HYBRIDS 🧬"])

-- SUPER HYBRIDS
dino_data["SUPER HYBRIDS 🧬💪"] = {
    {name="Compsoraptor", id=1693196637}, {name="Dimetrocarnus", id=-1737804847}, {name="Diplosuchus", id=-336036848},
    {name="Gigakylocephalus", id=751034065}, {name="Hydraboa", id=-1054185433},
    {name="Indoraptor", id=883871771}, {name="Indoraptor Gen 2", id=-959655851},
    {name="Mammolania", id=-767652199}, {name="Megalocevia", id=-214093024}, {name="Monostegotops", id=-1994092941},
    {name="Pelecachtylus", id=-716312085}, {name="Quetzaljara", id=-1408411774},
    {name="Skoonasaurus", id=1869980874}, {name="Spinotasuchus", id=673899032},
    {name="Spinotops", id=250860212}, {name="Tapejalocephalus", id=-1018223924},
}
sortByName(dino_data["SUPER HYBRIDS 🧬💪"])

-- BOSSES
dino_data["BOSSES 😈🔥"] = {
    {name="Akupara 81", id=-735781951}, {name="Alfa 06", id=-137486411},
    {name="Behemot 93", id=-1780705807}, {name="Coloso 04", id=1464691822},
    {name="Distortus Rex", id=-358780502}, {name="Fenix 44", id=949031941},
    {name="Imperatosuchus 53", id=93499547}, {name="Juggernaut 32", id=-998063698},
    {name="Kraken 18", id=-571632332}, {name="Mortem Rex", id=519140120}, {name="Mutadon Boss (Not Playable)", id=-1109882475},
    {name="Dodo de la Muerte", id=-369086997}, {name="Omega 09", id=-1508593356},
    {name="Ouroboros 66", id=-956413745}, {name="Salamander 16", id=-1863210213},
    {name="Valkyrie 77", id=1237788383}, {name="Voragine 08", id=517337621},
    {name="Vulcano 19", id=522063944},
}
sortByName(dino_data["BOSSES 😈🔥"])

-- CATEGORY KEYS
local category_keys = {
    "CARNIVORES 🍖", "HERBIVORES 🌿", "PTEROSAURS 🕊️", "AMPHIBIANS 🐊",
    "SURFACES 🌊", "REEF 🐚", "CAVE ⛰️", "SNOW ❄️", "SAVANNAH 🌾",
    "CAVERN 🏔️", "HYBRIDS 🧬", "SUPER HYBRIDS 🧬💪", "BOSSES 😈🔥",
}

-- ============================================================
-- TRADE TYPE DEFINITIONS
-- ============================================================
local TRADE_TYPE = {
    {name="『1』🦕 Dinosaur", id=0, has_real_id=true},
    {name="『2』🏗️ Building", id=1, has_real_id=true},
    {name="『3』🎨 Decoration", id=2, has_real_id=true},
    {name="『4』🧬 DNA", id=3, has_real_id=false},
    {name="『5』🍔 Food", id=4, has_real_id=false},
    {name="『6』💰 Coin", id=5, has_real_id=false},
    {name="『7』💵 Cash", id=6, has_real_id=false},
    {name="『8』⭐ Loyalty Points", id=7, has_real_id=false},
    {name="『9』👑 Boss DNA", id=8, has_real_id=false},
    {name="『10』🎫 Amber", id=9, has_real_id=false},
    {name="『11』🧩 Fragments/Shards", id=10, has_real_id=true},
    {name="『12』🔧 Mods", id=11, has_real_id=true},
    {name="『13』🧬 S-DNA", id=12, has_real_id=true},
}

-- ============================================================
-- TRADE-SPECIFIC DATABASES
-- ============================================================

-- Buildings
local building_db = {}
building_db["COMMON"] = {
    {name="Acu Security Office", id=-2115132413},
    {name="Amazing Maze", id=-2032241996},
    {name="Badlanda Amphitheater", id=-1483492551},
    {name="Big Bite Burger Restaurant", id=1894282273},
    {name="Cloud Nine Ballon Ride", id=-1894107255},
    {name="Communication Station", id=-534281293},
    {name="Discovery Dig Site", id=1770805621},
    {name="Dizzy Dino Ride", id=77237266},
    {name="Egg Spinner Ride", id=704749173},
    {name="Extinction Roller Coaster", id=-1299151072},
    {name="Flying Ride", id=451987619},
    {name="Heliport", id=826593355},
    {name="Hologram Museum", id=-162004717},
    {name="Horizon Observatory", id=2137758808},
    {name="Ice Cream Stand", id=-1048447638},
    {name="Jungle Bean Coffee Shop", id=1148452710},
    {name="Jurassic Arcade", id=967330073},
    {name="Jurassic Drop Tower", id=1763625346},
    {name="Little Fossil Gift Shop", id=731852446},
    {name="Maintenance Facility", id=-2040279077},
    {name="Navigator Blimp Ride", id=366814250},
    {name="Party Hut", id=-994941130},
    {name="Power Generator", id=-1699182382},
    {name="Pterosauria Cineplex", id=224163545},
    {name="Revolution Ferris Wheel", id=-477328136},
    {name="Rexy Visitor Center", id=-1997164477},
    {name="Sky Point", id=1573211900},
    {name="Solar Tracker", id=-1184513118},
    {name="Speedy Go Kart Circuit", id=1405320306},
    {name="Triple Crown Hotel", id=113373905},
    {name="Wild Waterfalls", id=8991235},
}
sortByName(building_db["COMMON"])

building_db["VIP"] = {
    {name="Revenue Tower", id=627462233},
    {name="Dino of the Deep Ride", id=1740305612},
    {name="Heat Nightclub", id=-845512984},
    {name="Main Street Bistro", id=-142703287},
    {name="Natural Science Center", id=1979638064},
    {name="Pagoda Garden", id=1425214257},
    {name="Solar Greenhouse", id=-1105918349},
    {name="Supper Club", id=510034534},
    {name="Wildlive Preservation", id=-444290909},
    {name="Wind Turbine", id=-1934950112},
    {name="Zip Line Ride", id=427069590},
}
sortByName(building_db["VIP"])
local building_categories = {"COMMON", "VIP"}

-- Decorations
local deco_db = {}
deco_db["COMMON"] = {
    {name="Amber Pedestial", id=-1760676826},
    {name="Apatosaurus Fossil", id=452427227},
    {name="Apatosaurus Garden Sculpture", id=-380760941},
    {name="Bonfire", id=506389324},
    {name="Carnivorous Plant", id=203282750},
    {name="Cherry Blossom Park", id=75957830},
    {name="Daisy Bed", id=471806689},
    {name="Flowerbed", id=-1659643892},
    {name="Fountain", id=-890115442},
    {name="Gazebo", id=-1840664448},
    {name="Geyser", id=1099996274},
    {name="John Hammond Memorial", id=-252737352},
    {name="Jungle Conservation", id=-50253108},
    {name="Jurassic World Flag", id=-328316449},
    {name="Lava Crater", id=-1742472189},
    {name="Modern Arch", id=2053427703},
    {name="Mosasaurus Sculpture", id=475348004},
    {name="Mystery Cavern", id=-690934920},
    {name="Park Oasis", id=379899900},
    {name="Park of Prehistory", id=205812938},
    {name="Raptor Kitchen", id=1618114830},
    {name="Stegosaurus Garden Sculpture", id=900898259},
    {name="Tar Pit", id=-1718690042},
    {name="Triceratops Sculpture", id=-1172162672},
    {name="Tropical Boulevard", id=1067873184},
    {name="Tropical Planter", id=-896388521},
    {name="Tyrannosaurus Topiary", id=1166975718},
    {name="Velociraptor Garden Sculpture", id=-560780693},
    {name="Water Path Garden", id=-1573299598},
    {name="Wooden Bridge", id=1041157981},
}
sortByName(deco_db["COMMON"])

deco_db["VIP"] = {
    {name="Ammonite Oasis", id=504851324},
    {name="Badge Beacon", id=-852413883},
    {name="Brachiosaurus Sculpture", id=-1268232173},
    {name="Clock Tower", id=352124288},
    {name="Earth Park", id=821951616},
    {name="Indoraptor Skylight", id=266163637},
    {name="MR. DNA Statue", id=-1489370798},
    {name="Ocean Fountain", id=-1617945622},
    {name="Paradise Lagoon", id=-1085599335},
    {name="Rainforest Pavilion", id=-218378741},
    {name="Spinosaurus Skeleton", id=1805323180},
    {name="Sundial", id=-806329226},
    {name="Triceratops Exhibit", id=427738399},
}
sortByName(deco_db["VIP"])

deco_db["LIMITED"] = {
    {name="10th Anniversary", id=-258499418},
    {name="30th Anniversary Topiary", id=768852875},
    {name="4th Anniversary", id=-1289510396},
    {name="6th Anniversary", id=-746645681},
    {name="7th Anniversary", id=250203850},
    {name="8th Anniversary", id=697900031},
    {name="9th Anniversary", id=-200293766},
    {name="Amber Motorcycle", id=-1195596305},
    {name="Angel and Rebel", id=658105486},
    {name="Biosyn Fountain", id=218944938},
    {name="Blue Statue", id=-1785246481},
    {name="Blue and Beta", id=-94688805},
    {name="Booster Legacy", id=-1870782173},
    {name="Bumpy's Statue", id=1352911750},
    {name="Charlie Statue", id=-1036375985},
    {name="Commemorative Bell", id=1949226078},
    {name="D Rex Statue", id=1141984432},
    {name="Delta Statue", id=1794234147},
    {name="Dodo Easter Statue", id=-766439695},
    {name="Echo Statue", id=480622185},
    {name="Haast Statue", id=1234806743},
    {name="Incubator Egg Statue", id=-1409675954},
    {name="Jurassic Park Gates", id=-1418590269},
    {name="Jurassic Park T. Rex", id=1559759805},
    {name="Land and Sea Rival Park", id=1000892167},
    {name="Mammoth Diorama", id=100144443},
    {name="Megatherium Diorama", id=1975559997},
    {name="Nodosaurus Fossil", id=-1940619558},
    {name="Rex Rival Park", id=-1629520660},
    {name="Scorpios Rex Statue", id=-308089113},
    {name="Smilodon Diorama", id=-1845385825},
    {name="Snack Statue", id=2041039507},
    {name="Titanoboa Diorama", id=697020531},
    {name="Titanosaurus Statue", id=8748251},
}
sortByName(deco_db["LIMITED"])
local deco_categories = {"COMMON", "VIP", "LIMITED"}

-- Boss statues
local boss_statues_data = {
    {name="Akupara 81 (Gold)", id=203199187},
    {name="Akupara 81", id=-331935970},
    {name="Alfa 06 (Gold)", id=1444559527},
    {name="Alfa 06", id=-153991617},
    {name="Behemot 93 (Gold)", id=-1135756980},
    {name="Behemot 93", id=-397666220},
    {name="Coloso 04 (Gold)", id=-1536862410},
    {name="Coloso 04", id=1511097404},
    {name="D Rex", id=1141984432},
    {name="Dodo de la Muerte (Gold)", id=-2010820612},
    {name="Dodo de la Muerte", id=686633828},
    {name="Fenix 44 (Gold)", id=1897514044},
    {name="Fenix 44", id=-1809034836},
    {name="Imperatosuchus 53 (Gold)", id=1630620922},
    {name="Imperatosuchus 53", id=-2128948937},
    {name="Juggernaut 32 (Gold)", id=-365400059},
    {name="Juggernaut 32", id=169078216},
    {name="Kraken 18 (Gold)", id=-1238538682},
    {name="Kraken 18", id=1213838668},
    {name="Mortem Rex (Gold)", id=-404513622},
    {name="Mortem Rex", id=130548071},
    {name="Omega 09 (Gold)", id=1700107005},
    {name="Omega 09", id=-1479839203},
    {name="Ouroboros 66 (Gold)", id=-480609928},
    {name="Ouroboros 66", id=57795765},
    {name="Salamandra 16 (Gold)", id=948112181},
    {name="Salamandra 16", id=-660039944},
    {name="Valquiria 77 (Gold)", id=-281760963},
    {name="Valquiria 77", id=253703920},
    {name="Vortice 08 (Gold)", id=1230544733},
    {name="Vortice 08", id=-1402139955},
    {name="Vulcano 19 (Gold)", id=-158750391},
    {name="Vulcano 19", id=379729028},
}
sortByName(boss_statues_data)

-- Mods
local mod_db = {
    {name="Adrenaline Rush", id=-2121196462},
    {name="Alpha", id=25394345},
    {name="Armored Hide", id=-1890937760},
    {name="Berserk", id=-387917412},
    {name="Bind", id=1911130150},
    {name="Bleed", id=412634600},
    {name="Charge", id=-883749373},
    {name="Clone", id=-129129226},
    {name="Distraction", id=573614902},
    {name="Endurance", id=-1153828212},
    {name="Inspire", id=1899986661},
    {name="Intimidation", id=-1299204441},
    {name="Invigorate", id=1895634130},
    {name="Killer Instinct", id=-1624170551},
    {name="Mirror", id=1017243203},
    {name="Nullify", id=1988381759},
    {name="Piercing Bite", id=-1735774957},
    {name="Predation", id=-2030249909},
    {name="Protectors", id=530129420},
    {name="Rally", id=1381654457},
    {name="Randomize", id=-399102113},
    {name="Regenerate", id=-1515669511},
    {name="Shuffle", id=-1564118048},
    {name="Siphoning Bite", id=-235149091},
    {name="Spikes", id=1872723326},
    {name="Splinter", id=-760248465},
    {name="Steal", id=1760737639},
    {name="Survival", id=1288377036},
    {name="Terrify", id=104353395},
    {name="Tough Skin", id=133833796},
    {name="Toxin", id=-708689034},
    {name="Vitality", id=626880303},
    {name="Wound", id=-980908495},
    {name="Split Wound", id=1830411669},
}
sortByName(mod_db)

-- S-DNA
local sadn_db = {
    {name="Ankylosaurus", id=-543227015},
    {name="Dimetrodon", id=-59391110},
    {name="Edaphosaurus", id=-1157956613},
    {name="Edestus", id=-119647718},
    {name="Euoplocephalus", id=1884519706},
    {name="Kaprosuchus", id=1205504321},
    {name="Kentrosaurus", id=1025144099},
    {name="Meiolania", id=-2133883974},
    {name="Monolophosaurus", id=-134714335},
    {name="Sarcosuchus", id=-2121385870},
    {name="Sonorasaurus", id=-785679876},
    {name="Tapejara", id=-69653029},
    {name="Tupandactylus", id=305981254},
    {name="Velociraptor", id=-93170300},
    {name="Blue", id=-1640810987},
}
sortByName(sadn_db)

-- Resource IDs (Trade Port)
local resource_ids = {
    {name="Dinosaur", id=0}, {name="Building", id=1}, {name="Decoration", id=2},
    {name="DNA", id=3}, {name="Food", id=4}, {name="Coin", id=5}, {name="Cash", id=6},
    {name="Loyalty Points", id=7}, {name="Boss DNA", id=8}, {name="Amber", id=9},
    {name="Shards/Fragments", id=10}, {name="Mods", id=11}, {name="S-DNA", id=12},
}

-- Resource values (for search)
local resource_values = {
    {name="Food / DNA / Cash / Coins / B-DNA / VIP", id=377287197},
    {name="XP", id=-210600260},
    {name="S-DNA", id=2010228124},
}

-- Fragment data (Heroic dinos)
local fragment_data = {
    {dino="Triceratops", id=-670191440, mission=5, hj="1769100302;1634887011", jj="1769100302;1634887011"},
    {dino="Postosuchus", id=2059535625, mission=5, hj="1936674830;1970499444", jj="1936674830;1970499444"},
    {dino="Dilophosaurus", id=428628137, mission=5, hj="1818838030;1869115503", jj="1818838030;1869115503"},
    {dino="Pteranodon", id=-779586877, mission=5, hj="1702121486;1869504882", jj="1702121486;1869504882"},
    {dino="Blue", id=-1640810987, mission=5, hj="1970029070;1145324645", jj="1970029070;1145324645"},
    {dino="Rexy", id=1019074437, mission=5, hj="2019906062;1145324665", jj="2019906062;1145324665"},
    {dino="Smoothie", id=-1985032250, mission=5, hj="1869435662;1768453231", jj="1869435662;1768453231"},
    {dino="Gallimimus", id=1365354040, mission=5, hj="N/A", jj="N/A"},
    {dino="Alanqa", id=669609303, mission=5, hj="N/A", jj="N/A"},
    {dino="Purussaurus", id=1387652168, mission=5, hj="N/A", jj="N/A"},
    {dino="Spinosaurus", id=-1232845953, mission=5, hj="N/A", jj="N/A"},
}

-- Loyalty reward types
local loyalty_rewards = {
    {name="🍔 Food", id=0}, {name="🧬 DNA", id=1}, {name="💰 Coins", id=2},
    {name="💵 Cash", id=3}, {name="⭐ Loyalty Points", id=4},
}

-- Admin test dinos (Brawlasaurus - NEW ACCOUNT ONLY)
local admin_test_dinos = {
    {name="⚠️ Allosaurus (Brown)", id=2092012817},
    {name="⚠️ Ankylosaurus (Blue)", id=1314336660},
    {name="⚠️ Ankylosaurus (Red)", id=-1489728863},
    {name="⚠️ Ankylodocus (Beige)", id=-1408633333},
    {name="⚠️ Carno (Pink)", id=-1634015379},
    {name="⚠️ Cernoraptor (Blue)", id=-1730238124},
    {name="⚠️ Corythosaurus (Red)", id=150763225},
    {name="⚠️ Indominus (Green)", id=1706241548},
    {name="⚠️ Indominus (Orange)", id=313794202},
    {name="⚠️ Ostafrikasaurus (Sky)", id=210583644},
    {name="⚠️ Spinoraptor (Sky)", id=15221437},
    {name="⚠️ Spinosaurus (Orange)", id=-555885856},
    {name="⚠️ Stegosaurus (Blue)", id=506465432},
    {name="⚠️ Stegosaurus (Yellow)", id=1851455511},
    {name="⚠️ Triceratops (Beige)", id=994391662},
    {name="⚠️ Triceratops (Blue)", id=-769223845},
    {name="⚠️ Tyrannosaurus (Orange)", id=-1029800079},
    {name="⚠️ Tyrannosaurus (Pink)", id=-1248243737},
    {name="⚠️ Tyrannosaurus (Red)", id=1536634571},
    {name="⚠️ Tyrannosaurus (Yellow)", id=738056772},
    {name="⚠️ Velociraptor (Golden)", id=-858557913},
    {name="⚠️ Velociraptor (Red)", id=-1128692056},
    {name="⚠️ Velociraptor (Yellow)", id=632346386},
}
sortByName(admin_test_dinos)

-- ============================================================
-- UI HELPERS
-- ============================================================
function showItemList(title, items, has_back)
    local list = {}
    for i, item in ipairs(items) do
        table.insert(list, i .. ". " .. item.name)
    end
    if has_back then table.insert(list, "← Back") end
    while true do
        local ch = gg.choice(list, nil, title)
        if ch == nil then standby()
        elseif has_back and ch == #list then return nil
        else return items[ch] end
    end
end

-- ============================================================
-- SEARCH HELPERS (shared)
-- ============================================================
function searchInList(title, list)
    while true do
        local result = gg.prompt({ "🔍 Enter name (or part):" }, { "" }, { "text" })
        if result == nil then return nil end
        local query = result[1]:lower()
        if query == "" then
            gg.alert("⚠️ Please enter a name!")
        else
            local matches = {}
            for _, item in ipairs(list) do
                if item.name:lower():find(query, 1, true) then
                    table.insert(matches, item)
                end
            end
            if #matches == 0 then
                gg.alert("✖️ Nothing found matching:\n\"" .. result[1] .. "\"")
            else
                local display = {}
                for i, m in ipairs(matches) do
                    table.insert(display, i .. ". " .. m.name)
                end
                table.insert(display, "← Back")
                while true do
                    local ch = gg.choice(display, nil,
                        title .. ": \"" .. result[1] .. "\" (" .. #matches .. " found)")
                    if ch == nil then standby()
                    elseif ch == #display then break
                    else return matches[ch] end
                end
            end
        end
    end
end

function searchDinoByName(prompt_title)
    while true do
        local result = gg.prompt({ "🔍 Enter dino name (or part):" }, { "" }, { "text" })
        if result == nil then return nil end
        local query = result[1]:lower()
        if query == "" then
            gg.alert("⚠️ Please enter a name!")
        else
            local matches, match_cats = {}, {}
            for _, cat_key in ipairs(category_keys) do
                local list = dino_data[cat_key]
                if list then
                    for _, dino in ipairs(list) do
                        if dino.name:lower():find(query, 1, true) then
                            table.insert(matches, dino)
                            table.insert(match_cats, cat_key)
                        end
                    end
                end
            end
            if #matches == 0 then
                gg.alert("✖️ No dinosaur found matching:\n\"" .. result[1] .. "\"")
            else
                local display = {}
                for i, m in ipairs(matches) do
                    table.insert(display, i .. ". " .. m.name .. "  [" .. match_cats[i] .. "]")
                end
                table.insert(display, "← Back")
                while true do
                    local ch = gg.choice(display, nil,
                        prompt_title .. ": \"" .. result[1] .. "\" (" .. #matches .. " found)")
                    if ch == nil then standby()
                    elseif ch == #display then break
                    else return matches[ch] end
                end
            end
        end
    end
end

-- Dino picker: search first, then category browse
function pickDino(prompt_title)
    local items = { "🔍 Search dino by name..." }
    for _, k in ipairs(category_keys) do table.insert(items, k) end
    table.insert(items, "🏠 Back to Main Menu")
    while true do
        local ch = gg.choice(items, nil, prompt_title)
        if ch == nil then standby()
        elseif ch == #items then return "EXIT"
        elseif ch == 1 then
            local dino = searchDinoByName("🔍 SEARCH DINO")
            if dino then return dino end
        else
            local cat = items[ch]
            local dino = showItemList(cat, dino_data[cat], true)
            if dino then return dino end
        end
    end
end

function openReferenceItem(d)
    local actions = { "📋 Copy ID: " .. d.id, "← Back" }
    local sel = gg.choice(actions, nil, "📌 " .. d.name)
    if sel == nil then standby()
    elseif sel == 1 then
        gg.copyText(tostring(d.id))
        gg.toast("✔️ Copied: " .. d.name .. " (ID: " .. d.id .. ")")
        print("📋 Copied to clipboard: " .. d.id)
    end
end

-- ============================================================
-- DINO HACK FUNCTIONS
-- ============================================================
-- ============================================================
-- SELECT CATEGORY OR SEARCH DINOSAUR BY NAME
-- Return: string (category) | table {name, id} | nil (back) | "EXIT"
-- ============================================================
function selectCategoryOrSearch()
    local items = {}
    for _, k in ipairs(category_keys) do table.insert(items, k) end
    table.insert(items, "🔍 Search by name...")
    table.insert(items, "← Back to Main Menu")
    
    while true do
        local choice = gg.choice(items, nil, "📂 SELECT DINOSAUR CATEGORY")
        if choice == nil then standby()
        elseif choice == #items then return nil  -- Back to Main Menu
        elseif choice == #items - 1 then
            -- ========== SEARCH ==========
            local result = gg.prompt({"🔍 Enter dinosaur name (or part):"}, {""}, {"text"})
            if result == nil then -- cancel, back to category list
                -- loop again
            else
                local query = result[1]:lower()
                if query == "" then
                    gg.alert("⚠️ Please enter a name!")
                else
                    local matches = {}
                    local match_cats = {}
                    for _, cat_key in ipairs(category_keys) do
                        local list = dino_data[cat_key]
                        if list then
                            for _, dino in ipairs(list) do
                                if dino.name:lower():find(query, 1, true) then
                                    table.insert(matches, dino)
                                    table.insert(match_cats, cat_key)
                                end
                            end
                        end
                    end
                    
                    if #matches == 0 then
                        gg.alert("✖️ No dinosaurs found matching:\n\"" .. result[1] .. "\"")
                    else
                        local display = {}
                        for i, m in ipairs(matches) do
                            table.insert(display, i .. ". " .. m.name .. "  [" .. match_cats[i] .. "]")
                        end
                        table.insert(display, "← Back")
                        
                        while true do
                            local ch = gg.choice(display, nil, "🔍 Search: \"" .. result[1] .. "\" (" .. #matches .. " found)")
                            if ch == nil then standby()
                            elseif ch == #display then break  -- back to search prompt
                            else
                                return matches[ch]  -- ⬅️ RETURN DINO OBJECT DIRECTLY
                            end
                        end
                    end
                end
            end
            -- ========== END SEARCH ==========
        else
            return items[choice]  -- Return category name string
        end
    end
end

function selectDinosaur(category_name, prompt_title)
    local dino_list = dino_data[category_name]
    if not dino_list then gg.alert("Category not found!"); return nil end
    while true do
        local names = { "🔍 Search dino by name..." }
        for i, d in ipairs(dino_list) do table.insert(names, i .. ". " .. d.name) end
        table.insert(names, "← Back to categories")
        table.insert(names, "🏠 Back to Main Menu")
        local choice = gg.choice(names, nil, prompt_title)
        if choice == nil then standby()
        elseif choice == #names then return "EXIT"
        elseif choice == #names - 1 then return nil
        elseif choice == 1 then
            local dino = searchDinoByName("🔍 SEARCH DINO")
            if dino then return dino end
        else
            return dino_list[choice - 1]
        end
    end
end

function editSavedAddresses(new_id, new_level)
    if saved.id_addr == nil or saved.lvl_addr == nil then
        gg.alert("✖️ No saved addresses.\nRun first-time hack first.")
        return false
    end
    gg.setVisible(false)
    local edits = {
        { address = saved.id_addr, flags = saved.flags, value = new_id },
        { address = saved.lvl_addr, flags = saved.flags, value = new_level }
    }
    gg.setValues(edits)
    gg.setVisible(true)
    print("⚡ INSTANT EDIT: ID → " .. new_id .. ", Level → " .. new_level)
    gg.toast("✔️ INSTANT EDIT! Dino changed!")
    return true
end

function firstTimeHack(dino1, level1, dino2, level2)
    print("")
    print("========================================")
    print("FIRST TIME HACK - Searching pattern...")
    print("Special Offer: " .. dino1.name .. " | Level: " .. level1)
    print("Target:        " .. dino2.name .. " | Level: " .. level2)
    print("========================================")
    gg.setVisible(false)
    local search_pattern = "5;1;" .. dino1.id .. ";" .. level1 .. ":13"
    print("🔍 Searching: " .. search_pattern)
    gg.clearResults()
    setRegions() -- OPTIMIZED: Only scan game-relevant memory
    gg.searchNumber(search_pattern, gg.TYPE_DWORD, false, nil, nil, nil, 0)
    local count = gg.getResultsCount()
    gg.setVisible(true)
    print("📊 Found " .. count .. " result(s)")
    if count > 0 then
        local results = gg.getResults(count)
        local edited_data = {}
        local id_edited = false; local level_edited = false
        for _, v in ipairs(results) do
            if v.value == dino1.id then
                saved.id_addr = v.address; saved.flags = v.flags
                table.insert(edited_data, { address = v.address, flags = v.flags, value = dino2.id })
                id_edited = true
            elseif v.value == level1 then
                saved.lvl_addr = v.address; saved.flags = v.flags
                table.insert(edited_data, { address = v.address, flags = v.flags, value = level2 })
                level_edited = true
            end
        end
        if #edited_data > 0 then
            gg.setVisible(false); gg.setValues(edited_data); gg.clearResults(); gg.setVisible(true)
        end
        if id_edited and level_edited then
            -- Save the first special offer data for the reset/revert feature
            saved.first_dino_id = dino1.id
            saved.first_level = level1
            gg.toast("✔️ SUCCESS! " .. dino2.name .. " Lv." .. level2)
            gg.alert("✔️ SUCCESS!\n\n" .. dino2.name .. " Level " .. level2 .. "\nQuick Hack is now [READY].")
            return true
        else
            local msg = "⚠️ Incomplete:\n"
            if not id_edited then msg = msg .. "- ID not found\n" end
            if not level_edited then msg = msg .. "- Level not found\n" end
            msg = msg .. "\nVerify special offer dino is in the shop."
            gg.alert(msg); return false
        end
    else
        gg.alert("✖️ FAILED!\n\nNo search results.\nCheck special offer availability.")
        return false
    end
end

function doFirstTimeHack()
    local dino1 = pickDino("INPUT 1 - Select SPECIAL OFFER Dino")
    if dino1 == nil or dino1 == "EXIT" then return end
    local level1 = getNumber("Enter SPECIAL OFFER level:", 10)

    local dino2 = pickDino("INPUT 2 - Select TARGET Dino")
    if dino2 == nil or dino2 == "EXIT" then return end
    local level2 = getNumber("Enter desired level (Max 40):", 40)

    local success = firstTimeHack(dino1, level1, dino2, level2)
    if not success then saved.id_addr = nil; saved.lvl_addr = nil; saved.flags = nil end
end

function doQuickHack()
    if saved.id_addr == nil or saved.lvl_addr == nil then
        gg.alert("✖️ QUICK HACK LOCKED\n\nNo saved addresses.\nRun 'Hack Dinosaur' first time to unlock.")
        return
    end
    local dino2 = pickDino("QUICK - Select TARGET Dino")
    if dino2 == nil or dino2 == "EXIT" then return end
    local level2 = getNumber("Enter desired level (Max 40):", 40)
    if editSavedAddresses(dino2.id, level2) then
        gg.alert("✔️ INSTANT SUCCESS!\n\n" .. dino2.name .. " Level " .. level2)
    end
end

function doResetDino()
    if saved.id_addr == nil or saved.lvl_addr == nil then
        gg.alert("✖️ No saved addresses to reset.")
        return
    end
    
    -- Look up the special offer dino name from the database
    local first_name = "Unknown"
    if saved.first_dino_id ~= nil then
        for _, cat_key in ipairs(category_keys) do
            local list = dino_data[cat_key]
            if list then
                for _, dino in ipairs(list) do
                    if dino.id == saved.first_dino_id then
                        first_name = dino.name
                        break
                    end
                end
            end
            if first_name ~= "Unknown" then break end
        end
    end
    
    local msg = "🔄 RESET DINOSAUR?\n\n"
    if saved.first_dino_id ~= nil and saved.first_level ~= nil then
        msg = msg .. "This will REVERT the current dino back to:\n" ..
                     "🦕 " .. first_name .. "\n" ..
                     "📊 Level " .. saved.first_level .. "\n\n" ..
                     "Quick Hack will be [LOCKED] afterwards."
    else
        msg = msg .. "Next hack will need Special Offer again."
    end
    
    while true do
        local confirm = gg.choice({"✔️ Yes, revert to special offer", "✖️ Cancel"}, nil, msg)
        if confirm == nil then standby()
        elseif confirm == 1 then
            -- Write back the ORIGINAL special offer values to memory
            if saved.first_dino_id ~= nil and saved.first_level ~= nil then
                gg.setVisible(false)
                gg.setValues({
                    { address = saved.id_addr, flags = saved.flags, value = saved.first_dino_id },
                    { address = saved.lvl_addr, flags = saved.flags, value = saved.first_level }
                })
                gg.setVisible(true)
                gg.toast("🔄 Reverted to " .. first_name .. " Lv." .. saved.first_level)
            end
            -- Show the alert BEFORE clearing the data
            gg.alert("🔄 RESET DONE!\n\n" ..
                     "Dino reverted to:\n" ..
                     first_name .. " | Level " .. tostring(saved.first_level) .. "\n\n" ..
                     "Quick Hack is now [LOCKED].")
            
            -- Clear all saved data
            saved.id_addr = nil
            saved.lvl_addr = nil
            saved.flags = nil
            saved.first_dino_id = nil
            saved.first_level = nil
            return
        else
            return
        end
    end
end

function showDinoHowToUse()
    gg.alert([[
❔ HACK DINOSAUR - HOW TO USE:

[FIRST TIME - SPECIAL OFFER REQUIRED]
1. Find a special offer dino in the game
2. Note the name & level
3. Select "Hack Dino [first time]"
4. Enter the special offer dino & level
5. Enter the target dino & level you want
6. Script auto searches & replaces
7. Address saved for Quick Hack

[QUICK HACK - AFTER FIRST TIME]
1. Just select the target dino & level
2. Instant edit, no re-search needed!

[RESET DINO]
1. Clear saved addresses
2. Return to first time mode

⚠️ Max normal dino level: 40
    ]])
end

-- ============================================================
-- REWARD HACK FUNCTIONS
-- ============================================================
-- Record layout: [377287197][101][type_id][amount]
local REWARD_GAP = 48
local REWARD_RANGES = {13, 20, 32, 48, 64}

function findRewardBlocks(results, type_id, amount)
    table.sort(results, function(a, b) return a.address < b.address end)
    local hits = {}
    for i = 1, #results - 3 do
        local a, b, c, d = results[i], results[i + 1], results[i + 2], results[i + 3]
        if a.value == 377287197 and b.value == 101 and c.value == type_id and d.value == amount
           and (d.address - a.address) <= REWARD_GAP then
            table.insert(hits, d)
        end
    end
    return hits
end

function doHackRewardByType(reward_index)
    local selected_reward = loyalty_rewards[reward_index]

    gg.alert("📌 INSTRUCTION\n\n1. Open a loyalty pack in the game\n2. Note the CURRENT amount shown\n3. Enter that amount and the DESIRED amount\n\nKeep the pack open until the script finishes.")

    local res = getNumbers(
        { "CURRENT amount (what's shown):", "DESIRED amount (what you want):" },
        { 500, 999999 })
    local cur = math.floor(tonumber(res[1]) or 0)
    local tgt = math.floor(tonumber(res[2]) or 0)
    if cur <= 0 or tgt <= 0 then gg.alert("✖️ Invalid amount."); return end

    local base = "377287197;101;" .. intStr(selected_reward.id) .. ";" .. intStr(cur)
    print("")
    print("========================================")
    print("HACKING " .. selected_reward.name .. "...")
    print("Current: " .. intStr(cur) .. " → Target: " .. intStr(tgt))
    print("========================================")

    gg.setVisible(false)
    gg.clearResults()
    setRegions()

    local count = 0
    for _, r in ipairs(REWARD_RANGES) do
        local pat = base .. ":" .. r
        print("🔍 " .. pat)
        gg.searchNumber(pat, gg.TYPE_DWORD, false, nil, nil, nil, 0)
        count = gg.getResultsCount()
        print("   → " .. count)
        if count > 0 then break end
        gg.clearResults()
    end

    if count == 0 then
        print("⚠️ Retry ALL regions...")
        setAllRanges()
        gg.searchNumber(base .. ":64", gg.TYPE_DWORD, false, nil, nil, nil, 0)
        count = gg.getResultsCount()
        print("   → " .. count)
    end

    if count == 0 then
        gg.setVisible(true)
        gg.alert("✖️ FAILED!\n\nNo results for:\n" .. base ..
            "\n\nMake sure the pack is open and the amount matches.")
        return
    end

    local results = gg.getResults(count)
    gg.clearResults()
    local hits = findRewardBlocks(results, selected_reward.id, cur)

    if #hits == 0 then
        gg.setVisible(true)
        gg.alert("⚠️ Found " .. count .. " value(s), but the record block did not match.\n\nRecheck the amount and the chosen type.")
        return
    end

    gg.setVisible(true)
    if #hits > 1 then
        local c = gg.choice({ "✔️ Edit all (" .. #hits .. " hits)", "✖️ Cancel" }, nil,
            "⚠️ Found " .. #hits .. " matching record(s).")
        if c ~= 1 then return end
        gg.setVisible(false)
    end

    local edits = {}
    for _, h in ipairs(hits) do
        table.insert(edits, { address = h.address, flags = h.flags, value = tgt })
    end
    gg.setValues(edits)
    gg.setVisible(true)
    print("✔️ " .. #hits .. " value(s) edited: " .. intStr(cur) .. " → " .. intStr(tgt))
    gg.toast("✔️ " .. selected_reward.name .. " HACKED!")
    gg.alert("✔️ SUCCESS!\n\n" .. selected_reward.name .. "\n" .. intStr(cur) .. " → " .. intStr(tgt) .. "\n\nGo claim the pack now.")
end

function showRewardHowToUse()
    gg.alert([[
❔ CARD & LOYALTY PACK REWARDS:

1. Open a loyalty/card pack in the game
2. Note the CURRENT amount shown
3. Pick the resource you want to hack
4. One prompt asks for BOTH numbers:
   - current amount
   - desired amount
5. Script searches & edits
6. Go back to the game, claim the pack

⚠️ Pack must stay open and claimable
    ]])
end

-- ============================================================
-- TRADE HARBOR FUNCTIONS
-- ============================================================
function selectTradeType(prompt)
    local names = {}
    for _, t in ipairs(TRADE_TYPE) do table.insert(names, t.name) end
    table.insert(names, "← Back")
    while true do
        local ch = gg.choice(names, nil, prompt)
        if ch == nil then standby()
        elseif ch == #names then return nil
        else return TRADE_TYPE[ch] end
    end
end

function selectRealID(trade_type_id)
    if trade_type_id == 0 then
        local cat_names = { "🔍 Search dino by name..." }
        for _, c in ipairs(category_keys) do table.insert(cat_names, c) end
        table.insert(cat_names, "← Back")
        while true do
            local ch = gg.choice(cat_names, nil, "📂 SELECT DINO (or search)")
            if ch == nil then standby()
            elseif ch == #cat_names then return nil
            elseif ch == 1 then
                local dino = searchDinoByName("🔍 SEARCH DINO")
                if dino then return dino end
            else
                local cat = cat_names[ch]
                local dino = showItemList(cat, dino_data[cat], true)
                if dino then return dino end
            end
        end
    elseif trade_type_id == 1 then
        local cat_names = { "🔍 Search building by name..." }
        for _, c in ipairs(building_categories) do table.insert(cat_names, c) end
        table.insert(cat_names, "← Back")
        while true do
            local ch = gg.choice(cat_names, nil, "📂 SELECT BUILDING (or search)")
            if ch == nil then standby()
            elseif ch == #cat_names then return nil
            elseif ch == 1 then
                local all = {}
                for _, c in ipairs(building_categories) do
                    for _, b in ipairs(building_db[c]) do table.insert(all, b) end
                end
                local item = searchInList("BUILDINGS", all)
                if item then return item end
            else
                local cat = cat_names[ch]
                local item = showItemList(cat .. " BUILDINGS", building_db[cat], true)
                if item then return item end
            end
        end
    elseif trade_type_id == 2 then
        local cat_names = { "🔍 Search decoration by name...", "🔍 Search boss statue by name..." }
        for _, c in ipairs(deco_categories) do table.insert(cat_names, c) end
        table.insert(cat_names, "BOSS STATUES")
        table.insert(cat_names, "← Back")
        while true do
            local ch = gg.choice(cat_names, nil, "📂 SELECT DECO (or search)")
            if ch == nil then standby()
            elseif ch == #cat_names then return nil
            elseif ch == 1 then
                local all = {}
                for _, c in ipairs(deco_categories) do
                    for _, d in ipairs(deco_db[c]) do table.insert(all, d) end
                end
                local item = searchInList("DECORATIONS", all)
                if item then return item end
            elseif ch == 2 then
                local item = searchInList("BOSS STATUES", boss_statues_data)
                if item then return item end
            else
                local cat = cat_names[ch]
                if cat == "BOSS STATUES" then
                    local item = showItemList("BOSS STATUES", boss_statues_data, true)
                    if item then return item end
                else
                    local item = showItemList(cat .. " DECORATIONS", deco_db[cat], true)
                    if item then return item end
                end
            end
        end
    elseif trade_type_id == 10 then
        local shard_list = {}
        for _, f in ipairs(fragment_data) do
            table.insert(shard_list, {name="🧩 " .. f.dino .. " (Heroic Fragment)", id=f.id})
        end
        table.insert(shard_list, {name="🔍 Other dino - search by name", id=nil})
        table.insert(shard_list, {name="📂 Other Dino...", id=nil})
        table.insert(shard_list, {name="← Back", id=nil})

        while true do
            local names = {}
            for _, s in ipairs(shard_list) do table.insert(names, s.name) end
            local ch = gg.choice(names, nil, "🧩 SELECT SHARDS/FRAGMENTS")
            if ch == nil then standby()
            elseif ch == #shard_list then return nil
            elseif ch == #shard_list - 1 then
                local cat_names = {}
                for _, c in ipairs(category_keys) do table.insert(cat_names, c) end
                table.insert(cat_names, "← Back")
                while true do
                    local cch = gg.choice(cat_names, nil, "📂 SELECT DINO CATEGORY FOR SHARDS")
                    if cch == nil then standby()
                    elseif cch == #cat_names then break
                    else
                        local item = showItemList(category_keys[cch], dino_data[category_keys[cch]], true)
                        if item then return item end
                    end
                end
            elseif ch == #shard_list - 2 then
                local dino = searchDinoByName("🔍 SEARCH DINO (SHARDS)")
                if dino then return dino end
            else
                return shard_list[ch]
            end
        end
    elseif trade_type_id == 11 then
        local ch = gg.choice({ "🔍 Search mod by name...", "📋 Browse all mods", "← Back" }, nil, "🔧 MODS")
        if ch == 1 then
            return searchInList("MODS", mod_db)
        elseif ch == 2 then
            return showItemList("SELECT MOD", mod_db, true)
        end
        return nil
    elseif trade_type_id == 12 then
        local ch = gg.choice({ "🔍 Search S-DNA by name...", "📋 Browse all S-DNA", "← Back" }, nil, "🧬 S-DNA")
        if ch == 1 then
            return searchInList("S-DNA", sadn_db)
        elseif ch == 2 then
            return showItemList("SELECT S-DNA", sadn_db, true)
        end
        return nil
    end
    return nil
end

function getCurrentSide(prompt_prefix, side_label)
    local ttype = selectTradeType(prompt_prefix .. " - CURRENT " .. side_label)
    if ttype == nil then return nil end
    local value = getNumber("Enter CURRENT " .. side_label .. " VALUE:", 100)
    local real_id = 0
    if ttype.has_real_id then
        local real_item = selectRealID(ttype.id)
        if real_item == nil then return nil end
        real_id = real_item.id
    end
    return { type = ttype.id, value = value, real_id = real_id, type_name = ttype.name }
end

function getTargetGive(current)
    local target_value = getNumber("TARGET VALUE for " .. current.type_name .. " (current: " .. current.value .. "):", 1)
    return { type = current.type, value = target_value, real_id = current.real_id, type_name = current.type_name }
end

function getTargetReceive(current)
    gg.alert("📌 TARGET RECEIVE\n\nNow pick a NEW TYPE for RECEIVE.\nCan be different from current!\n\nExample:\nCurrent: LP\nTarget: Dino\n\nOr keep LP but increase the value.")
    local ttype = selectTradeType("🎯 TARGET RECEIVE - SELECT TYPE")
    if ttype == nil then return nil end
    local target_value = getNumber("TARGET VALUE for " .. ttype.name .. ":", current.value)
    local real_id = 0
    if ttype.has_real_id then
        local real_item = selectRealID(ttype.id)
        if real_item == nil then gg.alert("⚠️ Must select a specific item for " .. ttype.name); return nil end
        real_id = real_item.id
    end
    return { type = ttype.id, value = target_value, real_id = real_id, type_name = ttype.name }
end

function executeTradeHack(curr_give, curr_recv, tgt_give, tgt_recv)
    local search_pattern = curr_give.type .. ";" .. curr_give.value .. ";" .. curr_give.real_id .. ";" ..
                           curr_recv.type .. ";" .. curr_recv.value .. ";" .. curr_recv.real_id .. ";5:25"
    local target_pattern = tgt_give.type .. ";" .. tgt_give.value .. ";" .. tgt_give.real_id .. ";" ..
                           tgt_recv.type .. ";" .. tgt_recv.value .. ";" .. tgt_recv.real_id .. ";5:25"
    print("")
    print("========================================")
    print("🔍 SEARCH PATTERN (CURRENT):")
    print("   " .. search_pattern)
    print("🎯 TARGET PATTERN:")
    print("   " .. target_pattern)
    print("========================================")
    local confirm = gg.choice({"✔️ Execute!","✖️ Cancel"}, nil,
        "CONFIRM TRADE HACK\n\n🔍 SEARCH: " .. search_pattern .. "\n🎯 TARGET: " .. target_pattern)
    if confirm ~= 1 then return false end
    gg.setVisible(false); gg.clearResults()
    setRegions() -- OPTIMIZED: Only scan game-relevant memory
    gg.searchNumber(search_pattern, gg.TYPE_DWORD, false, nil, nil, nil, 0)
    local count = gg.getResultsCount()
    gg.setVisible(true)
    print("📊 Found " .. count .. " result(s)")
    if count == 0 then
        gg.alert("✖️ FAILED!\n\nNo results found.\n\nCheck:\n1. Trade Harbor open with Custom Trade\n2. Values match game\n3. Pattern: " .. search_pattern)
        return false
    end
    local results = gg.getResults(count)
    local edited_give = 0; local edited_recv = 0
    gg.setVisible(false)
    for _, v in ipairs(results) do
        if v.value == curr_give.value then
            gg.setValues({ { address = v.address, flags = v.flags, value = tgt_give.value } })
            edited_give = edited_give + 1
        end
        if v.value == curr_recv.value then
            gg.setValues({ { address = v.address, flags = v.flags, value = tgt_recv.value } })
            edited_recv = edited_recv + 1
        end
    end
    for _, v in ipairs(results) do
        if v.value == curr_recv.type then
            gg.setValues({ { address = v.address, flags = v.flags, value = tgt_recv.type } })
        end
        if v.value == curr_recv.real_id then
            gg.setValues({ { address = v.address, flags = v.flags, value = tgt_recv.real_id } })
        end
    end
    gg.clearResults(); gg.setVisible(true)
    if edited_give > 0 or edited_recv > 0 then
        gg.toast("✔️ TRADE HACKED!")
        gg.alert("✔️ TRADE HACK SUCCESS!\n\n" ..
            "📤 GIVE: " .. curr_give.type_name .. " " .. curr_give.value .. " → " .. tgt_give.value .. "\n" ..
            "📥 RECEIVE: " .. curr_recv.type_name .. " " .. curr_recv.value .. " → " .. tgt_recv.type_name .. " " .. tgt_recv.value .. "\n\n" ..
            "Go back to game → CONFIRM trade!")
        return true
    else
        gg.alert("⚠️ No values edited.\nPattern might need adjustment.")
        return false
    end
end

function doGuidedTrade()
    gg.alert("📌 NOTE\n\nMake sure Trade Harbor → Custom Trade is open.\nNote the values shown in the game.\n\nPress OK to continue.")
    local curr_give = getCurrentSide("📤 STEP 1", "GIVE")
    if curr_give == nil then return end
    local curr_recv = getCurrentSide("📥 STEP 2", "RECEIVE")
    if curr_recv == nil then return end
    local c = gg.choice({"✔️ Continue to TARGET","✖️ Cancel"}, nil,
        "📊 CURRENT TRADE:\n\n📤 GIVE: " .. curr_give.type_name .. " x" .. curr_give.value ..
        "\n📥 RECEIVE: " .. curr_recv.type_name .. " x" .. curr_recv.value)
    if c == 1 then
        local tgt_give = getTargetGive(curr_give)
        local tgt_recv = getTargetReceive(curr_recv)
        if tgt_recv == nil then return end
        executeTradeHack(curr_give, curr_recv, tgt_give, tgt_recv)
    end
end

-- ============================================================
-- FAST TRADES
-- ============================================================
-- Trade record (6 DWORD):
--  +0 give type | +4 give value | +8 give real_id
--  +12 recv type | +16 recv value | +20 recv real_id
-- Hanya sisi GIVE yang dicari, sisi RECEIVE ditimpa by position.

local TRADE_RANGES = {16, 24, 32, 48}

function readTradeBlock(addr)
    local req = {}
    for i = 0, 5 do
        table.insert(req, { address = addr + i * 4, flags = gg.TYPE_DWORD })
    end
    return gg.getValues(req)
end

function verifyTradeBlock(addr, give_id, give_real, cur_val, recv_type_id)
    local v = readTradeBlock(addr)
    if not v or #v < 6 then return nil end
    if v[1].value ~= give_id then return nil end
    if v[2].value ~= cur_val then return nil end
    if v[3].value ~= give_real then return nil end
    if v[4].value ~= recv_type_id then return nil end
    if v[5].value <= 0 then return nil end
    return v
end

function doFastTrade()
    gg.alert("⚡ FAST TRADE\n\n1. Open Trade Harbor → Custom Trade\n2. Pick the trade you want to hack\n3. Keep it open until the script finishes\n\nPress OK to continue.")

    local give = selectTradeType("📤 GIVE - SELECT CURRENT TYPE")
    if give == nil then return end
    local recv_cur = selectTradeType("📥 RECEIVE - SELECT CURRENT TYPE")
    if recv_cur == nil then return end

    local give_real = 0
    if give.has_real_id then
        local item = selectRealID(give.id)
        if item == nil then return end
        give_real = item.id
    end

    local res = getNumbers({ "CURRENT GIVE amount:", "TARGET GIVE amount:" }, { 100, 1 })
    local cur_val = math.floor(tonumber(res[1]) or 0)
    local tgt_val = math.floor(tonumber(res[2]) or 0)
    if cur_val <= 0 or tgt_val <= 0 then gg.alert("✖️ Invalid give amount."); return end

    gg.alert("🎯 CONVERT INTO\n\nNow choose what this trade should turn into.\nIt does NOT have to be the same type.")
    local recv_tgt = selectTradeType("🎯 RECEIVE - SELECT TARGET TYPE")
    if recv_tgt == nil then return end

    local recv_tgt_real = 0
    if recv_tgt.has_real_id then
        local item = selectRealID(recv_tgt.id)
        if item == nil then return end
        recv_tgt_real = item.id
    end

    local tgt_recv = math.floor(tonumber(getNumber("TARGET RECEIVE amount:", 1)) or 0)
    if tgt_recv <= 0 then gg.alert("✖️ Invalid receive amount."); return end

    local pattern = give.id .. ";" .. intStr(cur_val) .. ";" .. intStr(give_real)
    print("")
    print("========================================")
    print("FAST TRADE")
    print("GIVE : " .. give.name .. " " .. intStr(cur_val) .. " → " .. intStr(tgt_val))
    print("INTO : " .. recv_tgt.name .. " " .. intStr(tgt_recv))
    print("Pattern: " .. pattern)
    print("========================================")

    gg.setVisible(false)
    gg.clearResults()
    setRegions()

    local count = 0
    for _, r in ipairs(TRADE_RANGES) do
        local pat = pattern .. ":" .. r
        print("🔍 " .. pat)
        gg.searchNumber(pat, gg.TYPE_DWORD, false, nil, nil, nil, 0)
        count = gg.getResultsCount()
        print("   → " .. count)
        if count > 0 then break end
        gg.clearResults()
    end

    if count == 0 then
        gg.setVisible(true)
        gg.alert("✖️ FAILED!\n\nNo results for:\n" .. pattern ..
            "\n\nCheck:\n1. Custom Trade is open\n2. Current values match the game\n3. Selected types are correct")
        return
    end

    local results = gg.getResults(count)
    gg.clearResults()
    table.sort(results, function(a, b) return a.address < b.address end)

    local hits = {}
    for _, v in ipairs(results) do
        local blk = verifyTradeBlock(v.address, give.id, give_real, cur_val, recv_cur.id)
        if blk then table.insert(hits, blk) end
    end

    if #hits == 0 then
        gg.setVisible(true)
        gg.alert("⚠️ Found " .. count .. " value(s), but no full trade block matched.\n\nRecheck the current values and the receive type.")
        return
    end

    gg.setVisible(true)
    if #hits > 1 then
        local c = gg.choice({ "✔️ Edit all (" .. #hits .. " blocks)", "✖️ Cancel" }, nil,
            "⚠️ Found " .. #hits .. " trade block(s).")
        if c ~= 1 then return end
        gg.setVisible(false)
    end

    local edits = {}
    for _, blk in ipairs(hits) do
        table.insert(edits, { address = blk[2].address, flags = blk[2].flags, value = tgt_val })
        table.insert(edits, { address = blk[4].address, flags = blk[4].flags, value = recv_tgt.id })
        table.insert(edits, { address = blk[5].address, flags = blk[5].flags, value = tgt_recv })
        table.insert(edits, { address = blk[6].address, flags = blk[6].flags, value = recv_tgt_real })
    end
    gg.setValues(edits)
    gg.setVisible(true)

    print("✔️ " .. #hits .. " block(s) edited")
    gg.toast("⚡ FAST TRADE DONE!")
    gg.alert("⚡ FAST TRADE DONE!\n\n" ..
        "📤 GIVE: " .. give.name .. " " .. intStr(cur_val) .. " → " .. intStr(tgt_val) .. "\n" ..
        "📥 GET : " .. recv_tgt.name .. " " .. intStr(tgt_recv) .. "\n\n" ..
        "Go back to game → CONFIRM trade.")
end

function showTradeHowToUse()
    gg.alert([[
❔ TRADE HARBOR:

[FAST TRADES - RECOMMENDED]
1. Open Trade Harbor → Custom Trade
2. Pick the trade you want
3. Enter give type, receive type
4. Enter current + target give amount
5. Choose what to convert it into
6. Enter the receive amount
7. Auto search + edit
8. Back to game → CONFIRM trade

[GUIDED TRADE]
Step-by-step version, uses the full
6-value pattern (slower, more checks).

Contact: t.me/zydxie
    ]])
end

-- ============================================================
-- REFERENCE DATA FUNCTIONS
-- ============================================================
function showReferenceList(title, data)
    if not data or #data == 0 then gg.alert("No data in this category."); return end
    while true do
        local items = { "🔍 Search in this list..." }
        for i, item in ipairs(data) do table.insert(items, i .. ". " .. item.name) end
        table.insert(items, "← Back")
        local ch = gg.choice(items, nil, "📚 " .. title)
        if ch == nil then standby()
        elseif ch == #items then return
        elseif ch == 1 then
            local hit = searchInList(title, data)
            if hit then openReferenceItem(hit) end
        else
            openReferenceItem(data[ch - 1])
        end
    end
end

function showFragmentMenu()
    while true do
        local frags = { "🔍 Search dino by name..." }
        for i, f in ipairs(fragment_data) do table.insert(frags, i .. ". " .. f.dino) end
        table.insert(frags, "← Back")
        local ch = gg.choice(frags, nil, "🧩 FRAGMENTS - Heroic Dinos")
        if ch == nil then standby()
        elseif ch == #frags then return
        elseif ch == 1 then
            local dino = searchDinoByName("🔍 SEARCH DINO")
            if dino then
                local f = nil
                for _, fr in ipairs(fragment_data) do
                    if fr.id == dino.id then f = fr; break end
                end
                if f then
                    gg.copyText(tostring(f.id))
                    gg.toast("✔️ Dino ID copied!")
                else
                    gg.copyText(tostring(dino.id))
                    gg.toast("✔️ Dino ID copied (no fragment data for this dino)")
                end
            end
        else
            local f = fragment_data[ch - 1]
            local actions = {
                "📋 Copy Dino ID: " .. f.id,
                "📋 Copy H.J Search: " .. f.hj,
                "📋 Copy J.J Search: " .. f.jj,
                "← Back"
            }
            local sel = gg.choice(actions, nil, "🧩 " .. f.dino)
            if sel == nil then standby()
            elseif sel == 1 then
                gg.copyText(tostring(f.id))
                gg.toast("✔️ Dino ID copied!")
            elseif sel == 2 then
                if f.hj == nil or f.hj == "N/A" then
                    gg.alert("⚠️ H.J search string not available yet.")
                else
                    gg.copyText(f.hj)
                    gg.toast("✔️ H.J Search copied!")
                end
            elseif sel == 3 then
                if f.jj == nil or f.jj == "N/A" then
                    gg.alert("⚠️ J.J search string not available yet.")
                else
                    gg.copyText(f.jj)
                    gg.toast("✔️ J.J Search copied!")
                end
            end
        end
    end
end

function showReferenceMenu()
    local opts = {
        "🎨 Decorations - Common","💎 Decorations - VIP","🎉 Decorations - Limited",
        "🏗️ Buildings - Common","🏛️ Buildings - VIP","🗡️ Mods - Offense","🛡️ Mods - Defense",
        "🔮 Mods - Support","💚 Mods - Heal","👑 Boss Statues","📦 Trade Port - Resource IDs",
        "🔢 Resource Values","🧬 S-DNA Dinos","🧩 Fragment IDs",
        "⚠️ Admin Test Dinos","← Back",
    }
    local mod_data = {
        ["OFFENSE 🗡️"] = {
            {name="Alpha", id=25394345},{name="Berserk", id=-387917412},{name="Bleed", id=412634600},
            {name="Charge", id=-883749373},{name="Distraction", id=573614902},{name="Intimidation", id=-1299204441},
            {name="Piercing Bite", id=-1735774957},{name="Rally", id=1381654457},{name="Spikes", id=1872723326},
            {name="Splinter", id=-760248465},{name="Terrify", id=104353395},{name="Toxin", id=-708689034},
        },
        ["DEFENSE 🛡️"] = {
            {name="Armored Hide", id=-1890937760},{name="Inspire", id=1899986661},{name="Protectors", id=530129420},
            {name="Survival", id=1288377036},{name="Tough Skin", id=133833796},
        },
        ["SUPPORT 🔮"] = {
            {name="Adrenaline Rush", id=-2121196462},{name="Bind", id=1911130150},{name="Clone", id=-129129226},
            {name="Killer Instinct", id=-1624170551},{name="Mirror", id=1017243203},{name="Nullify", id=1988381759},
            {name="Predation", id=-2030249909},{name="Randomize", id=-399102113},{name="Shuffle", id=-1564118048},
            {name="Steal", id=1760737639},
        },
        ["HEAL 💚"] = {
            {name="Endurance", id=-1153828212},{name="Invigorate", id=1895634130},{name="Regenerate", id=-1515669511},
            {name="Siphoning Bite", id=-235149091},{name="Split Wound", id=1830411669},{name="Vitality", id=626880303},
            {name="Wound", id=-980908495},
        },
    }
    while true do
        local ch = gg.choice(opts, nil, "📋 REFERENCE DATA")
        if ch == nil then standby(); return
        elseif ch == 1 then showReferenceList("Decorations - Common", deco_db["COMMON"])
        elseif ch == 2 then showReferenceList("Decorations - VIP", deco_db["VIP"])
        elseif ch == 3 then showReferenceList("Decorations - Limited", deco_db["LIMITED"])
        elseif ch == 4 then showReferenceList("Buildings - Common", building_db["COMMON"])
        elseif ch == 5 then showReferenceList("Buildings - VIP", building_db["VIP"])
        elseif ch == 6 then showReferenceList("Mods - Offense", mod_data["OFFENSE 🗡️"])
        elseif ch == 7 then showReferenceList("Mods - Defense", mod_data["DEFENSE 🛡️"])
        elseif ch == 8 then showReferenceList("Mods - Support", mod_data["SUPPORT 🔮"])
        elseif ch == 9 then showReferenceList("Mods - Heal", mod_data["HEAL 💚"])
        elseif ch == 10 then showReferenceList("Boss Statues", boss_statues_data)
        elseif ch == 11 then showReferenceList("Trade Port Resource IDs", resource_ids)
        elseif ch == 12 then showReferenceList("Resource Values", resource_values)
        elseif ch == 13 then showReferenceList("S-DNA Dinos", sadn_db)
        elseif ch == 14 then showFragmentMenu()
        elseif ch == 15 then showReferenceList("Admin Test Dinos ⚠️", admin_test_dinos)
        elseif ch == 16 then return end
    end
end

-- ============================================================
-- MAX LEVEL DINO FUNCTIONS
-- ============================================================
-- Layout : tens(DWORD) ; unit(DWORD) ; 0 ; health
-- Note: health is NOT adjacent, usually +8 to +16 bytes away.
--       Range = byte distance tens -> health, must be wide.
-- Edit : tens address -> 3, unit address -> 10  (lvl 40)

local MAX_GAP = 48
local SEARCH_RANGES = {24, 32, 48, 64, 96, 128}

-- Wide mask replacing gg.REGION_ALL (that constant is nil on some builds)
local WIDE_MASK = 0x4000000 + 0x200000 + 0x100000 + 0x80000 + 0x40000
                + 0x20000 + 0x10000 + 0x80 + 0x40 + 0x20 + 0x10
                + 0x8 + 0x4 + 0x2 + 0x1

function setAllRanges()
    local ok = false
    if gg.REGION_ALL ~= nil then ok = pcall(gg.setRanges, gg.REGION_ALL) end
    if not ok then ok = pcall(gg.setRanges, WIDE_MASK) end
    if not ok then gg.setRanges(WIDE_MASK) end
end

-- Force to integer string (avoid "4.0")
function intStr(v)
    local n = tonumber(v)
    if n == nil then return "0" end
    return string.format("%d", math.floor(n))
end

function levelToTens(level)
    return math.floor((level - 1) / 10)
end

function levelToUnit(level)
    return level - (levelToTens(level) * 10)
end

-- Match blocks by ADDRESS, not array index
function findLevelBlocks(results, tens, unit, need_health)
    table.sort(results, function(a, b) return a.address < b.address end)
    local blocks = {}
    for i = 1, #results - 3 do
        local a, b, c, d = results[i], results[i + 1], results[i + 2], results[i + 3]
        if a.value == tens and b.value == unit and c.value == 0 then
            local ok = (d.address - a.address) <= MAX_GAP
            if need_health then
                ok = ok and (d.value == need_health)
            else
                ok = ok and d.value > 0
            end
            if ok then table.insert(blocks, { a, b }) end
        end
    end
    return blocks
end

function buildLevelEdits(blocks)
    local edits = {}
    for _, blk in ipairs(blocks) do
        table.insert(edits, { address = blk[1].address, flags = blk[1].flags, value = 3 })
        table.insert(edits, { address = blk[2].address, flags = blk[2].flags, value = 10 })
    end
    return edits
end

function showMaxLevelHowToUse()
    gg.alert([[
❔ MAX LEVEL DINO:

1. Level the dino up once first
2. Close the dino panel, note its level & HP
3. Pick "Max Level Dino"
4. One prompt asks for BOTH numbers:
   - current level
   - current HP
5. Script searches & edits to max

Range = byte distance, not value count.
HP usually sits 8-16 bytes behind the 0,
so a wide range is used.

Level block:
  1-10 = 0 | 11-20 = 1
  21-30 = 2 | 31-40 = 3
Max = tens 3, unit 10 (lvl 40)
    ]])
end

function doMaxLevelDino()
    local res = getNumbers(
        { "CURRENT dino level (1-40):", "CURRENT dino health:" },
        { 20, 500 })
    local level = math.floor(tonumber(res[1]) or 0)
    local health = math.floor(tonumber(res[2]) or 0)

    if level < 1 or level > 40 then
        gg.alert("✖️ Level must be 1 - 40.\nYou entered: " .. intStr(level))
        return
    end
    if health <= 0 then
        gg.alert("✖️ Invalid health value.")
        return
    end

    local tens = levelToTens(level)
    local unit = levelToUnit(level)
    local tens_s, unit_s, health_s = intStr(tens), intStr(unit), intStr(health)
    local base = tens_s .. ";" .. unit_s .. ";0;" .. health_s

    print("")
    print("========================================")
    print("MAX LEVEL DINO")
    print("Level: " .. intStr(level) .. " (tens " .. tens_s .. ", unit " .. unit_s .. ") | HP " .. health_s)
    print("Pattern: " .. base)
    print("========================================")

    gg.setVisible(false)
    gg.clearResults()
    setRegions()

    local count = 0
    for _, r in ipairs(SEARCH_RANGES) do
        local pat = base .. ":" .. r
        print("🔍 DWORD " .. pat)
        gg.searchNumber(pat, gg.TYPE_DWORD, false, nil, nil, nil, 0)
        count = gg.getResultsCount()
        print("   → " .. count)
        if count > 0 then break end
        gg.clearResults()
    end

    if count == 0 then
        print("⚠️ Retry ALL regions...")
        setAllRanges()
        gg.searchNumber(base .. ":64", gg.TYPE_DWORD, false, nil, nil, nil, 0)
        count = gg.getResultsCount()
        print("   → " .. count)
    end

    if count == 0 then
        print("⚠️ Retry as FLOAT...")
        gg.clearResults()
        setRegions()
        local fbase = tens_s .. ".0;" .. unit_s .. ".0;0.0;" .. health_s .. ".0"
        for _, r in ipairs(SEARCH_RANGES) do
            local pat = fbase .. ":" .. r
            print("🔍 FLOAT " .. pat)
            gg.searchNumber(pat, gg.TYPE_FLOAT, false, nil, nil, nil, 0)
            count = gg.getResultsCount()
            print("   → " .. count)
            if count > 0 then break end
            gg.clearResults()
        end
    end

    if count == 0 then
        gg.setVisible(true)
        gg.alert("✖️ FAILED!\n\nNo results for:\n" .. base ..
            "\n\nCheck:\n1. Level = CURRENT level\n2. HP = CURRENT HP\n3. Dino panel is closed\n4. Try Mode 2 (manual search)")
        return
    end

    local results = gg.getResults(count)
    gg.clearResults()

    local blocks = findLevelBlocks(results, tens, unit, health)
    if #blocks == 0 then
        gg.setVisible(true)
        gg.alert("⚠️ Found " .. count .. " values, but the level block did not match.\n\nRetry with the correct level & HP.")
        return
    end

    gg.setVisible(true)
    if #blocks > 1 then
        local c = gg.choice({ "✔️ Edit all (" .. #blocks .. " blocks)", "✖️ Cancel" }, nil,
            "⚠️ Found " .. #blocks .. " level blocks.\n\nWhich block to edit?")
        if c ~= 1 then return end
        gg.setVisible(false)
    end

    gg.setValues(buildLevelEdits(blocks))
    gg.setVisible(true)
    print("✔️ " .. #blocks .. " block(s) edited: tens → 3, unit → 10")
    gg.toast("✔️ MAX LEVEL! Lv." .. intStr(level) .. " → Lv.40")
    gg.alert("✔️ MAX LEVEL APPLIED!\n\nLv." .. intStr(level) .. " → Lv.40\n\nClose and reopen the dino info in game.")
end

function doMaxLevelFromResults()
    local count = gg.getResultsCount()
    if count == 0 then
        gg.alert("✖️ No results in GG yet.\n\nSearch manually first (DWORD, range 48):\n0;3;0;56\n\n0 = tens, 3 = unit, 56 = HP")
        return
    end

    local level_raw = getNumber("Confirm CURRENT level (1-40):", 3)
    if level_raw == nil then return end
    local level = math.floor(tonumber(level_raw) or 0)
    if level < 1 or level > 40 then
        gg.alert("✖️ Level must be 1 - 40.")
        return
    end

    local tens = levelToTens(level)
    local unit = levelToUnit(level)

    local results = gg.getResults(count)
    local blocks = findLevelBlocks(results, tens, unit, nil)

    if #blocks == 0 then
        gg.alert("⚠️ No block " .. intStr(tens) .. ";" .. intStr(unit) ..
            ";0;<HP> in GG's results.\n\nMake sure the level is correct and the results are intact.")
        return
    end

    if #blocks > 1 then
        local c = gg.choice({ "✔️ Edit all (" .. #blocks .. " blocks)", "✖️ Cancel" }, nil,
            "⚠️ Found " .. #blocks .. " level blocks.")
        if c ~= 1 then return end
    end

    gg.setVisible(false)
    gg.setValues(buildLevelEdits(blocks))
    gg.setVisible(true)

    print("✔️ " .. #blocks .. " block(s) edited from GG results (tens → 3, unit → 10)")
    gg.toast("✔️ MAX LEVEL! Lv." .. intStr(level) .. " → Lv.40")
    gg.alert("✔️ MAX LEVEL APPLIED!\n\n" .. #blocks .. " block(s) edited.\n\nClose and reopen the dino info in game.")
end

-- ============================================================
-- SUBMENUS
-- ============================================================
function subMenuDinosaur()
    while true do
        local opts = {
            "『1』🦕 Unlock Dino [first time]",
            "『2』⚡ Quick Dino Hack" .. ((saved.id_addr ~= nil) and " [READY]" or " [LOCKED]"),
            "『3』🔄 Reset Dino to Special Offer" .. ((saved.id_addr ~= nil) and "" or " [N/A]"),
            "❔ How To Use",
            "← Back to Main Menu",
        }
        local ch = gg.choice(opts, nil, "🦕 UNLOCK + MAX DINO")
        if ch == nil then standby()
        elseif ch == 1 then doFirstTimeHack()
        elseif ch == 2 then doQuickHack()
        elseif ch == 3 then doResetDino()
        elseif ch == 4 then showDinoHowToUse()
        elseif ch == 5 then return end
    end
end

function subMenuRewards()
    local opts = {
        "『1』🍔 Hack Food",
        "『2』🧬 Hack DNA",
        "『3』💰 Hack Coins",
        "『4』💵 Hack Cash",
        "『5』⭐ Hack Loyalty Points",
        "❔ How To Use",
        "← Back to Main Menu",
    }
    while true do
        local ch = gg.choice(opts, nil, "🎁 HACK RESOURCES VIA REWARD")
        if ch == nil then standby()
        elseif ch >= 1 and ch <= 5 then doHackRewardByType(ch)
        elseif ch == 6 then showRewardHowToUse()
        elseif ch == 7 then return end
    end
end

function subMenuTrade()
    local opts = {
        "『1』⚡ Fast Trades",
        "『2』🏪 Hack Trade [Guided]",
        "❔ How To Use",
        "← Back to Main Menu",
    }
    while true do
        local ch = gg.choice(opts, nil, "🏪 TRADE HARBOR [CUSTOM TRADES]")
        if ch == nil then standby()
        elseif ch == 1 then doFastTrade()
        elseif ch == 2 then doGuidedTrade()
        elseif ch == 3 then showTradeHowToUse()
        elseif ch == 4 then return end
    end
end

function subMenuMaxLevel()
    local opts = {
        "『1』📈 Max Level Dino",
        "❔ How To Use",
        "← Back to Main Menu",
    }
    while true do
        local ch = gg.choice(opts, nil, "📈 MAX LEVEL DINO")
        if ch == nil then standby()
        elseif ch == 1 then doMaxLevelDino()
        elseif ch == 2 then showMaxLevelHowToUse()
        elseif ch == 3 then return end
    end
end

-- ============================================================
-- MAIN MENU
-- ============================================================
function showMainMenu()
    local items = {
        "『1』🦕 Unlock + Max Dino [Special Offer Only]",
        "『2』🎁 Card & Loyalty Pack Rewards",
        "『3』🏪 Trade Harbor [Custom Trades]",
        "『4』📈 Max Level Dino",
        "『5』📋 IDs References",
        "『6』🌐 Memory Region: " .. (REGION_LABEL or "-"),
        "✖️ Exit",
    }
    while true do
        local choice = gg.choice(items, nil, 
        '╔════════ ≪ ° 𝙕𝙮𝙙𝙓𝙞𝙚『𝙂𝙂』° ≫ ════════╗\n\n' ..
        '\t\tGame                  : Jurassic World The Game\n' ..
        '\t\tVersion               : 1.95.9\n' ..
        '\t\tRegion                : ' .. (REGION_LABEL or "-") .. '\n' ..
        '\t\tStatus                 : Ultimate VIP Script\n' ..
        '\t\tLink Telegram   : t.me/@zydxie\n\n' ..
        '╚════════════  ≪ °❈° ≫  ════════════╝')
        if choice == nil then standby() else return choice end
    end
end

-- ============================================================
-- MAIN LOOP
-- ============================================================
gg.setVisible(true)
showBanner()
chooseRegion()

while true do
    local menu_choice = showMainMenu()

    if menu_choice == 1 then
        subMenuDinosaur()
    elseif menu_choice == 2 then
        subMenuRewards()
    elseif menu_choice == 3 then
        subMenuTrade()
    elseif menu_choice == 4 then
        subMenuMaxLevel()
    elseif menu_choice == 5 then
        showReferenceMenu()
    elseif menu_choice == 6 then
        chooseRegion()
    elseif menu_choice == 7 then
        local confirm
        while true do
            confirm = gg.choice({"✖️ Back to main menu","✔️ Yes, exit script"}, nil, "Confirm Exit")
            if confirm == nil then standby()
            elseif confirm == 2 then
                print("")
                print("╔═══════════════════════════╗")
                print("        Thank you for using JWTG Hack!   ")
                print("        Script by ZydXie [GG]            ")
                print("        t.me/zydxie                      ")
                print("╚═══════════════════════════╝")
                gg.toast("Thanks! - ZydXie [GG]")
                break
            else break end
        end
        if confirm == 2 then break end
    end
end

gg.setVisible(false)