import '../../models/heritage_models.dart';

/// Architecture & Sacred Monuments categories (12 topics, 24 facts).
const HeritageCategory architectureCategory = HeritageCategory(
  id: 'cat-architecture',
  title: 'Ancient Architecture & Engineering',
  region: 'Global Antiquity',
  era: '3000 BCE – 1500 CE',
  summary:
      'Structural innovations in stone, water engineering, and climate-responsive building.',
  tags: ['engineering', 'stonework', 'hydraulics'],
  factText:
      'Pre-industrial builders solved gravity, seismic stress, and desert cooling using geometry and local materials.',
  example: 'Roman arches, Indian stepwells, and Incan interlocking ashlar walls.',
  historicalContext:
      'Monumental engineering anchored cities, agriculture, and civic resilience across continents.',
  iconName: 'account_balance',
  topics: [
    HeritageTopic(
      id: 'arch-aqueducts',
      categoryId: 'cat-architecture',
      title: 'Roman Aqueducts & Arcades',
      region: 'Mediterranean',
      era: '312 BCE – 300 CE',
      summary: 'Gravity-fed water channels carried across valleys on multi-tiered stone arches.',
      tags: ['rome', 'hydraulics', 'arches'],
      factText:
          'Roman aqueducts relied on gentle continuous gradients—often just 15 to 30 centimeters per kilometer—to move mountain spring water into cities.',
      example:
          'The Pont du Gard in southern France spans the Gardon River in three stacked limestone tiers.',
      historicalContext:
          'Reliable urban water enabled public baths, fountains, mills, and dense imperial cities.',
      facts: [
        LearningFact(
          id: 'fact-arch-aqueducts-1',
          topicId: 'arch-aqueducts',
          title: 'Precision Gravity Gradients',
          region: 'Mediterranean',
          era: '1st Century BCE – 2nd Century CE',
          summary: 'Surveyors used the chorobates water level to keep slopes steady over tens of kilometers.',
          tags: ['surveying', 'hydraulics'],
          factText:
              'Aqueduct channels stayed mostly underground in stone conduits and rose onto arcades only when crossing low valleys.',
          example:
              'Aqua Claudia carried water nearly 69 kilometers into Rome using both subterranean tunnels and elevated arches.',
          historicalContext:
              'Vitruvius documented leveling instruments and lime-mortar waterproofing for civic waterworks.',
        ),
        LearningFact(
          id: 'fact-arch-aqueducts-2',
          topicId: 'arch-aqueducts',
          title: 'Pozzolana Hydraulic Mortar',
          region: 'Italy & Gaul',
          era: '2nd Century BCE – 3rd Century CE',
          summary: 'Volcanic ash mortar set cleanly even in damp channels.',
          tags: ['materials', 'concrete'],
          factText:
              'Mixing volcanic pozzolana ash with lime produced opus signinum, a waterproof lining resistant to erosion.',
          example:
              'Crushed terracotta tiles added to mortar sealed cisterns and aqueduct specus channels across the empire.',
          historicalContext:
              'Advances in Roman concrete allowed wide-span vaults and durable harbor piers.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'arch-gothic',
      categoryId: 'cat-architecture',
      title: 'Gothic Flying Buttresses',
      region: 'Western Europe',
      era: '1140 – 1500 CE',
      summary: 'External stone ribs redirecting vault thrust so cathedral walls could open into stained glass.',
      tags: ['cathedral', 'stonework', 'light'],
      factText:
          'Pointed arches and flying buttresses channeled outward roof forces away from thin upper walls onto exterior piers.',
      example:
          'Chartres Cathedral pairs ribbed quadripartite vaults with towering exterior buttress flyers.',
      historicalContext:
          'Master masons transformed heavy Romanesque stone fortresses into luminous urban sanctuaries.',
      facts: [
        LearningFact(
          id: 'fact-arch-gothic-1',
          topicId: 'arch-gothic',
          title: 'Pointed Arch Load Path',
          region: 'France',
          era: '12th Century CE',
          summary: 'Pointed profiles reduce lateral thrust compared to semicircular arches.',
          tags: ['geometry', 'vaulting'],
          factText:
              'A pointed arch directs weight more vertically down into columns, letting builders span rectangular bays at uniform crown heights.',
          example:
              'The Abbey Church of Saint-Denis pioneered pointed ribbed vaulting in its 1144 ambulatory.',
          historicalContext:
              'Abbot Suger championed luminous architecture as a visual metaphor for divine order.',
        ),
        LearningFact(
          id: 'fact-arch-gothic-2',
          topicId: 'arch-gothic',
          title: 'Pinnacles as Stabilizing Ballast',
          region: 'Western Europe',
          era: '13th Century CE',
          summary: 'Carved stone pinnacles were structural weights, not pure ornament.',
          tags: ['masonry', 'statics'],
          factText:
              'Heavy stone pinnacles atop outer buttress piers add vertical load that keeps resultant forces safely inside the pier core.',
          example:
              'Reims Cathedral crowns each outer buttress pier with tall sculpted stone tabernacles.',
          historicalContext:
              'Medieval guild lodges passed down proportional geometry rules using compasses and straightedges.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'arch-stepwells',
      categoryId: 'cat-architecture',
      title: 'Stepwells of Western India',
      region: 'South Asia',
      era: '600 – 1600 CE',
      summary: 'Subterranean terraced stone wells offering monsoon water storage and shaded summer refuge.',
      tags: ['stepwell', 'india', 'water'],
      factText:
          'Vavs and baoris descend several stories below ground via rhythmic flights of stone steps to reach shifting seasonal water tables.',
      example:
          'Rani ki Vav in Patan features seven levels of carved pavilions and mythological reliefs.',
      historicalContext:
          'Stepwells served travelers, caravans, and village communities in arid regions of Gujarat and Rajasthan.',
      facts: [
        LearningFact(
          id: 'fact-arch-stepwells-1',
          topicId: 'arch-stepwells',
          title: 'Evaporative Microclimate',
          region: 'Gujarat & Rajasthan',
          era: '11th Century CE',
          summary: 'Deep stone galleries stay significantly cooler than street level.',
          tags: ['microclimate', 'cooling'],
          factText:
              'Thick earth-backed retaining walls and open water at the bottom keep lower stepwell pavilions 5 to 8 degrees Celsius cooler than the surface.',
          example:
              'Chand Baori in Abhaneri arranges 3,500 narrow symmetrical steps down a 20-meter funnel.',
          historicalContext:
              'Civic patrons commissioned stepwells as acts of public welfare along trade roads.',
        ),
        LearningFact(
          id: 'fact-arch-stepwells-2',
          topicId: 'arch-stepwells',
          title: 'Earth-Retaining Brace Galleries',
          region: 'Western India',
          era: '10th – 15th Century CE',
          summary: 'Cross-corridors counteract soil pressure from surrounding monsoon aquifers.',
          tags: ['structure', 'sandstone'],
          factText:
              'Horizontal stone pavilion decks act as compression struts bracing opposite trench walls against saturated soil.',
          example:
              'Adalaj Stepwell near Ahmedabad links three entrance stairs into a single octagonal landing shaft.',
          historicalContext:
              'Carved columns blended Hindu, Jain, and Sultanate motifs across regional dynasties.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'arch-inca-masonry',
      categoryId: 'cat-architecture',
      title: 'Incan Ashlar Masonry',
      region: 'Andes, South America',
      era: '1400 – 1533 CE',
      summary: 'Mortarless polygonal stone walls engineered to absorb Andean earthquakes.',
      tags: ['inca', 'seismic', 'masonry'],
      factText:
          'Inca stonemasons shaped interlocking granite and andesite blocks so tightly that not even a thin blade fits between joints.',
      example:
          'The twelve-angled stone on Hatun Rumiyoc Street in Cusco locks cleanly with surrounding blocks.',
      historicalContext:
          'In a seismically active mountain range, dry-fitted polygonal joints outperformed rigid mortared walls.',
      facts: [
        LearningFact(
          id: 'fact-arch-inca-1',
          topicId: 'arch-inca-masonry',
          title: 'Seismic Energy Dissipation',
          region: 'Cusco & Sacred Valley',
          era: '15th Century CE',
          summary: 'Mortarless stones dance slightly during tremors and settle back into place.',
          tags: ['earthquakes', 'andes'],
          factText:
              'During earthquakes, dry-stacked Incan blocks shift fractionally along beveled faces and re-seat without catastrophic cracking.',
          example:
              'Coricancha’s curved Incan foundation in Cusco survived major earthquakes that toppled later colonial masonry.',
          historicalContext:
              'Stoneworkers shaped blocks with harder river cobble hammers and sand-water abrasion.',
        ),
        LearningFact(
          id: 'fact-arch-inca-2',
          topicId: 'arch-inca-masonry',
          title: 'Trapezoidal Doorways & Battered Walls',
          region: 'Machu Picchu & Ollantaytambo',
          era: '1450 – 1530 CE',
          summary: 'Inward-leaning walls and tapered openings boost lateral stability.',
          tags: ['geometry', 'cusco'],
          factText:
              'Inca buildings incline inward by 3 to 5 degrees and frame doors as trapezoids narrower at the lintel than the threshold.',
          example:
              'Machu Picchu’s Temple of the Three Windows preserves intact trapezoidal stone jambs.',
          historicalContext:
              'Uniform architectural grammar visually unified imperial centers across the Tawantinsuyu road network.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'arch-qanat',
      categoryId: 'cat-architecture',
      title: 'Persian Qanats & Badgirs',
      region: 'Iranian Plateau',
      era: '1000 BCE – Present',
      summary: 'Underground aquifer tunnels and passive windcatcher towers sustaining desert oasis cities.',
      tags: ['persia', 'passive-cooling', 'water'],
      factText:
          'Qanats tap hillside water tables through gently sloped subterranean tunnels that prevent evaporation under desert sun.',
      example:
          'Yazd pairs multi-directional badgir windcatchers with subterranean qanat water channels for natural cooling.',
      historicalContext:
          'Hydraulic and thermal vernacular engineering enabled thriving gardens and ice-houses in arid plateaus.',
      facts: [
        LearningFact(
          id: 'fact-arch-qanat-1',
          topicId: 'arch-qanat',
          title: 'Evaporation-Free Subterranean Channels',
          region: 'Persia',
          era: '1st Millennium BCE',
          summary: 'Vertical maintenance shafts dot desert plains above hidden water conduits.',
          tags: ['qanat', 'aquifer'],
          factText:
              'Because qanats run underground without mechanical pumps, water flows sustainably by gravity without depleting the aquifer faster than recharge.',
          example:
              'The Gonabad Qanat stretches over 33 kilometers and still supplies oasis agriculture.',
          historicalContext:
              'Qanat knowledge spread along trade networks to North Africa, Oman, and Spain.',
        ),
        LearningFact(
          id: 'fact-arch-qanat-2',
          topicId: 'arch-qanat',
          title: 'Windcatcher Downdraft Ventilation',
          region: 'Yazd & Kerman',
          era: 'Medieval – Early Modern',
          summary: 'Tall mud-brick towers funnel high breezes over indoor water basins.',
          tags: ['badgir', 'architecture'],
          factText:
              'Badgir shafts capture cooler upper-air breezes and draw them across shallow stone pools to cool reception rooms passively.',
          example:
              'Dowlat Abad Garden in Yazd features a 33-meter octagonal mud-brick windcatcher.',
          historicalContext:
              'Builders paired windcatchers with thick adobe thermal mass to buffer extreme day-night temperature swings.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'arch-zimbabwe',
      categoryId: 'cat-architecture',
      title: 'Great Zimbabwe Stone Enclosures',
      region: 'Southern Africa',
      era: '1100 – 1450 CE',
      summary: 'Monumental curved granite walls laid completely without mortar.',
      tags: ['zimbabwe', 'granite', 'dry-stone'],
      factText:
          'Masons split exfoliating granite slabs by heating rock with fire and cooling it rapidly to yield uniform dry-stone courses.',
      example:
          'The Great Enclosure features an 11-meter-high outer wall topped with chevron stone friezes and a conical tower.',
      historicalContext:
          'Great Zimbabwe anchored regional gold and ivory exchange linking the Zimbabwe plateau to Swahili coast ports.',
      facts: [
        LearningFact(
          id: 'fact-arch-zimbabwe-1',
          topicId: 'arch-zimbabwe',
          title: 'Battered Dry-Granite Courses',
          region: 'Masvingo Plateau',
          era: '13th – 15th Century CE',
          summary: 'Walls taper gradually upward for gravitational stability without lime mortar.',
          tags: ['granite', 'craft'],
          factText:
              'Over 900,000 dressed granite blocks form the Great Enclosure’s sweeping elliptical perimeter and narrow passageways.',
          example:
              'The Conical Tower rises 10 meters high in solid layered granite courses.',
          historicalContext:
              'Archaeological finds include soapstone bird carvings and traded Persian and Chinese ceramics.',
        ),
        LearningFact(
          id: 'fact-arch-zimbabwe-2',
          topicId: 'arch-zimbabwe',
          title: 'Hilltop & Valley Spatial Planning',
          region: 'Southern Africa',
          era: '12th – 15th Century CE',
          summary: 'Granite kopjes were integrated directly into royal enclosures.',
          tags: ['urbanism', 'stonework'],
          factText:
              'Builders wove dry-stone walls seamlessly between natural granite boulders on the Hill Complex to amplify acoustic projection and defense.',
          example:
              'The Western Enclosure wall crowns a sheer cliff overlooking the valley ruins.',
          historicalContext:
              'In Shona, "dzimba-dza-mabwe" translates to "houses of stone," giving modern Zimbabwe its name.',
        ),
      ],
    ),
  ],
);

const HeritageCategory sacredCategory = HeritageCategory(
  id: 'cat-sacred',
  title: 'Sacred Monuments & Temples',
  region: 'Global Heritage',
  era: '500 BCE – 1400 CE',
  summary:
      'Sanctuaries where geometry, acoustics, cosmology, and stone carving converge.',
  tags: ['monuments', 'temples', 'cosmology'],
  factText:
      'Sacred builders encoded astronomy, acoustic resonance, and water symbolism into enduring stone sanctuaries.',
  example: 'Parthenon optical curves, Angkor Wat moats, and Lalibela rock-hewn churches.',
  historicalContext:
      'Temples functioned as spiritual hubs, civic treasuries, and astronomical markers.',
  iconName: 'temple_hindu',
  topics: [
    HeritageTopic(
      id: 'sacred-parthenon',
      categoryId: 'cat-sacred',
      title: 'Parthenon Optical Refinements',
      region: 'Athens, Greece',
      era: '447 – 432 BCE',
      summary: 'Subtle intentional curves make Classical marble lines appear razor-straight to the human eye.',
      tags: ['greece', 'doric', 'optics'],
      factText:
          'Virtually no line on the Parthenon is truly straight; the stylobate floor curves gently upward toward the center and columns swell slightly via entasis.',
      example:
          'Corner Doric columns are slightly thicker and tilt inward toward the temple axis.',
      historicalContext:
          'Architects Iktinos and Kallikrates designed the temple for Periclean Athens using Pentelic marble.',
      facts: [
        LearningFact(
          id: 'fact-sacred-parthenon-1',
          topicId: 'sacred-parthenon',
          title: 'Entasis & Curved Stylobate',
          region: 'Attica, Greece',
          era: '5th Century BCE',
          summary: 'Counteracting optical sag through millimeter-accurate marble curvature.',
          tags: ['entasis', 'marble'],
          factText:
              'The Parthenon’s 69.5-meter base rises roughly 11 centimeters at the middle so long horizontal steps do not look bowed downward.',
          example:
              'Each column drum was ground individually so curves align smoothly from base to capital.',
          historicalContext:
              'Greek architectural treatises viewed visual harmony as applied mathematical proportion.',
        ),
        LearningFact(
          id: 'fact-sacred-parthenon-2',
          topicId: 'sacred-parthenon',
          title: 'Polychrome Sculpted Friezes',
          region: 'Athens',
          era: '438 BCE',
          summary: 'Classical Greek temples were originally painted in mineral pigments, not bare white.',
          tags: ['polychromy', 'sculpture'],
          factText:
              'Trace analysis reveals vivid Egyptian blue, cinnabar red, and gilded bronze once accented the Parthenon’s pediments and metopes.',
          example:
              'High-contrast red and blue backgrounds made narrative reliefs readable from ground level.',
          historicalContext:
              'The continuous Ionic frieze depicted the civic Panathenaic procession inside a Doric temple.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'sacred-angkor',
      categoryId: 'cat-sacred',
      title: 'Angkor Wat Hydraulic Temple',
      region: 'Cambodia',
      era: '1113 – 1150 CE',
      summary: 'A vast sandstone temple-mountain ringed by a stabilizing rectangular moat and baray reservoirs.',
      tags: ['khmer', 'hydraulics', 'sandstone'],
      factText:
          'Angkor Wat’s 190-meter-wide moat stabilizes the sandy subsoil groundwater table beneath the temple’s heavy sandstone towers.',
      example:
          'Five lotus-bud prang towers represent Mount Meru rising above cosmic oceans.',
      historicalContext:
          'Built under Suryavarman II, Angkor anchored a sprawling hydraulic metropolis supporting hundreds of thousands of residents.',
      facts: [
        LearningFact(
          id: 'fact-sacred-angkor-1',
          topicId: 'sacred-angkor',
          title: 'Hydrological Foundation Stability',
          region: 'Siem Reap',
          era: '12th Century CE',
          summary: 'The surrounding moat keeps foundation soils evenly saturated year-round.',
          tags: ['laterite', 'moat'],
          factText:
              'Without the water-filled moat maintaining constant soil pore pressure, monsoon wet-dry cycles would crack the stepped laterite foundations.',
          example:
              'Walkway causeways across the moat rest on packed laterite blocks beneath dressed sandstone.',
          historicalContext:
              'Khmer engineers linked temple moats to regional canals and giant baray reservoirs.',
        ),
        LearningFact(
          id: 'fact-sacred-angkor-2',
          topicId: 'sacred-angkor',
          title: 'Westward Orientation & Equinox Alignment',
          region: 'Cambodia',
          era: '12th Century CE',
          summary: 'Unlike most Khmer temples facing east, Angkor Wat opens toward the west.',
          tags: ['astronomy', 'equinox'],
          factText:
              'On the spring equinox, the rising sun aligns directly over Angkor Wat’s central sanctuary tower when viewed from the western causeway.',
          example:
              'Bas-relief galleries extend more than 800 meters around the outer perimeter.',
          historicalContext:
              'Originally dedicated to Vishnu, Angkor Wat later transitioned smoothly into a Theravada Buddhist monastery.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'sacred-petra',
      categoryId: 'cat-sacred',
      title: 'Petra Rock-Cut Facades',
      region: 'Jordan',
      era: '300 BCE – 106 CE',
      summary: 'Nabataean monuments carved top-down directly into rose-red sandstone cliffs.',
      tags: ['nabataean', 'rock-cut', 'desert'],
      factText:
          'Nabataean artisans carved monumental facades like Al-Khazneh from the upper pediment downward using footholds cut into the cliff.',
      example:
          'Terracotta water pipes recessed into Siq canyon walls channeled flash-flood rainwater into hidden cisterns.',
      historicalContext:
          'Petra thrived as a desert crossroads controlling frankincense, myrrh, and spice routes.',
      facts: [
        LearningFact(
          id: 'fact-sacred-petra-1',
          topicId: 'sacred-petra',
          title: 'Top-Down Cliff Carving',
          region: 'Ma’an, Jordan',
          era: '1st Century BCE – 1st Century CE',
          summary: 'Carvers shaped capitals before pillars so no heavy scaffolding was needed.',
          tags: ['sandstone', 'carving'],
          factText:
              'Horizontal chisel grooves and side-wall footholds still visible beside Petra’s facades reveal how sculptors descended tier by tier.',
          example:
              'Ad-Deir (The Monastery) spans nearly 47 meters wide carved from a single mountain face.',
          historicalContext:
              'Nabataean facades blended Hellenistic pediments with Mesopotamian crow-step merlons.',
        ),
        LearningFact(
          id: 'fact-sacred-petra-2',
          topicId: 'sacred-petra',
          title: 'Flash-Flood Dams & Terracotta Pipelines',
          region: 'Southern Levant',
          era: '1st Century CE',
          summary: 'Diversion tunnels protected the canyon entrance while harvesting desert rain.',
          tags: ['hydraulics', 'cisterns'],
          factText:
              'A masonry dam and diversion tunnel redirected sudden wadi floods away from the narrow Siq gorge while pressurized ceramic pipes fed city fountains.',
          example:
              'Interlocking bell-and-spigot clay pipes remain embedded along the canyon cliff.',
          historicalContext:
              'Desert water mastery sustained orchards, baths, and caravans in a hyper-arid valley.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'sacred-borobudur',
      categoryId: 'cat-sacred',
      title: 'Borobudur Mandala Terraces',
      region: 'Central Java, Indonesia',
      era: '780 – 850 CE',
      summary: 'World’s largest Buddhist monument built as an open-air three-dimensional volcanic stone mandala.',
      tags: ['java', 'andesite', 'stupa'],
      factText:
          'Over 2 million mortarless interlocking volcanic andesite blocks form nine stacked platforms leading from square earthly terraces to circular skyward stupas.',
      example:
          '72 perforated bell-shaped stupas encircle the summit terrace around the great central stupa.',
      historicalContext:
          'Constructed during the Sailendra dynasty, Borobudur turns a pilgrim’s upward circumambulation into a narrative journey.',
      facts: [
        LearningFact(
          id: 'fact-sacred-borobudur-1',
          topicId: 'sacred-borobudur',
          title: 'Mortise-and-Tenon Volcanic Stonework',
          region: 'Magelang, Java',
          era: '9th Century CE',
          summary: 'Interlocking joints resist tropical rain and volcanic tremors.',
          tags: ['andesite', 'drainage'],
          factText:
              'Carved gargoyle waterspouts (jaladwara) channel heavy monsoon downpours quickly off every terrace through internal stone drains.',
          example:
              'Each andesite block features dovetail notches that lock neighboring stones tightly.',
          historicalContext:
              'A UNESCO-backed restoration dismantled and re-laid terraces with improved drainage layers in the 1970s.',
        ),
        LearningFact(
          id: 'fact-sacred-borobudur-2',
          topicId: 'sacred-borobudur',
          title: 'Three Realms Narrative Reliefs',
          region: 'Indonesia',
          era: '9th Century CE',
          summary: '2,672 sculpted panels line 5 kilometers of ascending gallery corridors.',
          tags: ['reliefs', 'ships'],
          factText:
              'Gallery reliefs depict not only Buddhist teachings but also 9th-century outrigger sailing ships, music, and village crafts.',
          example:
              'The famous Borobudur Ship panel inspired a modern replica voyage across the Indian Ocean in 2003.',
          historicalContext:
              'Java stood at the heart of maritime Southeast Asian trade and scholarship.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'sacred-hagia-sophia',
      categoryId: 'cat-sacred',
      title: 'Hagia Sophia Pendentive Dome',
      region: 'Istanbul, Turkey',
      era: '532 – 537 CE',
      summary: 'Curved spherical triangles transfer a colossal circular dome onto a square stone bay.',
      tags: ['byzantine', 'dome', 'pendentives'],
      factText:
          'Pendentives—curved triangular masonry sails—enabled a 31-meter circular dome to rest cleanly on four massive piers.',
      example:
          'Forty arched clerestory windows ring the dome base, creating the illusion that the dome floats on light.',
      historicalContext:
          'Mathematicians Anthemius of Tralles and Isidore of Miletus completed the daring design in just five years.',
      facts: [
        LearningFact(
          id: 'fact-sacred-hagia-1',
          topicId: 'sacred-hagia-sophia',
          title: 'Lightweight Rhodian Brick Masonry',
          region: 'Constantinople',
          era: '6th Century CE',
          summary: 'Porous fired bricks and thick crushed-brick mortar lightened the upper dome.',
          tags: ['brick', 'engineering'],
          factText:
              'Builders alternated thin porous bricks with mortar joints nearly as thick as the bricks themselves to absorb seismic flexing.',
          example:
              'Ribbed curvature added after the 558 CE partial collapse raised the dome profile to reduce outward thrust.',
          historicalContext:
              'Its spatial drama influenced Byzantine churches and Ottoman imperial mosques for over a millennium.',
        ),
        LearningFact(
          id: 'fact-sacred-hagia-2',
          topicId: 'sacred-hagia-sophia',
          title: 'Luminous Gold Tesserae Acoustics',
          region: 'Anatolia',
          era: '6th – 10th Century CE',
          summary: 'Slightly tilted glass mosaic tiles scatter candle and window light across vaults.',
          tags: ['mosaics', 'acoustics'],
          factText:
              'Artisans angled gold-leaf glass tesserae at subtle variations so flickering light shimmers continuously from below.',
          example:
              'The monumental Deesis mosaic in the upper gallery showcases delicate Byzantine portraiture.',
          historicalContext:
              'Served successively as an Eastern Orthodox cathedral, Ottoman mosque, museum, and mosque.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'sacred-lalibela',
      categoryId: 'cat-sacred',
      title: 'Lalibela Monolithic Churches',
      region: 'Ethiopia',
      era: '1180 – 1220 CE',
      summary: 'Eleven medieval churches carved downward out of solid living volcanic tuff bedrock.',
      tags: ['ethiopia', 'monolithic', 'rock-hewn'],
      factText:
          'Instead of assembling blocks upward, masons excavated deep trenches around solid rock cubes and hollowed rooms, windows, and pillars inside.',
      example:
          'Bete Giyorgis (Church of Saint George) forms a crisp cruciform monolith sunk 12 meters below the plateau.',
      historicalContext:
          'Commissioned under King Gebre Mesqel Lalibela as a New Jerusalem in the Ethiopian highlands.',
      facts: [
        LearningFact(
          id: 'fact-sacred-lalibela-1',
          topicId: 'sacred-lalibela',
          title: 'Subtractive Bedrock Architecture',
          region: 'Amhara Highlands',
          era: '12th – 13th Century CE',
          summary: 'Roofs sit flush with the surrounding plateau while courtyards plunge below.',
          tags: ['volcanic-tuff', 'carving'],
          factText:
              'Carvers sculpted faux Aksumite timber beam-ends ("monkey heads") into solid stone walls to echo earlier wooden architecture.',
          example:
              'Drains cut directly into courtyard bedrock keep seasonal highland rains from pooling around church bases.',
          historicalContext:
              'Lalibela remains an active pilgrimage site connected by subterranean stone tunnels.',
        ),
        LearningFact(
          id: 'fact-sacred-lalibela-2',
          topicId: 'sacred-lalibela',
          title: 'Interconnected Ceremonial Trenches',
          region: 'Ethiopia',
          era: '13th Century CE',
          summary: 'Drainage conduits and rock passages link two clusters across a seasonal stream.',
          tags: ['pilgrimage', 'drainage'],
          factText:
              'A rock-cut channel named the River Jordan divides the northern and eastern church complexes into symbolic zones.',
          example:
              'Bete Medhane Alem ranks among the largest monolithic churches in the world with five interior aisles.',
          historicalContext:
              'Preserved centuries of Ge’ez liturgical manuscripts and processional metalwork.',
        ),
      ],
    ),
  ],
);
