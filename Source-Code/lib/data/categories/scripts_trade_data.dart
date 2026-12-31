import '../../models/heritage_models.dart';

/// Ancient Scripts & Trade Routes categories (12 topics, 24 facts).
const HeritageCategory scriptsCategory = HeritageCategory(
  id: 'cat-scripts',
  title: 'Ancient Scripts & Epigraphy',
  region: 'Mediterranean, Asia & Americas',
  era: '3200 BCE – 1600 CE',
  summary:
      'Writing systems, bilingual keys, and scholarly archives that preserved human memory.',
  tags: ['scripts', 'epigraphy', 'manuscripts'],
  factText:
      'Writing emerged independently across Mesopotamia, Egypt, China, and Mesoamerica, evolving from record-keeping to literature.',
  example: 'Sumerian clay tablets, the Rosetta Stone, and Timbuktu manuscripts.',
  historicalContext:
      'Deciphering lost scripts unlocked millennia of law codes, poetry, astronomy, and trade ledgers.',
  iconName: 'history_edu',
  topics: [
    HeritageTopic(
      id: 'script-cuneiform',
      categoryId: 'cat-scripts',
      title: 'Mesopotamian Cuneiform Tablets',
      region: 'Mesopotamia',
      era: '3200 BCE – 75 CE',
      summary: 'Wedge-shaped reed impressions pressed onto damp river clay tablets.',
      tags: ['sumer', 'clay', 'accounting'],
      factText:
          'Earliest proto-cuneiform tablets tracked grain rations, livestock, and temple harvests before representing full spoken Sumerian and Akkadian.',
      example:
          'The Library of Ashurbanipal at Nineveh preserved over 30,000 baked clay fragments including the Epic of Gilgamesh.',
      historicalContext:
          'Fires that destroyed ancient palaces unintentionally baked clay archives into near-indestructible records.',
      facts: [
        LearningFact(
          id: 'fact-script-cuneiform-1',
          topicId: 'script-cuneiform',
          title: 'Reed Stylus & Polyphonic Signs',
          region: 'Sumer & Akkad',
          era: '3000 – 2000 BCE',
          summary: 'Triangular reed tips created crisp wedges faster than curved drawing.',
          tags: ['reed', 'phonetics'],
          factText:
              'Scribes rotated a cut reed stylus against wet clay, turning pictographs into abstract wedge clusters adapted across a dozen languages.',
          example:
              'Hittite, Elamite, and Old Persian scribes all borrowed or adapted cuneiform script.',
          historicalContext:
              'Eduba scribal schools trained students through bilingual vocabulary lists and proverbs.',
        ),
        LearningFact(
          id: 'fact-script-cuneiform-2',
          topicId: 'script-cuneiform',
          title: 'Clay Envelopes & Cylinder Seals',
          region: 'Babylonia & Assyria',
          era: '2100 – 1700 BCE',
          summary: 'Tamper-evident hollow clay bullae encased legal contracts.',
          tags: ['law', 'seals'],
          factText:
              'Merchants wrapped contracts in a clay envelope stamped with carved cylinder seals; breaking the outer shell verified authenticity in disputes.',
          example:
              'Old Assyrian merchant letters from Kanesh document family textile and tin trade.',
          historicalContext:
              'Legal codes like Hammurabi’s stele publicly displayed standardized penalties and contracts.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'script-rosetta',
      categoryId: 'cat-scripts',
      title: 'The Rosetta Stone',
      region: 'Egypt',
      era: '196 BCE',
      summary: 'Trilingual granite-like granodiorite stele that enabled decipherment of Egyptian hieroglyphs.',
      tags: ['egypt', 'hieroglyphs', 'translation'],
      factText:
          'The Rosetta Stone inscribes a single Ptolemaic decree in Hieroglyphs, Demotic cursive, and Ancient Greek.',
      example:
          'Jean-Francois Champollion compared royal cartouches for Ptolemy and Cleopatra to prove hieroglyphs mixed sound and meaning signs.',
      historicalContext:
          'Priests at Memphis issued the decree honoring young King Ptolemy V Epiphanes for tax remissions.',
      facts: [
        LearningFact(
          id: 'fact-script-rosetta-1',
          topicId: 'script-rosetta',
          title: 'Cartouche Phonetic Clues',
          region: 'Nile Delta',
          era: '196 BCE / 1822 CE',
          summary: 'Oval cartouche rings marked royal names inside monumental inscriptions.',
          tags: ['cartouche', 'champollion'],
          factText:
              'Thomas Young and Champollion matched repeated Greek letters in "Ptolemaios" and "Kleopatra" against oval royal rings.',
          example:
              'Shared P, T, O, and L phonetic glyphs confirmed hieroglyphs encoded spoken consonants and vowels.',
          historicalContext:
              'Decipherment in 1822 founded modern Egyptology from primary sources.',
        ),
        LearningFact(
          id: 'fact-script-rosetta-2',
          topicId: 'script-rosetta',
          title: 'Three-Script Civic Readership',
          region: 'Ptolemaic Egypt',
          era: '2nd Century BCE',
          summary: 'Each script addressed a distinct literate audience in Memphis.',
          tags: ['demotic', 'greek'],
          factText:
              'Hieroglyphs spoke to temple tradition, Demotic served everyday Egyptian administration, and Greek served Hellenistic rulers.',
          example:
              'The Philae Obelisk provided additional bilingual Greek-hieroglyphic names for verification.',
          historicalContext:
              'Multilingual decrees were erected across major temple courtyards throughout Egypt.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'script-phoenician',
      categoryId: 'cat-scripts',
      title: 'Phoenician Maritime Alphabet',
      region: 'Levant & Mediterranean',
      era: '1050 – 300 BCE',
      summary: 'A compact 22-letter consonant alphabet carried by Mediterranean traders.',
      tags: ['alphabet', 'levant', 'commerce'],
      factText:
          'By reducing hundreds of syllabic signs to 22 consonant letters, the Phoenician abjad made literacy faster for merchants and artisans.',
      example:
          'The Ahiram Sarcophagus in Byblos preserves one of the earliest monumental Phoenician inscriptions.',
      historicalContext:
          'Greek colonists adopted Phoenician letter shapes and repurposed unused consonant signs for vowels.',
      facts: [
        LearningFact(
          id: 'fact-script-phoenician-1',
          topicId: 'script-phoenician',
          title: 'From Abjad to Vowelized Alphabet',
          region: 'Byblos & Greece',
          era: '10th – 8th Century BCE',
          summary: 'Aleph, Beth, Gimel evolved into Alpha, Beta, Gamma.',
          tags: ['abjad', 'greek'],
          factText:
              'Phoenician letter names originally meant everyday objects—aleph (ox), beth (house), mem (water)—before becoming abstract sounds.',
          example:
              'Both Latin and Cyrillic alphabets trace their lineage back to Phoenician via Greek and Etruscan.',
          historicalContext:
              'Port cities such as Tyre, Sidon, and Carthage spread alphabetic writing west to Iberia.',
        ),
        LearningFact(
          id: 'fact-script-phoenician-2',
          topicId: 'script-phoenician',
          title: 'Papyrus & Lead Commercial Records',
          region: 'Mediterranean',
          era: '9th – 5th Century BCE',
          summary: 'Byblos gave its name to Greek "biblion" (book) through papyrus trade.',
          tags: ['papyrus', 'byblos'],
          factText:
              'Phoenician ports transshipped Egyptian papyrus across the Aegean, linking coastal commerce directly with literary culture.',
          example:
              'Bilingual Phoenician-Luwian inscriptions at Karatepe helped scholars read Anatolian hieroglyphs.',
          historicalContext:
              'Compact alphabets accelerated written contracts, ship manifests, and civic laws.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'script-dunhuang',
      categoryId: 'cat-scripts',
      title: 'Dunhuang Cave Manuscripts',
      region: 'Gansu, China',
      era: '400 – 1002 CE',
      summary: 'A sealed library cave preserving 50,000 Silk Road scrolls across multiple languages.',
      tags: ['silk-road', 'woodblock', 'scrolls'],
      factText:
          'Mogao Cave 17 held the world’s earliest dated printed book—the 868 CE woodblock Diamond Sutra—alongside medical, astronomical, and poetic texts.',
      example:
          'The Dunhuang Star Chart maps over 1,300 northern hemisphere stars in ink on mulberry paper.',
      historicalContext:
          'Sealed around the early 11th century in dry desert air, the cave safeguarded centuries of Eurasian exchange.',
      facts: [
        LearningFact(
          id: 'fact-script-dunhuang-1',
          topicId: 'script-dunhuang',
          title: 'The 868 CE Diamond Sutra',
          region: 'Dunhuang',
          era: '868 CE',
          summary: 'Earliest surviving dated complete woodblock-printed scroll.',
          tags: ['printing', 'tang'],
          factText:
              'Printer Wang Jie carved both intricate Buddha illustrations and crisp Chinese characters onto wooden blocks nearly six centuries before Gutenberg.',
          example:
              'Seven paper sheets were pasted edge-to-edge into a continuous 5-meter scroll.',
          historicalContext:
              'Woodblock printing lowered the cost of reproducing calendars, primers, and religious texts.',
        ),
        LearningFact(
          id: 'fact-script-dunhuang-2',
          topicId: 'script-dunhuang',
          title: 'Multilingual Silk Road Crossroads',
          region: 'Hexi Corridor',
          era: '5th – 10th Century CE',
          summary: 'Scrolls survived in Chinese, Tibetan, Sogdian, Sanskrit, Uighur, and Hebrew.',
          tags: ['translation', 'oasis'],
          factText:
              'Monasteries at oasis junctions acted as translation workshops, guesthouses, and repositories for travelers crossing the Taklamakan edge.',
          example:
              'A 9th-century Hebrew prayer fragment found at Dunhuang proves Jewish merchants traveled the eastern Silk Road.',
          historicalContext:
              'Dry desert conditions preserved fragile hemp and mulberry paper for nearly a millennium.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'script-maya',
      categoryId: 'cat-scripts',
      title: 'Mayan Logosyllabic Glyphs',
      region: 'Mesoamerica',
      era: '250 – 1500 CE',
      summary: 'Expressive square glyph blocks combining whole-word logograms and phonetic syllables.',
      tags: ['maya', 'epigraphy', 'codices'],
      factText:
          'Maya scribes could spell the same word in multiple artistic ways by pairing root logograms with CV syllable complements.',
      example:
          'Stelae at Copan and Palenque record dynastic reigns, eclipses, and ceremonial dates with precision.',
      historicalContext:
          'Breakthroughs by Yuri Knorozov and Tatiana Proskouriakoff in the mid-20th century unlocked Mayan history.',
      facts: [
        LearningFact(
          id: 'fact-script-maya-1',
          topicId: 'script-maya',
          title: 'Phonetic Syllables & Artistic Freedom',
          region: 'Guatemala & Yucatan',
          era: 'Classic Maya Period',
          summary: 'Scribes painted glyphs on bark-paper codices, ceramics, and limestone stelae.',
          tags: ['syllabary', 'palace'],
          factText:
              'Read in paired columns from top to bottom and left to right, Mayan glyph blocks blend calligraphy with miniature portraiture.',
          example:
              'The Tablet of the 96 Glyphs at Palenque is celebrated for its fluid calligraphic precision.',
          historicalContext:
              'Only four pre-Columbian Maya bark-paper codices—Dresden, Madrid, Paris, and Grolier—survive today.',
        ),
        LearningFact(
          id: 'fact-script-maya-2',
          topicId: 'script-maya',
          title: 'Zero Placeholder & Long Count',
          region: 'Mesoamerica',
          era: '3rd – 9th Century CE',
          summary: 'Shell-shaped zero enabled vast astronomical calculations.',
          tags: ['mathematics', 'zero'],
          factText:
              'Mayan vigesimal (base-20) notation used a stylized shell for zero centuries before positional zero spread widely in Europe.',
          example:
              'The Dresden Codex predicts Venus synodic cycles and lunar eclipse intervals across decades.',
          historicalContext:
              'Maya scribes held high aristocratic rank, often signing their names on painted vessels.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'script-timbuktu',
      categoryId: 'cat-scripts',
      title: 'Timbuktu Scholarly Archives',
      region: 'Mali, West Africa',
      era: '1300 – 1700 CE',
      summary: 'Hundreds of thousands of family-held manuscripts on astronomy, law, poetry, and medicine.',
      tags: ['timbuktu', 'sahel', 'libraries'],
      factText:
          'At its height, Timbuktu’s Sankore and private scholarly libraries hosted 25,000 students and copied works in Arabic and Ajami.',
      example:
          'Tarikh al-Sudan chronicles the intellectual and political history of the Songhai Empire.',
      historicalContext:
          'Salt, gold, and books moved together across trans-Saharan trade routes, making manuscripts prized wealth.',
      facts: [
        LearningFact(
          id: 'fact-script-timbuktu-1',
          topicId: 'script-timbuktu',
          title: 'Ajami & Calligraphic Variants',
          region: 'Niger Bend',
          era: '15th – 17th Century CE',
          summary: 'Scholars wrote Songhai, Fulfulde, and Tamasheq using adapted Arabic script.',
          tags: ['ajami', 'scholarship'],
          factText:
              'Local ink recipes combined soot, gum arabic, and plant tannins, resisting fading across centuries of Sahel storage.',
          example:
              'Ahmad Baba of Timbuktu authored over forty treatises on jurisprudence and grammar.',
          historicalContext:
              'Families preserved manuscripts in leather chests and buried trunks during periods of conflict.',
        ),
        LearningFact(
          id: 'fact-script-timbuktu-2',
          topicId: 'script-timbuktu',
          title: 'Astronomy & Civic Mediation Texts',
          region: 'West Africa',
          era: '16th Century CE',
          summary: 'Manuscripts include star tables, inheritance ethics, and peaceful conflict resolution.',
          tags: ['astronomy', 'archives'],
          factText:
              'Timbuktu diagrams tracked planetary conjunctions alongside practical treatises on veterinary care and trade contracts.',
          example:
              'The Mamma Haidara Commemorative Library curates thousands of restored family codices.',
          historicalContext:
              'Community-led evacuations in 2012–2013 rescued over 350,000 manuscripts to Bamako for safekeeping.',
        ),
      ],
    ),
  ],
);

const HeritageCategory tradeCategory = HeritageCategory(
  id: 'cat-trade',
  title: 'Trade Routes & Maritime Heritage',
  region: 'Eurasia, Africa & Oceania',
  era: '1200 BCE – 1700 CE',
  summary:
      'Overland caravanserais and oceanic networks that carried goods, ideas, and navigation craft.',
  tags: ['trade', 'navigation', 'maritime'],
  factText:
      'Long-distance exchange depended on seasonal winds, rest-stop infrastructure, and precise navigational memory.',
  example: 'Silk Road caravanserais, monsoon dhows, and Polynesian stick charts.',
  historicalContext:
      'Interconnected markets transformed crops, technologies, and artistic styles across hemispheres.',
  iconName: 'explore',
  topics: [
    HeritageTopic(
      id: 'trade-silk-road',
      categoryId: 'cat-trade',
      title: 'Silk Road Caravanserais',
      region: 'Central Asia & Anatolia',
      era: '130 BCE – 1500 CE',
      summary: 'Fortified roadside inns spaced one day’s camel march apart along Eurasian trade arteries.',
      tags: ['caravanserai', 'central-asia', 'silk'],
      factText:
          'Spaced roughly 30 to 40 kilometers apart, caravanserais offered free initial lodging, stables, baths, and secure courtyards for merchants.',
      example:
          'Tash Rabat in Kyrgyzstan and Sultanhani in Anatolia preserve vaulted stone chambers around central halls.',
      historicalContext:
          'Caravanserais turned perilous mountain and steppe trails into reliable corridors linking Xi’an to the Mediterranean.',
      facts: [
        LearningFact(
          id: 'fact-trade-silk-1',
          topicId: 'trade-silk-road',
          title: 'Day-March Network Spacing',
          region: 'Transoxiana & Persia',
          era: '10th – 14th Century CE',
          summary: 'Interval planning matched heavily laden camel caravan endurance.',
          tags: ['logistics', 'oasis'],
          factText:
              'Caravans traveled at roughly 4 kilometers per hour, making 30-kilometer intervals ideal between fortified water-equipped inns.',
          example:
              'Ribat-i Sharaf along the Nishapur-Merv road features baked brick courtyards and cisterns.',
          historicalContext:
              'Rulers funded caravanserais because predictable trade tariffs enriched regional treasuries.',
        ),
        LearningFact(
          id: 'fact-trade-silk-2',
          topicId: 'trade-silk-road',
          title: 'Beyond Silk: Paper, Glass & Spices',
          region: 'Eurasia',
          era: '2nd – 14th Century CE',
          summary: 'Ideas, paper technology, and cobalt pigments traveled beside textiles.',
          tags: ['exchange', 'ceramics'],
          factText:
              'Persian cobalt oxide traveled east to decorate Ming blue-and-white porcelain while Chinese papermaking moved west to Samarkand and Baghdad.',
          example:
              'Bukhara and Samarkand served as cosmopolitan relay hubs for Sogdian multilingual merchants.',
          historicalContext:
              'Silk Road networks operated as shifting braided trails rather than a single paved highway.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'trade-monsoon',
      categoryId: 'cat-trade',
      title: 'Indian Ocean Monsoon Navigation',
      region: 'East Africa, Arabia & India',
      era: '100 – 1600 CE',
      summary: 'Predictable reversing seasonal winds linked Swahili ports, Arabian dhows, and Indian harbors.',
      tags: ['monsoon', 'dhow', 'swahili'],
      factText:
          'From November to March, northeast monsoon winds carried ships toward East Africa; from April to September, southwest winds propelled them back to India and Arabia.',
      example:
          'Kilwa Kisiwani and Lamu grew wealthy as Swahili stone towns awaiting seasonal monsoon fleets.',
      historicalContext:
          'The 1st-century Greek handbook Periplus of the Erythraean Sea already documented monsoon sailing schedules.',
      facts: [
        LearningFact(
          id: 'fact-trade-monsoon-1',
          topicId: 'trade-monsoon',
          title: 'Sewn-Plank Lateen Dhows',
          region: 'Arabian Sea & Swahili Coast',
          era: '8th – 16th Century CE',
          summary: 'Coconut-coir rope stitching gave hulls flexibility in coral surf.',
          tags: ['shipbuilding', 'coir'],
          factText:
              'Traditional Indian Ocean ships stitched Malabar teak planks with coconut-husk cordage instead of iron nails, avoiding rust and flexing over swells.',
          example:
              'The 9th-century Belitung shipwreck off Indonesia revealed an Arab sewn-plank dhow carrying 60,000 Changsha ceramics.',
          historicalContext:
              'Triangular lateen sails allowed nimble tacking along coastal currents.',
        ),
        LearningFact(
          id: 'fact-trade-monsoon-2',
          topicId: 'trade-monsoon',
          title: 'Kamal Star-Altitude Boards',
          region: 'Indian Ocean',
          era: '10th – 15th Century CE',
          summary: 'A pocket-sized wooden card and knotted cord measured latitude from Polaris.',
          tags: ['navigation', 'kamal'],
          factText:
              'Navigators held a rectangular horn or wood card at a knotted cord distance between teeth and horizon to match port latitudes.',
          example:
              'Navigator Ahmad ibn Majid compiled detailed monsoon star-tables and reef warnings in the 15th century.',
          historicalContext:
              'Shared maritime Arabic, Swahili, and Gujarati vocabularies reflected centuries of peaceful oceanic commerce.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'trade-phoenician-sea',
      categoryId: 'cat-trade',
      title: 'Phoenician Cedar & Purple Voyages',
      region: 'Mediterranean & Atlantic',
      era: '1200 – 500 BCE',
      summary: 'Deep-keel merchant biremes carried Tyrian purple dye, Lebanese cedar, and Iberian silver.',
      tags: ['tyre', 'carthage', 'dye'],
      factText:
          'Phoenician shipwrights introduced mortise-and-tenon hull joinery and ribbed framing capable of open-sea crossings out of sight of land.',
      example:
          'Cadiz (Gadir) and Carthage began as strategic Phoenician maritime outposts.',
      historicalContext:
          'Navigating at night by the Little Bear (Phoenician Star), mariners linked eastern metals to western tin.',
      facts: [
        LearningFact(
          id: 'fact-trade-phoen-1',
          topicId: 'trade-phoenician-sea',
          title: 'Tyrian Murex Shell Dye',
          region: 'Tyre & Sidon',
          era: '1st Millennium BCE',
          summary: 'Thousands of sea snails yielded grams of colorfast royal purple.',
          tags: ['textiles', 'murex'],
          factText:
              'Coastal dye workshops processed Bolinus brandaris sea snails into lightfast crimson-violet wool sought across Mesopotamia and Rome.',
          example:
              'Excavated shell mounds near Sidon and Kerkuane testify to industrial-scale marine dye production.',
          historicalContext:
              'Purple garments became an enduring Mediterranean symbol of civic and royal authority.',
        ),
        LearningFact(
          id: 'fact-trade-phoen-2',
          topicId: 'trade-phoenician-sea',
          title: 'Sunken Amphora Cargo Architecture',
          region: 'Central Mediterranean',
          era: '8th – 6th Century BCE',
          summary: 'Pointed amphora jars stacked neatly in layered ship holds.',
          tags: ['amphora', 'maritime'],
          factText:
              'Phoenician transport amphorae tapered at the base so crews could wedge jars tightly in sand or dunnage against rolling waves.',
          example:
              'Deepwater wrecks off Ashkelon yielded intact Canaanite-Phoenician wine amphorae coated inside with pine resin.',
          historicalContext:
              'Standardized ceramic vessels enabled bulk olive oil and wine trade across coastal ports.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'trade-trans-sahara',
      categoryId: 'cat-trade',
      title: 'Trans-Saharan Gold & Salt Routes',
      region: 'West & North Africa',
      era: '500 – 1600 CE',
      summary: 'Camel caravans exchanged Saharan rock salt slabs for West African alluvial gold.',
      tags: ['sahara', 'ghana', 'mali'],
      factText:
          'Taghaza salt mines produced thick white salt slabs traded pound-for-pound in humid southern zones where dietary salt was scarce.',
      example:
          'Gao, Djenné, and Sijilmasa flourished as northern and southern caravan gateways.',
      historicalContext:
          'Mali ruler Mansa Musa’s 1324 pilgrimage highlighted West Africa’s vast gold reserves across the Mediterranean.',
      facts: [
        LearningFact(
          id: 'fact-trade-sahara-1',
          topicId: 'trade-trans-sahara',
          title: 'Camel Adaptation & Night Crossings',
          region: 'Sahara',
          era: '4th – 15th Century CE',
          summary: 'Dromedary camels revolutionized desert logistics with 150-kilogram loads.',
          tags: ['caravans', 'navigation'],
          factText:
              'Guided by Tuareg and Sanhaja pathfinders using stars and dune wind-ripples, winter caravans marched overnight to avoid noon heat.',
          example:
              'The Catalan Atlas of 1375 prominently portrays Mansa Musa seated beside Saharan caravan trails.',
          historicalContext:
              'Trans-Saharan trade sustained urban craft guilds, brass-casting, and mosque-university centers.',
        ),
        LearningFact(
          id: 'fact-trade-sahara-2',
          topicId: 'trade-trans-sahara',
          title: 'Silent Barter & Standard Gold Weights',
          region: 'Bambuk & Bure',
          era: '10th – 15th Century CE',
          summary: 'Cast bronze Akan weights standardized fine gold dust measurements.',
          tags: ['weights', 'gold'],
          factText:
              'Asante and neighboring merchants crafted geometric and figurative brass weights calibrated to North African mithqal standards.',
          example:
              'Tiny brass weights depicted proverbs, mudfish, shields, and ceremonial stools.',
          historicalContext:
              'Shared weight standards allowed fair conversion between Sahelian gold dust and Mediterranean dinars.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'trade-hanseatic',
      categoryId: 'cat-trade',
      title: 'Hanseatic Maritime Guilds',
      region: 'Baltic & North Sea',
      era: '1159 – 1669 CE',
      summary: 'A confederation of merchant towns unifying harbor law, lighthouses, and cog shipping.',
      tags: ['baltic', 'guilds', 'cogs'],
      factText:
          'Centered on Lübeck, the Hanseatic League linked Bergen, Bruges, London, and Novgorod under shared commercial treaties.',
      example:
          'Bryggen’s wooden gabled wharves in Bergen still preserve a medieval Hanseatic Kontor trading quarter.',
      historicalContext:
          'Flat-bottomed oak cogs carried bulk timber, Baltic grain, salted herring, and Flemish woolens.',
      facts: [
        LearningFact(
          id: 'fact-trade-hanse-1',
          topicId: 'trade-hanseatic',
          title: 'The Clinker-Built Cog & Sternpost Rudder',
          region: 'Northern Europe',
          era: '13th – 14th Century CE',
          summary: 'Sternpost rudders gave tall cargo cogs far stronger helm control in rough seas.',
          tags: ['ships', 'rudder'],
          factText:
              'Replacing side steering oars with a central pintle-and-gudgeon rudder allowed high-sided cogs to carry over 200 tons of bulk cargo.',
          example:
              'The 1380 Bremen Cog wreck shows overlapping hull strakes caulked with moss and wooden laths.',
          historicalContext:
              'Higher cargo capacity transformed grain and timber into affordable regional commodities.',
        ),
        LearningFact(
          id: 'fact-trade-hanse-2',
          topicId: 'trade-hanseatic',
          title: 'Kontor Enclaves & Harbor Courts',
          region: 'Bergen, London & Novgorod',
          era: '14th – 15th Century CE',
          summary: 'Autonomous merchant compounds enforced standardized weights and dispute arbitration.',
          tags: ['law', 'ports'],
          factText:
              'Hanseatic Kontors maintained their own seals, chapels, and warehouses inside foreign ports to guarantee contract continuity.',
          example:
              'The Steelyard in London operated for centuries as the League’s English trading enclave.',
          historicalContext:
              'Maritime customs compiled in the Laws of Wisby influenced northern admiralty law.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'trade-polynesian',
      categoryId: 'cat-trade',
      title: 'Polynesian Wayfinding Canoes',
      region: 'Pacific Oceania',
      era: '1000 BCE – 1400 CE',
      summary: 'Non-instrument ocean navigation across thousands of kilometers using stars, swells, and birds.',
      tags: ['pacific', 'wayfinding', 'canoes'],
      factText:
          'Master navigators memorized star compasses and detected subtle ocean swell refractions bouncing off unseen islands.',
      example:
          'Marshallese rebbelib stick charts mapped wave interference patterns around atolls using coconut ribs and cowrie shells.',
      historicalContext:
          'Double-hulled voyaging canoes settled the vast Polynesian Triangle from Hawai‘i to Aotearoa and Rapa Nui.',
      facts: [
        LearningFact(
          id: 'fact-trade-poly-1',
          topicId: 'trade-polynesian',
          title: 'Star Compass & Swell Feel',
          region: 'Oceania',
          era: '1st – 2nd Millennium CE',
          summary: 'Navigators steered by rising/setting horizon stars and hull-pitching swells.',
          tags: ['stars', 'ocean'],
          factText:
              'When clouds hid the night sky, trained navigators read the rhythmic pitch of the canoe to track primary trade-wind swells.',
          example:
              'The modern voyaging canoe Hōkūle‘a revived traditional non-instrument crossings between Hawai‘i and Tahiti in 1976.',
          historicalContext:
              'Micronesian navigator Mau Piailug helped pass live oral wayfinding traditions to a new generation.',
        ),
        LearningFact(
          id: 'fact-trade-poly-2',
          topicId: 'trade-polynesian',
          title: 'Island-Screen Seabird & Cloud Clues',
          region: 'Polynesia & Micronesia',
          era: 'Traditional Era',
          summary: 'Land-nesting terns and greenish lagoon sky reflections expand an island’s target radius.',
          tags: ['ecology', 'atolls'],
          factText:
              'White terns and noddies fly out up to 50 kilometers to fish at dawn and return straight toward land at dusk, guiding canoes home.',
          example:
              'Stationary cumulus clouds and faint turquoise under-cloud glow betray shallow coral lagoons over the horizon.',
          historicalContext:
              'Intentional two-way voyages carried breadfruit, taro, pandanus, and obsidian tools across archipelagos.',
        ),
      ],
    ),
  ],
);
