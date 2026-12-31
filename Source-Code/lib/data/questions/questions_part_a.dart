import '../../models/quiz_models.dart';

/// Offline heritage quiz questions for Architecture, Sacred, Scripts, and Trade (48 questions).
final List<QuizQuestion> quizQuestionsPartA = <QuizQuestion>[
  // --- cat-architecture (12 questions: 4 easy, 4 medium, 4 hard; 8 MCQ, 4 T/F) ---
  const QuizQuestion(
    id: 'q-arch-1',
    topicId: 'arch-aqueducts',
    categoryId: 'cat-architecture',
    prompt: 'What force primarily moved water along Roman aqueduct channels?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.easy,
    options: [
      'Continuous gentle gravity slope',
      'Steam-powered piston pumps',
      'Windmill screw turbines',
      'Tidal locks at river mouths',
    ],
    correctOptionIndex: 0,
    explanation:
        'Roman aqueducts maintained slight downward gradients so spring water flowed smoothly by gravity alone.',
    historicalContext:
        'Surveyors checked gentle grades with the chorobates leveling beam.',
  ),
  const QuizQuestion(
    id: 'q-arch-2',
    topicId: 'arch-aqueducts',
    categoryId: 'cat-architecture',
    prompt: 'Which Roman volcanic ash material enabled waterproof hydraulic mortar?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: ['Pozzolana', 'Alabaster', 'Basalt', 'Bitumen'],
    correctOptionIndex: 0,
    explanation:
        'Pozzolana volcanic ash reacted with slaked lime to harden even in wet aqueduct conduits and harbor piers.',
    historicalContext:
        'Crushed terracotta mixed into lime mortar created waterproof opus signinum.',
  ),
  const QuizQuestion(
    id: 'q-arch-3',
    topicId: 'arch-gothic',
    categoryId: 'cat-architecture',
    prompt: 'Why did Gothic master masons place heavy stone pinnacles atop outer buttress piers?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.hard,
    options: [
      'To add vertical weight stabilizing lateral vault thrust',
      'To anchor lightning rods for copper bell towers',
      'To counterweight stained glass shutters',
      'To house rooftop rainwater cisterns',
    ],
    correctOptionIndex: 0,
    explanation:
        'Adding vertical downward weight redirected outward vault thrust safely inside the supporting pier core.',
    historicalContext:
        'Gothic spires and pinnacles unified structural statics with vertical visual rhythm.',
  ),
  const QuizQuestion(
    id: 'q-arch-4',
    topicId: 'arch-stepwells',
    categoryId: 'cat-architecture',
    prompt: 'In western India, what were monumental stepped subterranean reservoirs called?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.easy,
    options: ['Vavs or baoris', 'Qanats', 'Ziggurats', 'Nymphaea'],
    correctOptionIndex: 0,
    explanation:
        'Stepwells known as vavs in Gujarat and baoris in Rajasthan descended multiple stories to reach seasonal water tables.',
    historicalContext:
        'Rani ki Vav in Patan protected drinking water while offering cool shaded pavilions.',
  ),
  const QuizQuestion(
    id: 'q-arch-5',
    topicId: 'arch-inca-masonry',
    categoryId: 'cat-architecture',
    prompt: 'How do mortarless Incan ashlar walls survive strong Andean earthquakes?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'Interlocking blocks shift slightly and re-seat without cracking',
      'Hollow lead rods absorb shock between granite slabs',
      'Rubber tree resin pads cushion each wall corner',
      'Shallow foundations let whole palaces slide on sand',
    ],
    correctOptionIndex: 0,
    explanation:
        'Tightly dressed polygonal stone blocks without brittle mortar can vibrate slightly during tremors and settle back cleanly.',
    historicalContext:
        'Trapezoidal doorways and inward-leaning walls further boosted lateral stability.',
  ),
  const QuizQuestion(
    id: 'q-arch-6',
    topicId: 'arch-qanat',
    categoryId: 'cat-architecture',
    prompt: 'What is the main advantage of running Persian qanat conduits underground?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.easy,
    options: [
      'Preventing evaporation under hot desert sun',
      'Generating hydroelectric power for flour mills',
      'Heating mineral springs for winter baths',
      'Blocking river barges from taxing caravans',
    ],
    correctOptionIndex: 0,
    explanation:
        'Subterranean qanat tunnels carry mountain aquifer water to desert oases with minimal evaporation loss.',
    historicalContext:
        'Vertical air shafts along desert plains mark maintenance access to qanat tunnels.',
  ),
  const QuizQuestion(
    id: 'q-arch-7',
    topicId: 'arch-qanat',
    categoryId: 'cat-architecture',
    prompt: 'In Yazd, tall octagonal badgir windcatchers channel cooler upper breezes over indoor pools.',
    type: QuizQuestionType.trueFalse,
    difficulty: QuizDifficulty.easy,
    options: ['True', 'False'],
    correctOptionIndex: 0,
    explanation:
        'Badgir towers capture elevated winds and direct them across shaded water basins for passive evaporative cooling.',
    historicalContext:
        'Dowlat Abad Garden houses one of Iran’s tallest surviving mud-brick windcatchers.',
  ),
  const QuizQuestion(
    id: 'q-arch-8',
    topicId: 'arch-zimbabwe',
    categoryId: 'cat-architecture',
    prompt: 'How did Great Zimbabwe masons split granite sheets into uniform wall courses?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.hard,
    options: [
      'Heating granite outcrops with fire and cooling them rapidly',
      'Sawing blocks with diamond-tipped bronze blades',
      'Pouring cast lime-slurry into wooden wall forms',
      'Splitting marble strata using winter ice wedges',
    ],
    correctOptionIndex: 0,
    explanation:
        'Thermal shock caused natural exfoliating granite sheets to crack into clean slabs ready for dry-stone coursing.',
    historicalContext:
        'Over 900,000 dry-laid granite blocks form the sweeping walls of Great Zimbabwe.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-arch-9',
    topicId: 'arch-gothic',
    categoryId: 'cat-architecture',
    prompt: 'Pointed Gothic arches create more outward lateral thrust than wide semicircular arches of the same span.',
    difficulty: QuizDifficulty.medium,
    isTrue: false,
    explanation:
        'Pointed arches channel weight more steeply downward, reducing lateral thrust compared to semicircular arches.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-arch-10',
    topicId: 'arch-zimbabwe',
    categoryId: 'cat-architecture',
    prompt: 'Great Zimbabwe’s monumental elliptical enclosure walls were built entirely without mortar.',
    difficulty: QuizDifficulty.medium,
    isTrue: true,
    explanation:
        'The Great Enclosure and Conical Tower rely on battered dry-stone granite courses rather than lime mortar.',
  ),
  const QuizQuestion(
    id: 'q-arch-11',
    topicId: 'arch-stepwells',
    categoryId: 'cat-architecture',
    prompt: 'What structural role do cross-corridor pavilions play inside deep Indian stepwells?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.hard,
    options: [
      'Compression struts bracing trench walls against saturated soil',
      'Cantilevered cranes for lifting brass irrigation buckets',
      'Acoustic echo chambers for monsoon warning drums',
      'Solar chimneys venting subterranean sulfur vapors',
    ],
    correctOptionIndex: 0,
    explanation:
        'Stone pavilion decks brace opposite retaining walls inward so damp monsoon earth cannot buckle the shaft.',
    historicalContext:
        'Adalaj and Rani ki Vav integrate structural bracing with carved columned galleries.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-arch-12',
    topicId: 'arch-inca-masonry',
    categoryId: 'cat-architecture',
    prompt: 'Incan monumental doorways typically taper narrower toward the lintel in a trapezoidal profile.',
    difficulty: QuizDifficulty.hard,
    isTrue: true,
    explanation:
        'Inward-battered walls and trapezoidal openings lowered the center of gravity and improved earthquake resistance.',
  ),

  // --- cat-sacred (12 questions) ---
  const QuizQuestion(
    id: 'q-sacred-1',
    topicId: 'sacred-parthenon',
    categoryId: 'cat-sacred',
    prompt: 'What is "entasis" in Classical Greek temple columns like those of the Parthenon?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'A subtle convex swelling along the column shaft',
      'A gilded bronze ring sealing marble drums',
      'A subterranean drainage gutter beneath steps',
      'An octagonal capital carved with lotus petals',
    ],
    correctOptionIndex: 0,
    explanation:
        'Entasis introduces a gentle outward curve so tall marble columns do not appear concave against bright sky.',
    historicalContext:
        'Combined with an upward-curving stylobate, entasis gave the Parthenon crisp optical poise.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-sacred-2',
    topicId: 'sacred-parthenon',
    categoryId: 'cat-sacred',
    prompt: 'Classical Greek marble temples such as the Parthenon originally featured bright mineral paint pigments.',
    difficulty: QuizDifficulty.easy,
    isTrue: true,
    explanation:
        'Scientific trace analysis confirms reds, blues, and gilding once highlighted friezes and pediments.',
  ),
  const QuizQuestion(
    id: 'q-sacred-3',
    topicId: 'sacred-angkor',
    categoryId: 'cat-sacred',
    prompt: 'Besides symbolism, what essential engineering function does Angkor Wat’s wide moat perform?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'Stabilizing sandy subsoil groundwater beneath the temple',
      'Cooling molten bronze inside central tower foundries',
      'Powering tidal waterwheels for temple lamps',
      'Floating granite blocks up to the third terrace',
    ],
    correctOptionIndex: 0,
    explanation:
        'The moat maintains uniform soil moisture around the sandy foundation so seasonal monsoon swings do not settle unevenly.',
    historicalContext:
        'Angkor’s engineers integrated sacred geometry with regional hydraulic infrastructure.',
  ),
  const QuizQuestion(
    id: 'q-sacred-4',
    topicId: 'sacred-angkor',
    categoryId: 'cat-sacred',
    prompt: 'Toward which cardinal direction does Angkor Wat’s main entrance unusually face?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.hard,
    options: ['West', 'East', 'North', 'South-East'],
    correctOptionIndex: 0,
    explanation:
        'Unlike most east-facing Khmer temples, Angkor Wat opens toward the west and aligns with the spring equinox sunrise.',
    historicalContext:
        'Scholars connect its westward orientation with Vishnu symbolism and Suryavarman II.',
  ),
  const QuizQuestion(
    id: 'q-sacred-5',
    topicId: 'sacred-petra',
    categoryId: 'cat-sacred',
    prompt: 'In what sequence did Nabataean artisans carve Petra’s rose-red cliff facades?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'Top-down from pediment to threshold using cliffside footholds',
      'Bottom-up using floating cedar timber barges',
      'As separate quarry blocks later pinned onto the cliff',
      'By casting red gypsum mortar over brick cores',
    ],
    correctOptionIndex: 0,
    explanation:
        'Carving top-down eliminated heavy scaffolding while letting sculptors stand on rock ledges still to be cut below.',
    historicalContext:
        'Horizontal chisel marks beside Al-Khazneh document this descending carving method.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-sacred-6',
    topicId: 'sacred-petra',
    categoryId: 'cat-sacred',
    prompt: 'Nabataean engineers recessed terracotta water pipelines into the walls of Petra’s Siq canyon.',
    difficulty: QuizDifficulty.easy,
    isTrue: true,
    explanation:
        'Pressurized ceramic pipes and diversion dams protected the canyon and delivered spring water into the city.',
  ),
  const QuizQuestion(
    id: 'q-sacred-7',
    topicId: 'sacred-borobudur',
    categoryId: 'cat-sacred',
    prompt: 'Which volcanic stone forms Borobudur’s nine stacked mandala terraces in Central Java?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.easy,
    options: ['Andesite', 'Travertine', 'Sandstone', 'Serpentine'],
    correctOptionIndex: 0,
    explanation:
        'Roughly two million mortarless interlocking volcanic andesite blocks compose Borobudur.',
    historicalContext:
        'Jaladwara stone waterspouts channel heavy tropical rain safely off every terrace.',
  ),
  const QuizQuestion(
    id: 'q-sacred-8',
    topicId: 'sacred-hagia-sophia',
    categoryId: 'cat-sacred',
    prompt: 'Which architectural element allowed Hagia Sophia’s circular dome to rest on a square bay?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.hard,
    options: [
      'Spherical pendentives',
      'Timber hammerbeams',
      'Corbeled basalt lintels',
      'Iron tie-chains only',
    ],
    correctOptionIndex: 0,
    explanation:
        'Pendentives—curved triangular masonry sails—smoothly transfer a circular dome base onto four corner piers.',
    historicalContext:
        'Designed by mathematicians Anthemius of Tralles and Isidore of Miletus in 532–537 CE.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-sacred-9',
    topicId: 'sacred-hagia-sophia',
    categoryId: 'cat-sacred',
    prompt: 'Hagia Sophia’s upper dome used lightweight porous Rhodian bricks and thick crushed-brick mortar.',
    difficulty: QuizDifficulty.hard,
    isTrue: true,
    explanation:
        'Lightweight bricks and elastic mortar joints reduced dead load and helped the dome flex during tremors.',
  ),
  const QuizQuestion(
    id: 'q-sacred-10',
    topicId: 'sacred-lalibela',
    categoryId: 'cat-sacred',
    prompt: 'How were the eleven medieval churches of Lalibela in Ethiopia constructed?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.easy,
    options: [
      'Hewn downward as monoliths out of living volcanic tuff bedrock',
      'Built from kiln-fired mudbricks floated down the Blue Nile',
      'Assembled from imported Aksumite granite columns',
      'Framed in juniper timber clad with copper plates',
    ],
    correctOptionIndex: 0,
    explanation:
        'Artisans excavated trenches around solid bedrock blocks and carved exterior facades and interior aisles from one stone.',
    historicalContext:
        'Bete Giyorgis sits sunk 12 meters below the plateau with its cruciform roof flush at ground level.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-sacred-11',
    topicId: 'sacred-lalibela',
    categoryId: 'cat-sacred',
    prompt: 'Lalibela’s stone churches imitate earlier Aksumite timber beam-ends carved directly into rock.',
    difficulty: QuizDifficulty.medium,
    isTrue: true,
    explanation:
        'Decorative stone projections ("monkey heads") echo traditional wood-and-stone Aksumite framing.',
  ),
  const QuizQuestion(
    id: 'q-sacred-12',
    topicId: 'sacred-borobudur',
    categoryId: 'cat-sacred',
    prompt: 'How many perforated bell-shaped stupas ring Borobudur’s circular summit terraces?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.hard,
    options: ['72', '12', '36', '108'],
    correctOptionIndex: 0,
    explanation:
        '72 lattice-carved stone stupas encircle the great central stupa across Borobudur’s three circular upper terraces.',
    historicalContext:
        'Borobudur’s lower gallery panels also preserve rare 9th-century depictions of Indonesian outrigger ships.',
  ),

  // --- cat-scripts (12 questions) ---
  const QuizQuestion(
    id: 'q-script-1',
    topicId: 'script-cuneiform',
    categoryId: 'cat-scripts',
    prompt: 'What tool produced the characteristic wedge-shaped strokes of Mesopotamian cuneiform?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.easy,
    options: [
      'A triangular-cut reed stylus pressed into damp clay',
      'An iron chisel hammered into basalt columns',
      'A split bamboo brush dipped in pine soot ink',
      'A bronze needle etched onto wax tablets',
    ],
    correctOptionIndex: 0,
    explanation:
        'Pressing an angled reed tip into soft river clay left crisp wedge marks that resisted smudging.',
    historicalContext:
        'Early cuneiform tablets tracked grain, sheep, and temple rations before encoding full poetry and law.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-script-2',
    topicId: 'script-cuneiform',
    categoryId: 'cat-scripts',
    prompt: 'Palace fires in ancient Mesopotamia often baked unfired clay tablets into permanent archives.',
    difficulty: QuizDifficulty.medium,
    isTrue: true,
    explanation:
        'Intense heat turned sun-dried clay tablets into durable ceramic fragments, preserving Ashurbanipal’s library.',
  ),
  const QuizQuestion(
    id: 'q-script-3',
    topicId: 'script-rosetta',
    categoryId: 'cat-scripts',
    prompt: 'Which three scripts appear on the Rosetta Stone (196 BCE)?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.easy,
    options: [
      'Hieroglyphs, Demotic, and Ancient Greek',
      'Cuneiform, Aramaic, and Latin',
      'Hieroglyphs, Phoenician, and Coptic',
      'Linear B, Demotic, and Sanskrit',
    ],
    correctOptionIndex: 0,
    explanation:
        'The Memphis priestly decree was carved in sacred Hieroglyphs, administrative Demotic, and Hellenistic Greek.',
    historicalContext:
        'Comparing oval royal cartouches across the three scripts enabled Champollion’s 1822 breakthrough.',
  ),
  const QuizQuestion(
    id: 'q-script-4',
    topicId: 'script-rosetta',
    categoryId: 'cat-scripts',
    prompt: 'Which feature inside Egyptian hieroglyphic inscriptions signaled royal names to decipherers?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'Oval cartouche rings',
      'Red cinnabar underlines',
      'Triangular lotus brackets',
      'Vertical double ladders',
    ],
    correctOptionIndex: 0,
    explanation:
        'Cartouches encircled royal names like Ptolemy and Cleopatra, letting scholars match phonetic signs.',
    historicalContext:
        'The Philae Obelisk provided a second key bilingual cartouche pair.',
  ),
  const QuizQuestion(
    id: 'q-script-5',
    topicId: 'script-phoenician',
    categoryId: 'cat-scripts',
    prompt: 'How many consonant letters formed the classical Phoenician alphabet (abjad)?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: ['22', '12', '48', '64'],
    correctOptionIndex: 0,
    explanation:
        'The compact 22-letter consonant alphabet made writing fast to learn for Mediterranean traders.',
    historicalContext:
        'Greek speakers later adapted unused Phoenician consonant letters to represent vowels.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-script-6',
    topicId: 'script-phoenician',
    categoryId: 'cat-scripts',
    prompt: 'The Greek word "biblion" (book) derives from the Phoenician port city of Byblos, famous for papyrus trade.',
    difficulty: QuizDifficulty.hard,
    isTrue: true,
    explanation:
        'Byblos served as a major Mediterranean entrepot shipping Egyptian papyrus rolls.',
  ),
  const QuizQuestion(
    id: 'q-script-7',
    topicId: 'script-dunhuang',
    categoryId: 'cat-scripts',
    prompt: 'Which 868 CE artifact from Dunhuang Cave 17 is the world’s earliest dated complete printed book?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'The woodblock-printed Diamond Sutra',
      'The Gutenberg 42-line Bible',
      'The Ashurbanipal Gilgamesh tablet',
      'The Baghdad Compendium on Algebra',
    ],
    correctOptionIndex: 0,
    explanation:
        'Carved by Wang Jie in 868 CE onto woodblocks and printed on seven joined paper sheets, it predates Gutenberg by centuries.',
    historicalContext:
        'Dry desert conditions inside Mogao Cave 17 preserved roughly 50,000 Silk Road manuscripts.',
  ),
  const QuizQuestion(
    id: 'q-script-8',
    topicId: 'script-maya',
    categoryId: 'cat-scripts',
    prompt: 'How do Classic Mayan glyph blocks encode spoken language?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.hard,
    options: [
      'By combining whole-word logograms with phonetic syllable signs',
      'Using strictly alphabetic 24-letter consonant rows',
      'Recording only astronomical numbers without spoken words',
      'Reading solely from bottom-right upward in spirals',
    ],
    correctOptionIndex: 0,
    explanation:
        'Mayan writing is logosyllabic, pairing root logograms with CV phonetic complements for flexible calligraphic spelling.',
    historicalContext:
        'Only four pre-Columbian Maya bark-paper codices survive today.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-script-9',
    topicId: 'script-maya',
    categoryId: 'cat-scripts',
    prompt: 'Maya mathematics used a shell-shaped glyph as a positional placeholder for zero.',
    difficulty: QuizDifficulty.easy,
    isTrue: true,
    explanation:
        'Maya base-20 Long Count dates and eclipse tables relied on an explicit shell symbol for zero.',
  ),
  const QuizQuestion(
    id: 'q-script-10',
    topicId: 'script-timbuktu',
    categoryId: 'cat-scripts',
    prompt: 'What does "Ajami" refer to in Timbuktu’s scholarly manuscript tradition?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.hard,
    options: [
      'Writing local African languages such as Songhai and Fulfulde in adapted Arabic script',
      'Gold-leaf binding stamps used only on astronomy charts',
      'Stone-carved camel mileage markers across the Sahara',
      'Salt-slab tax receipts issued at Taghaza mines',
    ],
    correctOptionIndex: 0,
    explanation:
        'West African scholars adapted Arabic letters with modified diacritics to record local languages in Ajami.',
    historicalContext:
        'Family libraries in Timbuktu preserved hundreds of thousands of texts on law, medicine, poetry, and astronomy.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-script-11',
    topicId: 'script-dunhuang',
    categoryId: 'cat-scripts',
    prompt: 'Dunhuang Cave 17 preserved manuscripts exclusively in Classical Chinese.',
    difficulty: QuizDifficulty.easy,
    isTrue: false,
    explanation:
        'Mogao Cave 17 held texts in Chinese, Tibetan, Sogdian, Sanskrit, Uighur, Khotanese, and even Hebrew.',
  ),
  const QuizQuestion(
    id: 'q-script-12',
    topicId: 'script-timbuktu',
    categoryId: 'cat-scripts',
    prompt: 'What three-ingredient traditional ink resisted fading in Timbuktu manuscripts?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'Soot, gum arabic, and plant tannins',
      'Crushed lapis, olive oil, and beeswax',
      'Cinnabar, egg yolk, and sea salt',
      'Indigo paste, chalk, and pine resin',
    ],
    correctOptionIndex: 0,
    explanation:
        'Carbon soot bound with gum arabic and acacia bark tannins stayed crisp across centuries of Sahel storage.',
    historicalContext:
        'Community networks safeguarded over 350,000 manuscripts during modern evacuations.',
  ),

  // --- cat-trade (12 questions) ---
  const QuizQuestion(
    id: 'q-trade-1',
    topicId: 'trade-silk-road',
    categoryId: 'cat-trade',
    prompt: 'Why were Silk Road caravanserais spaced roughly 30 to 40 kilometers apart?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.easy,
    options: [
      'It matched one day’s march for heavily laden camel caravans',
      'It matched the range of medieval optical smoke signals',
      'Imperial law forbade horses from crossing county lines faster',
      'It marked alternating Roman and Han tax milestones',
    ],
    correctOptionIndex: 0,
    explanation:
        'At ~4 km/h, a day’s caravan stage covered 30–40 km before needing secure water, stables, and shelter.',
    historicalContext:
        'Inns like Tash Rabat and Sultanhani offered initial free lodging to keep commerce flowing.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-trade-2',
    topicId: 'trade-silk-road',
    categoryId: 'cat-trade',
    prompt: 'Silk Road exchange carried cobalt pigments eastward to China while Chinese papermaking spread westward.',
    difficulty: QuizDifficulty.medium,
    isTrue: true,
    explanation:
        'Persian cobalt colored Tang and Ming wares, while papermaking transformed Samarkand and Baghdad.',
  ),
  const QuizQuestion(
    id: 'q-trade-3',
    topicId: 'trade-monsoon',
    categoryId: 'cat-trade',
    prompt: 'How did traditional Indian Ocean sewn-plank dhows join Malabar teak hull boards?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'Stitched together with coconut-coir rope cordage',
      'Bolted with forged cast-iron spikes',
      'Fused using heated pine-tar pitch alone',
      'Laced with copper wire from Oman',
    ],
    correctOptionIndex: 0,
    explanation:
        'Coconut-husk coir cordage resisted saltwater corrosion and allowed hulls to flex over coral reefs and surf.',
    historicalContext:
        'The 9th-century Belitung wreck confirmed Arab sewn-plank dhows sailed between Iraq, India, and Southeast Asia.',
  ),
  const QuizQuestion(
    id: 'q-trade-4',
    topicId: 'trade-monsoon',
    categoryId: 'cat-trade',
    prompt: 'What pocket instrument used a small wooden card and knotted cord to gauge star altitude at sea?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.hard,
    options: ['Kamal', 'Chronometer', 'Groma', 'Dioptra'],
    correctOptionIndex: 0,
    explanation:
        'Indian Ocean navigators held the kamal cord between their teeth to align Polaris with the horizon at target port latitudes.',
    historicalContext:
        'Navigator Ahmad ibn Majid documented monsoon winds and star-altitude tables in the 15th century.',
  ),
  const QuizQuestion(
    id: 'q-trade-5',
    topicId: 'trade-phoenician-sea',
    categoryId: 'cat-trade',
    prompt: 'From what marine source did Tyre extract its prized purple textile dye?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.easy,
    options: [
      'Murex sea snails',
      'Deep-sea red coral',
      'Cuttlefish ink sacs',
      'Crushed amethyst pebbles',
    ],
    correctOptionIndex: 0,
    explanation:
        'Phoenician workshops processed thousands of murex sea snails to produce lightfast Tyrian purple wool.',
    historicalContext:
        'Excavated shell middens near Sidon reveal large-scale coastal dye production.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-trade-6',
    topicId: 'trade-phoenician-sea',
    categoryId: 'cat-trade',
    prompt: 'Tapered pointed bases on Phoenician amphorae made jars easier to wedge tightly inside ship holds.',
    difficulty: QuizDifficulty.medium,
    isTrue: true,
    explanation:
        'Pointed toes let crews nestle amphora layers stably against sand or dunnage on rolling decks.',
  ),
  const QuizQuestion(
    id: 'q-trade-7',
    topicId: 'trade-trans-sahara',
    categoryId: 'cat-trade',
    prompt: 'Which two staples anchored the classic trans-Saharan caravan trade between North and West Africa?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.easy,
    options: [
      'Saharan rock salt and West African gold',
      'Baltic amber and Siberian sable furs',
      'Andean silver and Baltic salted herring',
      'Ceylon cinnamon and Tuscan marble',
    ],
    correctOptionIndex: 0,
    explanation:
        'Salt mined at Taghaza moved south to trade for alluvial gold from Bambuk and Bure, alongside scholars and books.',
    historicalContext:
        'Gateways like Sijilmasa, Timbuktu, Gao, and Djenné prospered along caravan terminals.',
  ),
  const QuizQuestion(
    id: 'q-trade-8',
    topicId: 'trade-trans-sahara',
    categoryId: 'cat-trade',
    prompt: 'What were cast brass Akan weights calibrated to measure in West African markets?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.hard,
    options: [
      'Fine gold dust matched to regional mithqal standards',
      'Bulk rock-salt slab thickness',
      'Water rations in desert oases',
      'Carat weight of Saharan quartz beads',
    ],
    correctOptionIndex: 0,
    explanation:
        'Geometric and figurative brass weights standardized gold dust exchanges with North African dinar measures.',
    historicalContext:
        'Many Akan weights doubled as miniature visual proverbs.',
  ),
  const QuizQuestion(
    id: 'q-trade-9',
    topicId: 'trade-hanseatic',
    categoryId: 'cat-trade',
    prompt: 'Which shipbuilding upgrade gave 13th-century Hanseatic cargo cogs far stronger helm control?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'A central sternpost rudder',
      'Bronze underwater hydrofoils',
      'Dual side-paddle wheels',
      'Magnetic iron keels',
    ],
    correctOptionIndex: 0,
    explanation:
        'Replacing side steering oars with a central pintle-and-gudgeon sternpost rudder let deep, tall cogs steer reliably.',
    historicalContext:
        'The 1380 Bremen Cog illustrates clinker oak strakes built for bulk Baltic trade.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-trade-10',
    topicId: 'trade-hanseatic',
    categoryId: 'cat-trade',
    prompt: 'Bryggen’s historic wooden wharf quarter in Bergen operated as a Hanseatic League Kontor enclave.',
    difficulty: QuizDifficulty.medium,
    isTrue: true,
    explanation:
        'Kontor compounds in Bergen, London, Bruges, and Novgorod governed League trade and harbor courts.',
  ),
  const QuizQuestion(
    id: 'q-trade-11',
    topicId: 'trade-polynesian',
    categoryId: 'cat-trade',
    prompt: 'What did Marshallese "rebbelib" stick charts map across Pacific atolls?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.hard,
    options: [
      'Ocean swell refraction and wave interference around islands',
      'Annual whale migration depths near coral trenches',
      'Volcanic ash drift patterns between high peaks',
      'Freshwater river deltas inside continental bays',
    ],
    correctOptionIndex: 0,
    explanation:
        'Curved coconut-frond ribs showed how ocean swells bend and intersect around cowrie-shell islands.',
    historicalContext:
        'Wayfinders memorized swell signatures before voyaging without carrying charts aboard.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-trade-12',
    topicId: 'trade-polynesian',
    categoryId: 'cat-trade',
    prompt: 'Polynesian wayfinders could use dawn-and-dusk flight paths of land-nesting terns to locate unseen atolls.',
    difficulty: QuizDifficulty.easy,
    isTrue: true,
    explanation:
        'White terns and noddies fly out to fish at sunrise and return straight home to island nests at dusk.',
  ),
];
