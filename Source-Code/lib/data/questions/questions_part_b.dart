import '../../models/quiz_models.dart';

/// Offline heritage quiz questions for Arts, Science, and Traditions (36 questions).
final List<QuizQuestion> quizQuestionsPartB = <QuizQuestion>[
  // --- cat-arts (12 questions) ---
  const QuizQuestion(
    id: 'q-arts-1',
    topicId: 'arts-tang-sancai',
    categoryId: 'cat-arts',
    prompt: 'In Tang Sancai earthenware, which mineral oxide produced emerald-green glaze streaks?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: ['Copper oxide', 'Cobalt oxide', 'Tin ash', 'Manganese'],
    correctOptionIndex: 0,
    explanation:
        'Copper oxide fired green in Tang lead-fluxed glazes, while iron yielded amber and imported cobalt produced deep blue.',
    historicalContext:
        'Sancai ("three-color") camels and horses vividly captured Tang Silk Road life.',
  ),
  const QuizQuestion(
    id: 'q-arts-2',
    topicId: 'arts-fresco',
    categoryId: 'cat-arts',
    prompt: 'Why is Renaissance buon fresco so durable once dry?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'Wet lime plaster absorbs CO2 and locks pigments inside calcium carbonate',
      'Beeswax varnish melts over dry plaster under torches',
      'Linseed oil polymerizes into a thick waterproof film',
      'Egg yolk glazes fuse pigments into quartz sand',
    ],
    correctOptionIndex: 0,
    explanation:
        'Carbonation turns slaked lime back into limestone crystal around mineral earth pigments.',
    historicalContext:
        'Artists planned each day’s fresh plaster patch as a "giornata."',
  ),
  QuizQuestion.trueFalse(
    id: 'q-arts-3',
    topicId: 'arts-fresco',
    categoryId: 'cat-arts',
    prompt: 'Spolvero transfer used charcoal dust pounced through pin-pricked paper cartoons onto damp plaster.',
    difficulty: QuizDifficulty.hard,
    isTrue: true,
    explanation:
        'Full-scale cartoons let workshops transfer accurate outlines quickly before fresh lime plaster dried.',
  ),
  const QuizQuestion(
    id: 'q-arts-4',
    topicId: 'arts-kente',
    categoryId: 'cat-arts',
    prompt: 'How are traditional West African Kente cloths constructed on double-heddle looms?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.easy,
    options: [
      'By weaving narrow strips and stitching them edge-to-edge',
      'By felting raw sheep fleece in wooden presses',
      'By knitting continuous circular wool tubes',
      'By printing block patterns onto barkcloth only',
    ],
    correctOptionIndex: 0,
    explanation:
        'Asante and Ewe master weavers loom 10-centimeter strips whose checkerboard blocks align when sewn together.',
    historicalContext:
        'Every warp and weft pattern carries a specific proverb or historical reference.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-arts-5',
    topicId: 'arts-kente',
    categoryId: 'cat-arts',
    prompt: 'The Adinkra symbol Sankofa depicts a bird looking backward to signify learning from the past.',
    difficulty: QuizDifficulty.easy,
    isTrue: true,
    explanation:
        'Carved calabash stamps print Sankofa and other philosophical Adinkra symbols onto hand-ruled cloth.',
  ),
  const QuizQuestion(
    id: 'q-arts-6',
    topicId: 'arts-kintsugi',
    categoryId: 'cat-arts',
    prompt: 'What natural resin cures inside a humid cabinet to bond ceramics in Japanese kintsugi?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'Urushi tree sap lacquer',
      'Pine rosin melted with sulfur',
      'Shellac dissolved in vinegar',
      'Soybean oil baked in kilns',
    ],
    correctOptionIndex: 0,
    explanation:
        'Urushi sap polymerizes via moisture-driven enzymatic curing to form food-safe, waterproof golden seams.',
    historicalContext:
        'Kintsugi celebrates a vessel’s history of breakage and care rather than disguising repairs.',
  ),
  const QuizQuestion(
    id: 'q-arts-7',
    topicId: 'arts-kintsugi',
    categoryId: 'cat-arts',
    prompt: 'What does "yobitsugi" refer to within traditional kintsugi restoration?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.hard,
    options: [
      'Replacing a missing shard with a contrasting piece from another ceramic vessel',
      'Polishing gold seams with river agate pebbles',
      'Firing broken porcelain a second time at 1,300°C',
      'Wrapping chipped tea bowls in braided silk cords',
    ],
    correctOptionIndex: 0,
    explanation:
        'Yobitsugi joins harmonious fragments from another glaze tradition when an original piece is lost.',
    historicalContext:
        'Museum tea bowls sometimes pair celadon patches with stoneware bodies.',
  ),
  const QuizQuestion(
    id: 'q-arts-8',
    topicId: 'arts-carpets',
    categoryId: 'cat-arts',
    prompt: 'In hand-knotted carpets, what does "abrash" describe?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.hard,
    options: [
      'Subtle horizontal color variations across hand-dyed wool batches',
      'A double-interlocking silk fringe finish',
      'An inverted corner border guard motif',
      'A cedar loom tensioning wedge',
    ],
    correctOptionIndex: 0,
    explanation:
        'Small-batch botanical dyeing naturally creates gentle tonal bands prized as a hallmark of artisan wool.',
    historicalContext:
        'Madder root, weld, and fermented indigo gave carpets mellow, lasting hues.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-arts-9',
    topicId: 'arts-carpets',
    categoryId: 'cat-arts',
    prompt: 'The 2,500-year-old Pazyryk carpet survived frozen in an Altai burial mound with symmetrical knots.',
    difficulty: QuizDifficulty.medium,
    isTrue: true,
    explanation:
        'Frozen permafrost preserved over 360,000 symmetrical knots per square meter on the ancient Pazyryk rug.',
  ),
  const QuizQuestion(
    id: 'q-arts-10',
    topicId: 'arts-music',
    categoryId: 'cat-arts',
    prompt: 'How many parent scales are organized in South Indian Carnatic music’s Melakarta system?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: ['72', '12', '24', '108'],
    correctOptionIndex: 0,
    explanation:
        'Venkatamakhin systematized 72 Melakarta parent scales by combining upper and lower tetrachords.',
    historicalContext:
        'This mathematical grid supports hundreds of derived janya ragas.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-arts-11',
    topicId: 'arts-music',
    categoryId: 'cat-arts',
    prompt: 'In a Baroque fugue, "stretto" overlaps a new entry of the subject before the previous voice finishes it.',
    difficulty: QuizDifficulty.hard,
    isTrue: true,
    explanation:
        'Stretto compresses imitative entries near the climax of a fugue to heighten contrapuntal tension.',
  ),
  const QuizQuestion(
    id: 'q-arts-12',
    topicId: 'arts-tang-sancai',
    categoryId: 'cat-arts',
    prompt: 'What does the Chinese pottery term "Sancai" literally mean?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.easy,
    options: ['Three colors', 'Dragon kiln', 'White porcelain', 'Painted scroll'],
    correctOptionIndex: 0,
    explanation:
        'Sancai translates to "three colors," referring to its signature flowing amber, green, and cream lead glazes.',
    historicalContext:
        'Tang kilns also incorporated imported cobalt blue into select export wares.',
  ),

  // --- cat-science (12 questions) ---
  const QuizQuestion(
    id: 'q-sci-1',
    topicId: 'sci-antikythera',
    categoryId: 'cat-science',
    prompt: 'What did the Antikythera Mechanism’s pin-and-slot epicyclic gear train model?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.hard,
    options: [
      'The Moon’s varying orbital speed around Earth',
      'Atlantic ocean tide heights at Gibraltar',
      'Solar sunspot magnetic polarity cycles',
      'Wind direction shifts across the Aegean',
    ],
    correctOptionIndex: 0,
    explanation:
        'An off-axis pin sliding in a slotted gear replicated Hipparchus’s model of faster lunar motion at perigee.',
    historicalContext:
        'At least 30 bronze gears tracked eclipses, Olympic cycles, and calendar months.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-sci-2',
    topicId: 'sci-antikythera',
    categoryId: 'cat-science',
    prompt: 'The Antikythera Mechanism included a 223-month Saros spiral dial for forecasting eclipses.',
    difficulty: QuizDifficulty.medium,
    isTrue: true,
    explanation:
        'Inscriptions and back-plate spiral dials encoded the 223-synodic-month Saros eclipse cycle.',
  ),
  const QuizQuestion(
    id: 'q-sci-3',
    topicId: 'sci-house-of-wisdom',
    categoryId: 'cat-science',
    prompt: 'Which scholar’s treatise in Baghdad gave mathematics the term "algebra" (al-jabr)?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.easy,
    options: [
      'Muhammad ibn Musa al-Khwarizmi',
      'Eratosthenes of Cyrene',
      'Ulugh Beg of Samarkand',
      'Zhang Heng of Luoyang',
    ],
    correctOptionIndex: 0,
    explanation:
        'Al-Khwarizmi’s 9th-century treatise systematicized balancing equations; his Latinized name also inspired "algorithm."',
    historicalContext:
        'Baghdad’s House of Wisdom translated and advanced Greek, Sanskrit, and Persian treatises.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-sci-4',
    topicId: 'sci-house-of-wisdom',
    categoryId: 'cat-science',
    prompt: 'The Banu Musa brothers documented float-valve self-regulating lamps in 9th-century Baghdad.',
    difficulty: QuizDifficulty.hard,
    isTrue: true,
    explanation:
        'Their Book of Ingenious Devices described mechanical feedback mechanisms and balanced float valves.',
  ),
  const QuizQuestion(
    id: 'q-sci-5',
    topicId: 'sci-samarkand',
    categoryId: 'cat-science',
    prompt: 'Why was Ulugh Beg’s 40-meter Samarkand sextant built inside a deep subterranean stone trench?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'To keep the giant marble arc rigid and thermally stable',
      'To hide brass mirrors from desert sandstorms',
      'To float the instrument on mercury pools',
      'To align with underground magnetic ley lines',
    ],
    correctOptionIndex: 0,
    explanation:
        'Subterranean bedrock prevented structural sagging or thermal warping along the 70-cm-per-degree arc.',
    historicalContext:
        'Its Zij-i Sultani star catalog achieved arc-minute precision prior to telescopes.',
  ),
  const QuizQuestion(
    id: 'q-sci-6',
    topicId: 'sci-compass',
    categoryId: 'cat-science',
    prompt: 'What physical phenomenon did Song polymath Shen Kuo document around 1088 CE?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'Magnetic declination between magnetic and true north',
      'Refraction of white sunlight through quartz prisms',
      'Barometric air pressure drops before typhoons',
      'Orbital ellipses of Jupiter’s four largest moons',
    ],
    correctOptionIndex: 0,
    explanation:
        'Shen Kuo noted magnetized needles point slightly off true astronomical north—magnetic declination.',
    historicalContext:
        'Floating steel compass needles soon transformed overcast deep-sea navigation.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-sci-7',
    topicId: 'sci-compass',
    categoryId: 'cat-science',
    prompt: 'Han inventor Zhang Heng built a bronze seismoscope in 132 CE to indicate distant earthquake directions.',
    difficulty: QuizDifficulty.easy,
    isTrue: true,
    explanation:
        'An internal pendulum triggered a lever dropping a ball from one of eight perimeter dragons.',
  ),
  const QuizQuestion(
    id: 'q-sci-8',
    topicId: 'sci-jantar-mantar',
    categoryId: 'cat-science',
    prompt: 'To what precision can Jaipur’s Vrihat Samrat Yantra masonry sundial read local solar time?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.hard,
    options: ['Around 2 seconds', 'Around 15 minutes', 'Around 1 hour', 'Around 30 seconds'],
    correctOptionIndex: 0,
    explanation:
        'Its 27-meter pole-aligned gnomon sweeps a crisp shadow across inlaid marble arcs graduated down to 2 seconds.',
    historicalContext:
        'Maharaja Jai Singh II built five monumental masonry observatories in the 1720s–1730s.',
  ),
  const QuizQuestion(
    id: 'q-sci-9',
    topicId: 'sci-jantar-mantar',
    categoryId: 'cat-science',
    prompt: 'What do the sunken marble bowls of Jaipur’s Jai Prakash Yantra represent?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'An inverted reflection of the celestial hemisphere',
      'Acoustic amphitheaters for astronomical lectures',
      'Evaporation pans for monsoon rainfall records',
      'Subterranean lunar eclipse mirror basins',
    ],
    correctOptionIndex: 0,
    explanation:
        'Crossed wires cast a tiny shadow ring onto carved sky coordinates inside concave marble hemispheres.',
    historicalContext:
        'Cutout stairways allow astronomers to walk directly inside the coordinate bowl.',
  ),
  const QuizQuestion(
    id: 'q-sci-10',
    topicId: 'sci-calendars',
    categoryId: 'cat-science',
    prompt: 'How many years long is the Mesoamerican Calendar Round formed by syncing 260-day and 365-day counts?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.easy,
    options: ['52 years', '12 years', '100 years', '19 years'],
    correctOptionIndex: 0,
    explanation:
        'Because LCM(260, 365) equals 18,980 days, any combined ritual-solar date repeats every 52 solar years.',
    historicalContext:
        'Completion of each 52-year cycle was celebrated with the New Fire ceremony.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-sci-11',
    topicId: 'sci-calendars',
    categoryId: 'cat-science',
    prompt: 'Zenith observatory chimneys such as Xochicalco’s cave let vertical sunlight hit the floor only on zenith days.',
    difficulty: QuizDifficulty.medium,
    isTrue: true,
    explanation:
        'Tropical zenith passages occur twice yearly when the Sun stands directly at 90 degrees overhead.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-sci-12',
    topicId: 'sci-samarkand',
    categoryId: 'cat-science',
    prompt: 'Jamshid al-Kashi computed sin(1°) in Samarkand using an iterative cubic equation.',
    difficulty: QuizDifficulty.hard,
    isTrue: true,
    explanation:
        'Al-Kashi achieved ten-place sexagesimal accuracy for trigonometric tables supporting the Zij-i Sultani.',
  ),

  // --- cat-traditions (12 questions) ---
  const QuizQuestion(
    id: 'q-trad-1',
    topicId: 'trad-terraces',
    categoryId: 'cat-traditions',
    prompt: 'What agricultural benefit do Moray’s concentric circular Inca stone terraces create?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'Distinct frost-buffering temperature microclimates across tiers',
      'Tidal saltwater irrigation for coastal seaweed',
      'Geothermal steam vents for tropical orchards',
      'Subterranean fish ponds beneath basalt domes',
    ],
    correctOptionIndex: 0,
    explanation:
        'Sun-warmed stone walls and elevation differences produce up to a 15°C thermal gradient from top to bottom rings.',
    historicalContext:
        'Andean farmers bred and adapted thousands of potato, maize, and quinoa varieties.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-trad-2',
    topicId: 'trad-terraces',
    categoryId: 'cat-traditions',
    prompt: 'Dry-stone Mediterranean terrace walls outperform sealed concrete in heavy rain because gaps drain water.',
    difficulty: QuizDifficulty.easy,
    isTrue: true,
    explanation:
        'Permeable stone joints relieve hydrostatic soil pressure instead of cracking or bulging.',
  ),
  const QuizQuestion(
    id: 'q-trad-3',
    topicId: 'trad-quipu',
    categoryId: 'cat-traditions',
    prompt: 'How were numerical quantities recorded along Andean quipu pendant cords?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.easy,
    options: [
      'Base-10 positional knots tied in tiers from bottom to top',
      'Stamped copper rings threaded onto leather thongs',
      'Notched bamboo tally sticks bound in wax',
      'Dyed clay beads baked in alternating lengths',
    ],
    correctOptionIndex: 0,
    explanation:
        'Units sat nearest the cord tip while tens, hundreds, and thousands climbed in positional tiers toward the main cord.',
    historicalContext:
        'Cord colors and ply twist directions also encoded categories and provenance.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-trad-4',
    topicId: 'trad-quipu',
    categoryId: 'cat-traditions',
    prompt: 'On a decimal Andean quipu, an untied blank space along a pendant cord represented zero.',
    difficulty: QuizDifficulty.medium,
    isTrue: true,
    explanation:
        'Omitting a knot at a given power-of-ten tier cleanly functioned as a positional zero.',
  ),
  const QuizQuestion(
    id: 'q-trad-5',
    topicId: 'trad-chado',
    categoryId: 'cat-traditions',
    prompt: 'What are the four foundational principles Sen no Rikyu articulated for Japanese chado (tea ceremony)?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'Harmony, respect, purity, and tranquility (wa, kei, sei, jaku)',
      'Speed, symmetry, gold leaf, and silence',
      'Wealth, lineage, armor, and poetry',
      'Geometry, optics, stone, and mortar',
    ],
    correctOptionIndex: 0,
    explanation:
        'Wa, kei, sei, jaku guide every gesture from walking the dewy roji garden to whisking matcha.',
    historicalContext:
        'The low nijiriguchi doorway reminds all guests to enter as equals.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-trad-6',
    topicId: 'trad-chado',
    categoryId: 'cat-traditions',
    prompt: 'The tea philosophy "ichigo ichie" teaches that every gathering happens once and deserves full presence.',
    difficulty: QuizDifficulty.easy,
    isTrue: true,
    explanation:
        '"One time, one meeting" reminds host and guests to honor the unrepeatable moment.',
  ),
  const QuizQuestion(
    id: 'q-trad-7',
    topicId: 'trad-griot',
    categoryId: 'cat-traditions',
    prompt: 'Which 21-string calabash harp-lute accompanies West African griot (jeli) oral historians?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.easy,
    options: ['Kora', 'Oud', 'Sitar', 'Nyckelharpa'],
    correctOptionIndex: 0,
    explanation:
        'Crafted from a large calabash gourd, cowhide soundboard, and rosewood neck, the kora underpins epic recitations.',
    historicalContext:
        'Griots preserve genealogies, mediation proverbs, and the Epic of Sundiata.',
  ),
  const QuizQuestion(
    id: 'q-trad-8',
    topicId: 'trad-griot',
    categoryId: 'cat-traditions',
    prompt: 'What role does "sanankuya" (joking kinship) play in griot-mediated West African traditions?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.hard,
    options: [
      'Defusing interpersonal or clan disputes through structured humor and mutual obligation',
      'Enforcing silent penance after harvest festivals',
      'Auctioning brass weights at caravan markets',
      'Testing apprentice woodcarvers on temple doors',
    ],
    correctOptionIndex: 0,
    explanation:
        'Sanankuya paired families across lineages with playful teasing duties that forbade violent escalation.',
    historicalContext:
        'Preserved alongside the Kouroukan Fouga oral charter.',
  ),
  const QuizQuestion(
    id: 'q-trad-9',
    topicId: 'trad-stave',
    categoryId: 'cat-traditions',
    prompt: 'How did Nordic medieval stave-church builders protect vertical pine columns from ground rot?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'Resting staves on raised sill beams over stone footings and coating with pine tar',
      'Wrapping bases in lead sheets soldered underwater',
      'Soaking timber trunks in salt brine for ten years',
      'Burying charred oak stakes inside lime mortar',
    ],
    correctOptionIndex: 0,
    explanation:
        'Elevating heartwood pine staves onto stone-supported sills and brushing kiln pine tar kept moisture out for centuries.',
    historicalContext:
        'Borgund Stave Church (c. 1180) still stands without structural iron nails.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-trad-10',
    topicId: 'trad-stave',
    categoryId: 'cat-traditions',
    prompt: 'Naturally curved pine root-knee joints follow continuous wood grain, making stave braces stronger than straight-sawn corners.',
    difficulty: QuizDifficulty.hard,
    isTrue: true,
    explanation:
        'Continuous grain fibers carry bending wind loads without splitting across short grain.',
  ),
  const QuizQuestion(
    id: 'q-trad-11',
    topicId: 'trad-paper',
    categoryId: 'cat-traditions',
    prompt: 'Why do traditional Japanese washi and Korean hanji sheets outlast modern wood-pulp paper?',
    type: QuizQuestionType.multipleChoice,
    difficulty: QuizDifficulty.medium,
    options: [
      'Long intertwined bast fibers are acid-free without harsh lignin',
      'Sheets are glazed with molten glass dust after drying',
      'Cotton threads are sewn along every page margin',
      'Paper vats are boiled in copper sulfate preservatives',
    ],
    correctOptionIndex: 0,
    explanation:
        'Mulberry (kozo) bast fibers weave supple, alkaline-stable sheets that stay flexible for over a millennium.',
    historicalContext:
        'Museum conservators rely on kozo washi to repair priceless manuscripts.',
  ),
  QuizQuestion.trueFalse(
    id: 'q-trad-12',
    topicId: 'trad-paper',
    categoryId: 'cat-traditions',
    prompt: 'Polishing cotton-rag paper with ahar starch-and-egg-white sizing allowed Islamic calligraphers to lift ink errors cleanly.',
    difficulty: QuizDifficulty.hard,
    isTrue: true,
    explanation:
        'Burnished ahar sizing kept carbon ink crisp on the surface without feathering into fibers.',
  ),
];
