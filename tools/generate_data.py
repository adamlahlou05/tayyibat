# -*- coding: utf-8 -*-
"""
Generateur de la base alimentaire de l'application Tayyibat.

Il transforme les listes structurees du document
"nidam_tayyibat_app_base" en deux fichiers JSON consommes par l'app :
  - assets/data/categories.json
  - assets/data/foods.json

Aucune regle alimentaire n'est inventee : tout vient du document.
Pour ajouter / modifier un aliment, edite la liste FOODS ci-dessous
puis relance :  py tools/generate_data.py
"""

import json
import os

DATE = "2026-06-14"
SOURCE = "Document utilisateur : nidam_tayyibat_app_base (altayebaat-system-book)"

# ---------------------------------------------------------------------------
# CATEGORIES : (id, nom_fr, nom_ar, icon_key, group)
# group : allowed | forbidden | caution  (pilote la couleur dans l'app)
# ---------------------------------------------------------------------------
CATEGORIES = [
    ("basics",                    "Bases, graisses et condiments",        "الأساسيات والدهون والبهارات",      "grain",          "allowed"),
    ("starches",                  "Feculents et cereales",                "النشويات والحبوب",                 "bakery_dining",  "allowed"),
    ("fruits_allowed",            "Fruits autorises",                     "الفواكه المسموحة",                 "eco",            "allowed"),
    ("meats",                     "Viandes et proteines",                 "اللحوم والبروتينات",               "kebab_dining",   "allowed"),
    ("seafood",                   "Poissons et produits marins",          "الأسماك والبروتين البحري",         "set_meal",       "allowed"),
    ("birds_allowed",             "Oiseaux autorises",                    "الطيور المسموحة",                  "egg",            "allowed"),
    ("honey_natural",             "Miel et produits naturels",            "العسل والمنتجات الطبيعية",         "water_drop",     "allowed"),
    ("oils_vinegar",             "Huiles naturelles et vinaigre",         "الزيوت الطبيعية والخل",            "opacity",        "allowed"),
    ("drinks_herbs",              "Boissons chaudes et herbes",           "المشروبات الساخنة والأعشاب",       "local_cafe",     "allowed"),
    ("cheeses_allowed",          "Fromages autorises",                    "الأجبان المسموحة",                 "lunch_dining",   "allowed"),
    ("sweets_natural",           "Douceurs naturelles",                   "الحلويات الطبيعية",                "cookie",         "allowed"),
    ("forbidden_poultry_eggs",    "Volailles et oeufs interdits",         "الدواجن والبيض الممنوع",           "egg",            "forbidden"),
    ("forbidden_dairy",          "Laitages interdits",                    "الألبان الممنوعة",                 "icecream",       "forbidden"),
    ("forbidden_cheeses",        "Fromages interdits",                    "الأجبان الممنوعة",                 "lunch_dining",   "forbidden"),
    ("forbidden_flour_bakery",    "Farines et boulangerie interdites",    "الدقيق والمخبوزات الممنوعة",       "bakery_dining",  "forbidden"),
    ("forbidden_starches",       "Feculents transformes interdits",       "النشويات المصنعة الممنوعة",        "ramen_dining",   "forbidden"),
    ("forbidden_drinks",          "Boissons industrielles interdites",    "المشروبات الصناعية الممنوعة",      "local_drink",    "forbidden"),
    ("forbidden_legumes_greens",  "Legumineuses et feuilles interdites",  "البقوليات والورقيات الممنوعة",     "spa",            "forbidden"),
    ("forbidden_fruits_vegetables","Fruits et legumes interdits",         "الفواكه والخضروات الممنوعة",       "eco",            "forbidden"),
    ("forbidden_meds_industrial", "Medicaments / industriels - prudence", "الأدوية والصناعية - تنبيه طبي",    "medication",     "caution"),
]

# ---------------------------------------------------------------------------
# ALIMENTS : (id, fr, ar, categorie, statut, syn_fr, syn_ar, note_fr, alternatives)
# statut : essential | daily | weekly | occasional | forbidden | caution | unknown
# ---------------------------------------------------------------------------
FOODS = [
    # ----- Bases -----
    ("riz_blanc_egyptien", "Riz blanc egyptien", "الأرز الأبيض المصري", "basics", "essential", ["riz", "riz blanc"], ["أرز", "رز"], "Base du systeme selon le document.", []),
    ("huile_olive_vierge", "Huile d'olive vierge", "زيت الزيتون البكر", "basics", "essential", ["huile d'olive"], ["زيت زيتون"], "Pour l'alimentation et la cuisine selon le document.", []),
    ("beurre_beldi", "Beurre naturel / beldi", "الزبدة البلدي الطبيعية", "basics", "essential", ["beurre"], ["زبدة"], "Graisse naturelle selon le document.", []),
    ("ghee_beldi", "Smen / ghee beldi naturel", "السمن البلدي الطبيعي", "basics", "essential", ["smen", "ghee"], ["سمن"], "Graisse naturelle selon le document.", []),
    ("sucre_naturel", "Sucre naturel", "السكر الطبيعي", "basics", "essential", ["sucre"], ["سكر"], "Mentionne comme autorise dans le document ; a consommer avec prudence.", []),
    ("creme_naturelle", "Creme / qachta naturelle", "القشطة الطبيعية", "basics", "essential", ["qachta", "kachta", "creme"], ["قشطة"], "Autorisee selon le document.", []),
    ("tahini_sesame", "Tahini / pate de sesame", "الطحينة الطبيعية", "basics", "weekly", ["tahini", "tahina"], ["طحينة"], "Sesame naturel sans additifs selon le document.", []),
    ("confiture_naturelle", "Confitures naturelles", "مربيات طبيعية", "basics", "occasional", ["confiture", "mrabba"], ["مربى"], "Figue, abricot, fraise selon le document.", []),
    # ----- Feculents -----
    ("pomme_de_terre", "Pomme de terre", "البطاطا / البطاطس", "starches", "essential", ["patate", "pommes de terre"], ["بطاطس", "بطاطا"], "Bouillie, grillee, frite ou puree selon le document.", []),
    ("patate_douce", "Patate douce", "البطاطا الحلوة", "starches", "essential", ["patate douce"], ["بطاطا حلوة"], "Base autorisee selon le document.", []),
    ("riz_types", "Riz (divers types)", "الأرز بأنواعه", "starches", "essential", ["riz", "basmati"], ["أرز", "رز"], "Blanc, basmati, thai, brun selon le document.", []),
    ("toast_ble_complet", "Toast de ble complet", "توست القمح الكامل", "starches", "essential", ["pain complet", "toast"], ["توست", "قمح كامل"], "Autorise en quantite raisonnable selon le document.", []),
    ("popcorn_naturel", "Popcorn naturel", "فشار الذرة الطبيعي", "starches", "weekly", ["popcorn", "pop corn"], ["فشار"], "A intervalles selon le document.", []),
    ("mais", "Mais", "الذرة", "starches", "weekly", ["mais"], ["ذرة"], "A intervalles selon le document.", []),
    # ----- Fruits autorises -----
    ("raisin", "Raisin", "العنب", "fruits_allowed", "weekly", ["raisins", "3enab"], ["عنب"], "Noir, rouge ou vert selon le document.", []),
    ("grenade", "Grenade", "الرمان", "fruits_allowed", "weekly", ["grenade", "rommane"], ["رمان"], "Fraiche ou en jus, sans graines selon le document.", []),
    ("pomme_epluchee", "Pomme epluchee", "التفاح المقشر", "fruits_allowed", "weekly", ["pomme", "pommes"], ["تفاح"], "Sans peau selon le document.", []),
    ("banane", "Banane", "الموز", "fruits_allowed", "weekly", ["bananes"], ["موز"], "Quantites moderees selon le document.", []),
    ("cerise", "Cerise", "الكرز", "fruits_allowed", "weekly", ["cerises", "krez", "keriz"], ["كرز", "كريز"], "Cerise / krez, non quotidien selon le document.", ["raisin", "grenade", "fraise"]),
    ("fraise", "Fraise", "الفراولة", "fruits_allowed", "weekly", ["fraises"], ["فراولة"], "Fraiche, quantite a surveiller selon le document.", []),
    ("abricot", "Abricot", "المشمش", "fruits_allowed", "weekly", ["abricots"], ["مشمش"], "Autorise selon le document.", []),
    ("prune", "Prune / pruneau", "البرقوق", "fruits_allowed", "weekly", ["prunes", "pruneau"], ["برقوق"], "Associe a l'abricot selon le document.", []),
    ("goyave_sans_graines", "Goyave sans graines", "الجوافة بدون بذر", "fruits_allowed", "occasional", ["goyave"], ["جوافة"], "Occasionnel selon le document.", []),
    ("figue", "Figue", "التين", "fruits_allowed", "weekly", ["figues"], ["تين"], "Fruit autorise selon le document.", []),
    ("dattes", "Dattes", "التمر", "fruits_allowed", "daily", ["datte", "tamr", "balah"], ["تمر", "بلح"], "Sept dattes a jeun mentionnees dans le document.", []),
    ("fruits_secs", "Fruits secs naturels", "الفواكه المجففة الطبيعية", "fruits_allowed", "weekly", ["fruits secs"], ["فواكه مجففة"], "Avec miel en quantites moderees selon le document.", []),
    ("jus_emballes_naturels", "Jus naturels emballes", "العصائر المعلبة الطبيعية", "fruits_allowed", "weekly", ["jus"], ["عصير"], "Goyave, raisin, cerise, baies, qamar al-din selon le document.", []),
    # ----- Viandes -----
    ("veau", "Viande de veau", "لحم البتلو", "meats", "weekly", ["veau"], ["بتلو", "عجل"], "Viande rouge autorisee en rotation selon le document.", []),
    ("boeuf_buffle", "Boeuf / buffle", "اللحم البقري والجاموسي", "meats", "weekly", ["boeuf", "buffle"], ["لحم بقري", "جاموس"], "Autorise selon le document.", []),
    ("chameau", "Viande de chameau", "لحم الإبل", "meats", "weekly", ["chameau", "dromadaire"], ["إبل", "جمل"], "Cite comme excellent selon le document.", []),
    ("agneau_mouton", "Agneau / mouton", "لحم الضأن / الخروف", "meats", "weekly", ["agneau", "mouton"], ["ضأن", "خروف"], "Une fois par semaine selon le document.", []),
    ("chevre", "Viande de chevre", "لحم الماعز", "meats", "weekly", ["chevre"], ["ماعز"], "Mentionnee comme autorisee selon le document.", []),
    ("lapin", "Lapin", "الأرانب", "meats", "weekly", ["lapin"], ["أرنب", "أرانب"], "Non quotidien selon le document.", []),
    ("foie_sauf_poulet", "Foie (sauf poulet)", "الكبدة ما عدا الدجاج", "meats", "weekly", ["foie"], ["كبدة"], "Foie autorise sauf celui de poulet selon le document.", []),
    ("moelle_pieds", "Moelle / pieds / collagenes", "الممبار والكوارع", "meats", "weekly", ["moelle", "pieds", "kaware3"], ["كوارع", "ممبار"], "Mentionne comme autorise selon le document.", []),
    # ----- Poissons -----
    ("sardine", "Sardine fraiche", "السردين الطازج", "seafood", "weekly", ["sardine", "sardines"], ["سردين"], "Poisson de mer naturel selon le document.", []),
    ("poissons_mer", "Poissons de mer", "الأسماك البحرية", "seafood", "weekly", ["poisson", "poissons"], ["سمك", "أسماك"], "Poisson naturel, non d'elevage, selon le document.", []),
    ("maquereau", "Maquereau / grands poissons", "الماكريل / الأسماك الكبيرة", "seafood", "weekly", ["maquereau"], ["ماكريل"], "Autorise selon le document.", []),
    # ----- Oiseaux -----
    ("pigeon", "Pigeon", "الحمام", "birds_allowed", "weekly", ["pigeon"], ["حمام"], "Oiseau autorise selon le document.", []),
    ("caille_oiseaux_migrateurs", "Caille / oiseaux migrateurs", "السمان والطيور المهاجرة", "birds_allowed", "weekly", ["caille", "cailles"], ["سمان"], "Autorises selon le document.", []),
    # ----- Miel -----
    ("miel_naturel", "Miel naturel", "عسل النحل الطبيعي", "honey_natural", "daily", ["miel"], ["عسل"], "Une cuillere a jeun selon le document.", []),
    ("miel_noir", "Melasse / miel noir", "العسل الأسود", "honey_natural", "weekly", ["melasse", "miel noir"], ["عسل أسود"], "Cite comme source de fer dans le document.", []),
    ("cire_miel", "Cire de miel", "شمع العسل", "honey_natural", "weekly", ["cire de miel"], ["شمع عسل"], "Autorisee selon le document.", []),
    ("gelee_royale", "Gelee royale", "غذاء الملكات", "honey_natural", "weekly", ["gelee royale"], ["غذاء ملكات"], "Produit naturel selon le document.", []),
    ("pollen", "Pollen", "حبوب اللقاح", "honey_natural", "weekly", ["pollen"], ["حبوب لقاح"], "Produit naturel selon le document.", []),
    # ----- Huiles et vinaigre -----
    ("huile_tournesol_mais", "Huile de tournesol ou mais", "زيت عباد الشمس / الذرة", "oils_vinegar", "daily", ["huile tournesol"], ["زيت عباد الشمس"], "Pour cuisson et friture selon le document.", []),
    ("vinaigre_naturel", "Vinaigre naturel", "الخل الطبيعي", "oils_vinegar", "weekly", ["vinaigre"], ["خل"], "Dans l'eau apres le repas selon le document.", []),
    ("olives", "Olives", "الزيتون", "oils_vinegar", "weekly", ["olive", "olives"], ["زيتون"], "Kalamata et autres types selon le document.", []),
    ("vinaigre_vivant", "Vinaigre vivant naturel", "الخل الطبيعي الحي", "oils_vinegar", "weekly", ["vinaigre vivant"], ["خل حي"], "Mentionne avec fermentation selon le document.", []),
    ("huile_olive_salade", "Huile d'olive pour salade", "زيت الزيتون البلدي", "oils_vinegar", "essential", ["huile olive salade"], ["زيت زيتون بلدي"], "Pour salade, pas de friture profonde selon le document.", []),
    # ----- Boissons / herbes -----
    ("cafe_turc", "Cafe turc", "القهوة التركية", "drinks_herbs", "daily", ["cafe", "café"], ["قهوة"], "Autorise selon le document.", []),
    ("the_vert", "The vert", "الشاي الأخضر", "drinks_herbs", "weekly", ["the vert", "thé vert"], ["شاي أخضر"], "Alternative au the noir selon le document.", []),
    ("thym_zaatar", "Thym / zaatar", "الزعتر", "drinks_herbs", "weekly", ["thym", "zaatar", "za3tar"], ["زعتر"], "Avec la nourriture ou en infusion selon le document.", []),
    ("anis_carvi", "Anis / carvi / cumin", "الينسون والكراوية والكمون", "drinks_herbs", "weekly", ["anis", "carvi", "cumin"], ["ينسون", "كراوية", "كمون"], "Herbes digestives selon le document.", []),
    # ----- Fromages autorises -----
    ("gouda", "Gouda", "جبنة جودة", "cheeses_allowed", "weekly", ["gouda"], ["جودة"], "Fromage cuit / fermente selon le document.", []),
    ("edam_flamand", "Edam / flamand", "جبنة فلمنك / إدام", "cheeses_allowed", "weekly", ["edam", "flamand"], ["فلمنك", "إدام"], "Autorise selon le document.", []),
    ("mozzarella", "Mozzarella naturelle", "جبنة موتزاريلا", "cheeses_allowed", "weekly", ["mozzarella"], ["موتزاريلا"], "Autorisee selon le document.", []),
    ("cheddar", "Cheddar", "جبنة شيدر", "cheeses_allowed", "weekly", ["cheddar"], ["شيدر"], "Autorise selon le document.", []),
    ("roquefort", "Roquefort / fromage fort", "جبنة ريكفورد", "cheeses_allowed", "weekly", ["roquefort"], ["ريكفورد"], "Fromage fermente fort autorise selon le document.", []),
    # ----- Douceurs naturelles -----
    ("halva_tahini", "Halva tahini", "حلاوة طحينية", "sweets_natural", "weekly", ["halva", "halawa"], ["حلاوة طحينية"], "Mentionnee comme autorisee selon le document.", []),
    ("nougat_moulid", "Nougat / confiserie du moulid", "حلاوة المولد / نوجا", "sweets_natural", "weekly", ["nougat"], ["نوجا", "حلاوة مولد"], "Autorisee selon le document.", []),
    ("nutella", "Nutella", "نوتيلا", "sweets_natural", "daily", ["nutella"], ["نوتيلا"], "Classee autorisee matin/soir dans le document ; prudence nutritionnelle.", []),
    ("chocolat_noir", "Chocolat noir 70% / cacao", "الشوكولاتة الداكنة", "sweets_natural", "occasional", ["chocolat", "cacao"], ["شوكولاتة"], "Occasionnel selon le document.", []),
    ("noix", "Noix", "الجوز", "sweets_natural", "weekly", ["noix"], ["جوز"], "Fruit a coque selon le document.", []),
    ("pistache", "Pistache", "الفستق", "sweets_natural", "weekly", ["pistache"], ["فستق"], "Autorisee selon le document.", []),
    ("amande", "Amande", "اللوز", "sweets_natural", "weekly", ["amande", "amandes"], ["لوز"], "Autorisee selon le document.", []),
    ("noix_cajou", "Noix de cajou", "الكاجو", "sweets_natural", "weekly", ["cajou"], ["كاجو"], "Autorisee selon le document.", []),
    ("encens_oliban", "Encens oliban", "اللبان الذكر", "sweets_natural", "weekly", ["oliban", "encens"], ["لبان"], "Usage naturel selon le document ; pas de promesse medicale.", []),
    ("mastic", "Mastic grec", "المستكة اليوناني", "sweets_natural", "weekly", ["mastic"], ["مستكة"], "Mentionne avec beurre de coco selon le document ; prudence.", []),
    ("courgette_aubergine_farcie", "Courgette / aubergine farcie", "محشي الكوسا والباذنجان", "sweets_natural", "occasional", ["mahshi", "farci"], ["محشي"], "Legumes cuits/farcis autorises dans ce contexte selon le document.", []),

    # ===== INTERDITS =====
    ("poulet", "Poulet / volaille industrielle", "الدجاج والفراخ", "forbidden_poultry_eggs", "forbidden", ["poulet", "volaille", "poule", "farkha"], ["دجاج", "فراخ", "دواجن"], "Poulet et volailles d'elevage interdits selon le document.", ["pigeon", "caille_oiseaux_migrateurs", "veau", "lapin", "sardine"]),
    ("oeufs", "Oeufs (tous types)", "البيض بجميع أنواعه", "forbidden_poultry_eggs", "forbidden", ["oeuf", "oeufs", "œuf", "œufs"], ["بيض", "بيضة"], "Oeufs (tous types) interdits selon le document.", ["veau", "sardine", "poissons_mer"]),
    ("canard_oie", "Canard et oie", "البط والأوز", "forbidden_poultry_eggs", "forbidden", ["canard", "oie"], ["بط", "أوز"], "Canard et oie interdits selon le document.", ["pigeon", "caille_oiseaux_migrateurs"]),
    ("dinde", "Dinde", "الديك الرومي", "forbidden_poultry_eggs", "forbidden", ["dinde"], ["ديك رومي"], "Dinde interdite selon le document.", ["veau", "boeuf_buffle", "agneau_mouton"]),
    ("lait", "Lait (tous types)", "اللبن بجميع أنواعه", "forbidden_dairy", "forbidden", ["lait"], ["لبن", "حليب"], "Lait (tous types) interdit selon le document.", ["beurre_beldi", "ghee_beldi", "creme_naturelle"]),
    ("yaourt", "Yaourt", "الزبادي بكل أنواعه", "forbidden_dairy", "forbidden", ["yaourt", "yogourt"], ["زبادي"], "Yaourt interdit selon le document.", ["vinaigre_naturel", "miel_naturel"]),
    ("labneh_creme_indus", "Labneh / creme industrielle", "اللبنة والكريمة", "forbidden_dairy", "forbidden", ["labneh", "labne"], ["لبنة", "كريمة"], "Labneh / creme industrielle interdits selon le document.", ["beurre_beldi", "creme_naturelle"]),
    ("lait_poudre", "Lait en poudre", "اللبن البودرة", "forbidden_dairy", "forbidden", ["lait poudre"], ["لبن بودرة"], "Lait en poudre a eviter selon le document.", ["beurre_beldi", "creme_naturelle"]),
    ("fromage_blanc", "Fromage blanc", "الجبنة البيضاء", "forbidden_cheeses", "forbidden", ["fromage blanc"], ["جبنة بيضاء"], "Fromage blanc interdit selon le document.", ["gouda", "cheddar", "mozzarella", "edam_flamand"]),
    ("fromage_cottage", "Fromage cottage / quraish", "جبن القريش", "forbidden_cheeses", "forbidden", ["cottage", "quraish", "qarich"], ["قريش"], "Fromage cottage / quraish interdit selon le document.", ["gouda", "roquefort"]),
    ("fromage_creme", "Fromage cremeux / a tartiner", "الجبن الكريمي", "forbidden_cheeses", "forbidden", ["fromage creme", "tartiner"], ["جبن كريمي"], "Fromage cremeux / a tartiner interdit selon le document.", ["creme_naturelle", "gouda"]),
    ("farine_blanche", "Farine blanche et derives", "الدقيق الأبيض ومشتقاته", "forbidden_flour_bakery", "forbidden", ["farine"], ["دقيق", "طحين"], "Farine blanche et derives interdits selon le document.", ["toast_ble_complet", "riz_types", "pomme_de_terre"]),
    ("pates", "Pates / macaroni", "المكرونة بأنواعها", "forbidden_flour_bakery", "forbidden", ["pates", "macaroni", "spaghetti"], ["مكرونة"], "Pates / macaroni interdits selon le document.", ["riz_types"]),
    ("pain_traditionnel", "Pain baladi, shami, fino", "العيش البلدي والشامي والفينو", "forbidden_flour_bakery", "forbidden", ["pain", "baladi", "3eish"], ["عيش", "خبز"], "Pain baladi, shami, fino interdits selon le document.", ["toast_ble_complet"]),
    ("croissant_viennoiseries", "Croissant et viennoiseries", "الكرواسون والمعجنات", "forbidden_flour_bakery", "forbidden", ["croissant", "viennoiserie"], ["كرواسون", "معجنات"], "Croissant et viennoiseries interdits selon le document.", ["patate_douce"]),
    ("biscuits_cookies", "Biscuits, cookies, kahk", "البسكويت والكوكيز والكحك", "forbidden_flour_bakery", "forbidden", ["biscuit", "cookie", "kahk"], ["بسكويت", "كوكيز", "كحك"], "Biscuits, cookies, kahk interdits selon le document.", ["halva_tahini", "fruits_secs", "dattes"]),
    ("kunafa_zalabia", "Desserts orientaux (kunafa/zalabia)", "الحلويات الشرقية", "forbidden_starches", "forbidden", ["kunafa", "konafa", "zalabia", "basbousa"], ["كنافة", "زلابية"], "Desserts orientaux (kunafa/zalabia) interdits selon le document.", ["halva_tahini", "fruits_secs"]),
    ("pizza_pies", "Pizza et tartes / fatayer", "البيتزا والفطائر", "forbidden_starches", "forbidden", ["pizza", "fatayer", "tarte"], ["بيتزا", "فطائر"], "Pizza et tartes / fatayer interdits selon le document.", ["riz_types", "courgette_aubergine_farcie"]),
    ("couscous_quinoa", "Couscous et quinoa", "الكسكسي والكينوا", "forbidden_starches", "forbidden", ["couscous", "quinoa"], ["كسكسي", "كينوا"], "Couscous et quinoa interdits selon le document.", ["riz_types"]),
    ("biscuit_avoine_digestif", "Biscuit avoine / digestive", "بسكويت الشوفان والدايجستف", "forbidden_starches", "forbidden", ["avoine", "digestive", "oat"], ["شوفان", "دايجستف"], "Biscuit avoine / digestive interdit selon le document.", ["popcorn_naturel", "noix"]),
    ("soda_cola", "Sodas et cola", "المياه الغازية والكولا", "forbidden_drinks", "forbidden", ["soda", "cola", "pepsi", "coca"], ["غازية", "كولا"], "Sodas et cola interdits selon le document.", ["jus_emballes_naturels"]),
    ("boissons_energie", "Boissons energetiques", "مشروبات الطاقة", "forbidden_drinks", "forbidden", ["energy", "energetique", "redbull"], ["طاقة"], "Boissons energetiques interdites selon le document.", ["cafe_turc", "the_vert"]),
    ("the_noir", "The noir / rouge", "الشاي الأحمر / الأسود", "forbidden_drinks", "forbidden", ["the noir", "thé noir", "the rouge"], ["شاي أحمر", "شاي أسود"], "The noir / rouge interdit selon le document.", ["the_vert", "thym_zaatar", "cafe_turc"]),
    ("eau_alcaline", "Eau alcaline / amelioree", "المياه القلوية والمحسنة", "forbidden_drinks", "forbidden", ["eau alcaline"], ["مياه قلوية"], "Eau alcaline / amelioree interdite selon le document.", []),
    ("biere_malt", "Biere / boissons au malt", "مشروبات الشعير والبيرة", "forbidden_drinks", "forbidden", ["biere", "malt", "orge"], ["شعير", "بيرة"], "Biere / boissons au malt interdites selon le document.", ["the_vert", "cafe_turc"]),
    ("feves_lentilles_pois_chiches_haricots", "Feves, lentilles, pois chiches, haricots", "الفول والعدس والحمص والفاصوليا", "forbidden_legumes_greens", "forbidden", ["feve", "lentille", "pois chiche", "haricot", "foul"], ["فول", "عدس", "حمص", "فاصوليا"], "Legumineuses interdites selon le document.", ["veau", "sardine"]),
    ("feuilles_vertes", "Feuilles vertes (roquette, laitue, persil)", "الورقيات: جرجير، خس، بقدونس", "forbidden_legumes_greens", "forbidden", ["roquette", "laitue", "persil", "salade verte"], ["جرجير", "خس", "بقدونس"], "Feuilles vertes interdites selon le document.", ["riz_types", "pomme_de_terre"]),
    ("feuilles_vigne_chou_epinards", "Feuilles de vigne, chou, epinards", "ورق العنب والكرنب والسبانخ", "forbidden_legumes_greens", "forbidden", ["feuille de vigne", "chou", "epinard"], ["ورق عنب", "كرنب", "سبانخ"], "Feuilles de vigne, chou, epinards interdits selon le document.", ["courgette_aubergine_farcie"]),
    ("salades", "Salades crues", "السلطات بأنواعها", "forbidden_legumes_greens", "forbidden", ["salade", "salades"], ["سلطة"], "Salades crues interdites selon le document.", ["courgette_aubergine_farcie"]),
    ("pasteque_melon", "Pasteque et melon", "البطيخ والشمام", "forbidden_fruits_vegetables", "forbidden", ["pasteque", "melon"], ["بطيخ", "شمام"], "Pasteque et melon interdits selon le document.", ["raisin", "grenade", "pomme_epluchee"]),
    ("orange_kiwi_citron", "Orange, kiwi, citron", "البرتقال والكيوي والليمون", "forbidden_fruits_vegetables", "forbidden", ["orange", "kiwi", "citron", "agrume"], ["برتقال", "كيوي", "ليمون"], "Agrumes, kiwi interdits selon le document.", ["raisin", "grenade", "fraise", "cerise"]),
    ("avocat_papaye", "Avocat et papaye", "الأفوكادو والبابايا", "forbidden_fruits_vegetables", "forbidden", ["avocat", "papaye"], ["أفوكادو", "بابايا"], "Avocat et papaye interdits selon le document.", ["beurre_beldi", "creme_naturelle"]),
    ("oignon_ail_cru", "Oignon et ail crus", "البصل والثوم النيء", "forbidden_fruits_vegetables", "forbidden", ["oignon", "ail"], ["بصل", "ثوم"], "Oignon et ail crus interdits selon le document.", ["thym_zaatar", "vinaigre_naturel"]),
    ("concombre_courgette_carotte", "Concombre, courgette, carotte", "الخيار والكوسة والجزر", "forbidden_fruits_vegetables", "forbidden", ["concombre", "courgette", "carotte"], ["خيار", "كوسة", "جزر"], "Concombre, courgette, carotte interdits selon le document.", ["pomme_de_terre", "patate_douce"]),
    ("medicaments_chimiques", "Medicaments chimiques et complements", "الأدوية الكيميائية والمكملات", "forbidden_meds_industrial", "caution", ["medicament", "médicament", "complement", "vitamine", "traitement"], ["دواء", "أدوية", "مكملات", "فيتامينات", "علاج"], "Le document les classe a eviter, mais ne jamais arreter un traitement sans avis medical.", []),
    ("antibiotiques_tension_diabete", "Antibiotiques, traitements tension/diabete", "المضادات الحيوية وأدوية الضغط والسكر", "forbidden_meds_industrial", "caution", ["antibiotique", "tension", "diabete", "insuline"], ["مضاد حيوي", "ضغط", "سكر"], "Suivre imperativement l'avis medical ; ne jamais arreter ces traitements.", []),
    ("graines_concentrees", "Psyllium, graines de lin, chia", "بذور السيليوم والكتان والشيا", "forbidden_meds_industrial", "forbidden", ["psyllium", "lin", "chia"], ["سيليوم", "كتان", "شيا"], "Graines concentrees interdites selon le document.", ["tahini_sesame", "noix"]),
]

# ---------------------------------------------------------------------------
# Templates de texte (FR / AR) selon le statut
# ---------------------------------------------------------------------------
DESC_AR = {
    "essential":  "حسب الوثيقة، {ar} من أساسيات النظام.",
    "daily":      "حسب الوثيقة، {ar} يُؤخذ يومياً.",
    "weekly":     "حسب الوثيقة، {ar} من المسموح بتكرار أسبوعي.",
    "occasional": "حسب الوثيقة، {ar} يُؤكل أحياناً فقط.",
    "forbidden":  "حسب الوثيقة، {ar} من الممنوعات.",
    "caution":    "حسب الوثيقة، يُذكر ضمن ما يُتجنّب، مع وجوب استشارة الطبيب.",
    "unknown":    "غير مذكور في الوثيقة.",
}
RECO_FR = {
    "allowed":   "Information documentaire, sans promesse medicale. Respecter la frequence indiquee.",
    "forbidden": "Classe interdit selon le document. Voir les alternatives proposees.",
    "caution":   "Ne jamais arreter ou modifier un traitement sans avis medical.",
}
RECO_AR = {
    "allowed":   "معلومة من الوثيقة بدون أي وعد طبي. التزم بالتكرار المذكور.",
    "forbidden": "مصنّف ممنوعاً حسب الوثيقة. انظر البدائل المقترحة.",
    "caution":   "لا توقف أو تعدّل أي علاج دون استشارة الطبيب.",
}


def authorization(status):
    if status == "forbidden":
        return "forbidden"
    if status == "caution":
        return "caution"
    if status == "unknown":
        return "unknown"
    return "allowed"


def build_food(item):
    fid, fr, ar, cat, status, syn_fr, syn_ar, note, alts = item
    auth = authorization(status)
    return {
        "id": fid,
        "nom_fr": fr,
        "nom_ar": ar,
        "synonymes_fr": syn_fr,
        "synonymes_ar": syn_ar,
        "categorie": cat,
        "statut": status,
        "autorisation_document": auth,
        "description_fr": "Selon le document : " + note,
        "description_ar": DESC_AR.get(status, DESC_AR["unknown"]).format(ar=ar),
        "recommandation_fr": RECO_FR[auth if auth in RECO_FR else "allowed"],
        "recommandation_ar": RECO_AR[auth if auth in RECO_AR else "allowed"],
        "alternatives_ids": alts,
        "image": fid + ".png",
        "source": SOURCE,
        "niveau_confiance": "document",
        "medical_warning": fid in ("medicaments_chimiques", "antibiotiques_tension_diabete"),
        "date_mise_a_jour": DATE,
    }


def build_category(item):
    cid, fr, ar, icon, group = item
    return {
        "id": cid,
        "nom_fr": fr,
        "nom_ar": ar,
        "icon": icon,
        "group": group,
    }


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    out = os.path.join(here, "..", "assets", "data")
    os.makedirs(out, exist_ok=True)

    categories = [build_category(c) for c in CATEGORIES]
    foods = [build_food(f) for f in FOODS]

    # Verification : toute categorie d'aliment existe, toute alternative existe.
    cat_ids = {c["id"] for c in categories}
    food_ids = {f["id"] for f in foods}
    problems = []
    for f in foods:
        if f["categorie"] not in cat_ids:
            problems.append("Categorie inconnue: %s (%s)" % (f["categorie"], f["id"]))
        for a in f["alternatives_ids"]:
            if a not in food_ids:
                problems.append("Alternative inconnue: %s (dans %s)" % (a, f["id"]))
    if problems:
        print("ATTENTION, incoherences detectees :")
        for p in problems:
            print("  - " + p)

    with open(os.path.join(out, "categories.json"), "w", encoding="utf-8") as fh:
        json.dump(categories, fh, ensure_ascii=False, indent=2)
    with open(os.path.join(out, "foods.json"), "w", encoding="utf-8") as fh:
        json.dump(foods, fh, ensure_ascii=False, indent=2)

    print("OK : %d categories, %d aliments generes." % (len(categories), len(foods)))


if __name__ == "__main__":
    main()
