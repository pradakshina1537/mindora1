import '../../models/heritage_models.dart';

/// Classical Arts, Astronomy/Science, and Living Traditions categories (18 topics, 36 facts).
const HeritageCategory artsCategory = HeritageCategory(
  id: 'cat-arts',
  title: 'Classical Arts, Music & Craft',
  region: 'Eurasia & Africa',
  era: '600 – 1800 CE',
  summary:
      'Material mastery in ceramics, textiles, frescoes, repair craft, and musical traditions.',
  tags: ['ceramics', 'textiles', 'craft'],
  factText:
      'Artisans encoded mathematics, philosophy, and regional identity into glazes, looms, lacquer, and counterpoint.',
  example: 'Kintsugi gold-lacquer repair, Kente strip weaving, and Renaissance buon fresco.',
  historicalContext:
      'Guild workshops and royal ateliers elevated everyday vessels and fabrics into heirloom art.',
  iconName: 'palette',
  topics: [
    HeritageTopic(
      id: 'arts-tang-sancai',
      categoryId: 'cat-arts',
      title: 'Tang Sancai Glazed Ceramics',
      region: 'China',
      era: '618 – 907 CE',
      summary: 'Vibrant lead-glazed earthenware blending amber, green, and cream mineral washes.',
      tags: ['tang', 'ceramics', 'kilns'],
      factText:
          'Sancai ("three-color") potters applied copper, iron, and cobalt oxides over white kaolin slip so glazes flowed naturally during firing.',
      example:
          'Sculpted Tang ceramic camels loaded with silk bales capture Silk Road cosmopolitan life.',
      historicalContext:
          'Kilns at Gongxian and Changsha produced both funerary figures and export wares.',
      facts: [
        LearningFact(
          id: 'fact-arts-tang-1',
          topicId: 'arts-tang-sancai',
          title: 'Oxide Glaze Chemistry',
          region: 'Henan & Shaanxi',
          era: '7th – 8th Century CE',
          summary: 'Copper turned emerald green, iron turned amber, and cobalt yielded vivid blue.',
          tags: ['glaze', 'chemistry'],
          factText:
              'Low-fire lead-fluxed glazes melted fluidly at around 800°C, creating mottled streaks unique to each kiln load.',
          example:
              'Cobalt-blue Sancai plates used Persian ore imported along Central Asian trade routes.',
          historicalContext:
              'Tang polychrome glazes inspired Liao dynasty ceramics and Nara-period Japanese wares.',
        ),
        LearningFact(
          id: 'fact-arts-tang-2',
          topicId: 'arts-tang-sancai',
          title: 'Modular Molded Figurines',
          region: 'Chang’an & Luoyang',
          era: '8th Century CE',
          summary: 'Piece-mold assembly let artisans sculpt dynamic rearing horses.',
          tags: ['sculpture', 'molds'],
          factText:
              'Workshops cast torsos, heads, and saddles in separate fired clay molds before luting joints with wet slip.',
          example:
              'Central Asian musicians riding a single Sancai camel illustrate musical exchange in Tang capitals.',
          historicalContext:
              'Funerary laws regulated figurine scale according to court rank.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'arts-fresco',
      categoryId: 'cat-arts',
      title: 'Renaissance Buon Fresco',
      region: 'Italy',
      era: '1300 – 1600 CE',
      summary: 'Earth pigments painted rapidly onto wet lime plaster so color bonds chemically into limestone.',
      tags: ['fresco', 'renaissance', 'plaster'],
      factText:
          'As wet slaked-lime plaster dries, it absorbs atmospheric carbon dioxide and crystallizes around mineral pigments as calcium carbonate.',
      example:
          'Giotto’s Scrovegni Chapel and Raphael’s School of Athens preserve luminous mineral colors centuries later.',
      historicalContext:
          'Painters divided walls into "giornate"—each day’s fresh plaster patch sized to finish before drying.',
      facts: [
        LearningFact(
          id: 'fact-arts-fresco-1',
          topicId: 'arts-fresco',
          title: 'Carbonation & Giornata Patches',
          region: 'Florence & Rome',
          era: '14th – 16th Century CE',
          summary: 'Careful plaster seams mark each single day of painting.',
          tags: ['giornata', 'lime'],
          factText:
              'Inspecting frescoes under raking side-light reveals subtle plaster joints around heads and hands painted in single sessions.',
          example:
              'Michelangelo completed detailed figures on the Sistine ceiling in one or two giornate each.',
          historicalContext:
              'Apprentices ground ochre, umber, and lapis lazuli while slaking lime putty for months.',
        ),
        LearningFact(
          id: 'fact-arts-fresco-2',
          topicId: 'arts-fresco',
          title: 'Spolvero Cartoon Transfer',
          region: 'Tuscany',
          era: '15th – 16th Century CE',
          summary: 'Charcoal dust pounced through pin-pricked full-scale drawings transferred proportions.',
          tags: ['spolvero', 'drawing'],
          factText:
              'Artists pricked outlines along full-scale paper cartoons and dusted charcoal powder onto damp plaster to guide rapid brushwork.',
          example:
              'Piero della Francesca’s frescoes in Arezzo preserve faint pounced guide dots along drapery folds.',
          historicalContext:
              'Full-scale cartoons were prized workshop blueprints reused across commissions.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'arts-kente',
      categoryId: 'cat-arts',
      title: 'Kente & Adinkra Weaving',
      region: 'Ghana & West Africa',
      era: '1600 CE – Present',
      summary: 'Hand-loomed narrow silk-and-cotton strips stitched into geometric proverb textiles.',
      tags: ['kente', 'adinkra', 'textiles'],
      factText:
          'Asante and Ewe weavers interlace narrow 10-centimeter strips on double-heddle looms, naming every warp pattern after historical proverbs.',
      example:
          'Stamped Adinkra symbols like Gye Nyame and Sankofa pair visual geometry with oral philosophy.',
      historicalContext:
          'Bonwire and Agotime weaving centers elevated pattern design into a recorded visual language.',
      facts: [
        LearningFact(
          id: 'fact-arts-kente-1',
          topicId: 'arts-kente',
          title: 'Double-Heddle Strip Construction',
          region: 'Ashanti & Volta',
          era: '17th Century – Present',
          summary: 'Alternating weft blocks create checkerboard rhythm across stitched panels.',
          tags: ['loom', 'geometry'],
          factText:
              'Master weavers use foot-treadle harnesses to switch smoothly between plain weave and complex supplementary floating-weft motifs.',
          example:
              'Gold threads symbolize serenity and spiritual vitality, while deep indigo conveys maturity and peace.',
          historicalContext:
              'Historically reserved for royal diplomacy and milestone ceremonies, Kente became an international emblem of heritage.',
        ),
        LearningFact(
          id: 'fact-arts-kente-2',
          topicId: 'arts-kente',
          title: 'Calabash-Stamped Adinkra Motifs',
          region: 'Ntonso, Ghana',
          era: '19th Century – Present',
          summary: 'Carved calabash stamps print dark badie tree-bark ink onto hand-ruled cloth grids.',
          tags: ['adinkra', 'proverbs'],
          factText:
              'Artisans boil Bridelia ferruginea bark with iron slag to create glossy black dye stamped with carved gourd motifs.',
          example:
              'Sankofa depicts a bird looking backward, teaching that wisdom comes from remembering the past.',
          historicalContext:
              'Adinkra visual vocabulary bridges cloth design, architecture, and contemporary graphic arts.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'arts-kintsugi',
      categoryId: 'cat-arts',
      title: 'Japanese Kintsugi Lacquer Craft',
      region: 'Japan',
      era: '15th Century CE – Present',
      summary: 'Mending fractured ceramics with urushi tree sap lacquer dusted in pure gold powder.',
      tags: ['kintsugi', 'urushi', 'wabi-sabi'],
      factText:
          'Instead of hiding breakage, kintsugi ("golden joinery") treats fracture lines as an honored chapter of a vessel’s life.',
      example:
          'Tea masters prized kintsugi-repaired chawan bowls even more deeply after centuries of care.',
      historicalContext:
          'Closely linked to Muromachi-period chanoyu tea aesthetics and wabi-sabi philosophy.',
      facts: [
        LearningFact(
          id: 'fact-arts-kintsugi-1',
          topicId: 'arts-kintsugi',
          title: 'Urushi Polymer Curing in Humidity',
          region: 'Kyoto & Ishikawa',
          era: '15th – 18th Century CE',
          summary: 'Natural tree-sap resin hardens via enzymatic moisture polymerization, not heat.',
          tags: ['urushi', 'lacquer'],
          factText:
              'Artisans mix raw urushi sap with rice paste and fine clay inside a humid muro cabinet so joints cure waterproof and food-safe.',
          example:
              'Maki-e finishing sprinkles fine gold filings onto semi-cured red lacquer before burnishing with agate.',
          historicalContext:
              'Complete kintsugi repairs can take several weeks of careful curing and sanding between thin coats.',
        ),
        LearningFact(
          id: 'fact-arts-kintsugi-2',
          topicId: 'arts-kintsugi',
          title: 'Yobitsugi Patchwork Restoration',
          region: 'Japan',
          era: '16th – 19th Century CE',
          summary: 'Missing ceramic shards are replaced using contrasting fragments from another vessel.',
          tags: ['yobitsugi', 'aesthetics'],
          factText:
              'When an original shard was lost, restorers shaped a harmonious fragment from a different glaze tradition and joined it in gold.',
          example:
              'Museum tea bowls sometimes pair Korean celadon shards with Japanese stoneware bodies.',
          historicalContext:
              'Reflects sustainable stewardship and reverence for handmade objects over disposability.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'arts-carpets',
      categoryId: 'cat-arts',
      title: 'Anatolian & Persian Carpet Knotting',
      region: 'Anatolia & Persia',
      era: '500 BCE – Present',
      summary: 'High-density symmetrical and asymmetrical wool-and-silk knots dyed with botanical roots.',
      tags: ['carpets', 'dyes', 'weaving'],
      factText:
          'The 2,500-year-old Pazyryk carpet already displays over 360,000 symmetrical knots per square meter in frozen Altai preservation.',
      example:
          'Madder root produces brick terracotta reds, weld yields golden yellow, and walnut hulls produce deep brown.',
      historicalContext:
          'Carpet medallions mirrored paradise garden layouts with central basins and four flowing channels.',
      facts: [
        LearningFact(
          id: 'fact-arts-carpets-1',
          topicId: 'arts-carpets',
          title: 'Ghiordes vs. Senneh Knots',
          region: 'Turkey & Iran',
          era: '15th – 18th Century CE',
          summary: 'Knot geometry shapes both durability and curved floral detail.',
          tags: ['knots', 'looms'],
          factText:
              'Symmetrical Ghiordes knots wrap both adjacent warps for rugged geometry, while asymmetrical Senneh knots enable flowing curvilinear arabesques.',
          example:
              'The 1539 Ardabil Carpet weaves over 24 million knots in wool pile over silk warps.',
          historicalContext:
              'Village weavers worked from memory while court workshops followed painted paper cartouches.',
        ),
        LearningFact(
          id: 'fact-arts-carpets-2',
          topicId: 'arts-carpets',
          title: 'Natural Mordant Dye Permanence',
          region: 'Anatolia & Caucasus',
          era: 'Traditional Era',
          summary: 'Alum mordants bind plant pigments deep inside wool protein fibers.',
          tags: ['madder', 'indigo'],
          factText:
              'Washing spun fleece in mineral-rich streams with alum before dipping in madder and fermented indigo yields colors that mellow gracefully over centuries.',
          example:
              'Abrash—subtle horizontal color shifts across dye batches—serves as a hallmark of hand-dyed wool.',
          historicalContext:
              'Nomadic kilims and knotted rugs served simultaneously as insulation, dowries, and portable art.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'arts-music',
      categoryId: 'cat-arts',
      title: 'Classical Raga & Baroque Counterpoint',
      region: 'India & Europe',
      era: '1500 – 1750 CE',
      summary: 'Two intricate musical traditions balancing improvisational modal depth and polyphonic structure.',
      tags: ['music', 'raga', 'counterpoint'],
      factText:
          'Carnatic kriti and Hindustani raga explore microtonal gamaka ornaments, while Baroque fugues weave independent melodic voices in strict harmonic imitation.',
      example:
          'Tyagaraja’s Pancharatna Kritis and J.S. Bach’s Well-Tempered Clavier represent enduring analytical benchmarks.',
      historicalContext:
          'Oral guru-shishya transmission and printed staff counterpoint both preserved sophisticated rhythmic mathematics.',
      facts: [
        LearningFact(
          id: 'fact-arts-music-1',
          topicId: 'arts-music',
          title: '72 Melakarta & Tala Cycles',
          region: 'South India',
          era: '17th – 18th Century CE',
          summary: 'Venkatamakhin systematized 72 parent scales by combinatorial note permutation.',
          tags: ['carnatic', 'tala'],
          factText:
              'The 72 Melakarta system pairs six upper tetrachords with six lower tetrachords across two madhyama variants to organize raga families.',
          example:
              'Adi Tala cycles symmetrically in eight beats while complex pallavis weave fractional rhythmic cadences (korvais).',
          historicalContext:
              'Oral solfege syllables (sa-ri-ga-ma-pa-da-ni) enable spontaneous ensemble dialogue.',
        ),
        LearningFact(
          id: 'fact-arts-music-2',
          topicId: 'arts-music',
          title: 'Fugal Inversion & Stretto',
          region: 'Central Europe',
          era: '1680 – 1750 CE',
          summary: 'A single musical subject is inverted, augmented, and overlapped across voices.',
          tags: ['baroque', 'fugue'],
          factText:
              'In a fugue, each voice enters stating the same melodic subject at alternating fifth intervals before intertwining in counterpoint.',
          example:
              'Bach’s Art of Fugue demonstrates mirror symmetry and quadruple counterpoint on one core theme.',
          historicalContext:
              'Well-tempered keyboard tuning allowed composers to modulate cleanly through all 24 major and minor keys.',
        ),
      ],
    ),
  ],
);

const HeritageCategory scienceCategory = HeritageCategory(
  id: 'cat-science',
  title: 'Astronomy, Timekeeping & Science',
  region: 'Mediterranean, Asia & Americas',
  era: '200 BCE – 1750 CE',
  summary:
      'Ancient geared computers, masonry observatories, compasses, and mathematical breakthroughs.',
  tags: ['astronomy', 'mathematics', 'instruments'],
  factText:
      'Before modern electronics, scholars crafted bronze gear trains, giant stone quadrants, and water clocks to model the cosmos.',
  example: 'The Antikythera Mechanism, Samarkand Observatory, and Jantar Mantar.',
  historicalContext:
      'Accurate calendars and star catalogs anchored agriculture, navigation, and civic festivals.',
  iconName: 'auto_awesome',
  topics: [
    HeritageTopic(
      id: 'sci-antikythera',
      categoryId: 'cat-science',
      title: 'Antikythera Astronomical Gearwork',
      region: 'Aegean Sea, Greece',
      era: '150 – 100 BCE',
      summary: 'A hand-cranked bronze planetary and eclipse computer recovered from a Roman-era shipwreck.',
      tags: ['gears', 'astronomy', 'hellenistic'],
      factText:
          'At least 30 interlocking triangular-toothed bronze gears modeled the lunar anomaly, Metonic 19-year calendar, and Saros eclipse cycle.',
      example:
          'A pin-and-slot epicyclic gear train simulated the Moon’s elliptical speed variations across its orbit.',
      historicalContext:
          'X-ray computed tomography revealed Greek inscription manuals describing Olympic game intervals and eclipse colors.',
      facts: [
        LearningFact(
          id: 'fact-sci-antikythera-1',
          topicId: 'sci-antikythera',
          title: '223-Month Saros Eclipse Dial',
          region: 'Rhodes / Aegean',
          era: '2nd – 1st Century BCE',
          summary: 'Back-plate spiral dials predicted solar and lunar eclipse windows.',
          tags: ['eclipse', 'saros'],
          factText:
              'A four-turn spiral dial subdivided 223 lunar months (~18 years) to forecast when eclipses recurred and at what hour.',
          example:
              'Tiny engraved glyphs inside spiral cells indicated whether an eclipse was lunar, solar, or both.',
          historicalContext:
              'Combined Babylonian empirical eclipse cycles with Greek geometric epicycle models.',
        ),
        LearningFact(
          id: 'fact-sci-antikythera-2',
          topicId: 'sci-antikythera',
          title: 'Differential Epicyclic Moon Drive',
          region: 'Hellenistic World',
          era: '100 BCE',
          summary: 'Off-center pinned gears reproduced Hipparchus’s variable lunar velocity.',
          tags: ['mechanics', 'hipparchus'],
          factText:
              'By mounting one gear slightly off-axis and driving it via a pin sliding in a radial slot, the pointer sped up at perigee and slowed at apogee.',
          example:
              'No comparable precision geared clockwork survives until medieval astronomical clocks over a millennium later.',
          historicalContext:
              'Shows Hellenistic bronze workshops possessed advanced gear-cutting jigs and mathematical astronomy.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'sci-house-of-wisdom',
      categoryId: 'cat-science',
      title: 'House of Wisdom & Algebra',
      region: 'Baghdad, Iraq',
      era: '786 – 1258 CE',
      summary: 'A scholarly academy translating Greek, Sanskrit, and Persian science while founding algebra.',
      tags: ['baghdad', 'algebra', 'optics'],
      factText:
          'Al-Khwarizmi’s treatise Al-Jabr introduced systematic balancing methods for linear and quadratic equations and popularized Hindu-Arabic numerals.',
      example:
          'His Latinized name gave modern mathematics and computing the word "algorithm."',
      historicalContext:
          'Scholars in Abbasid Baghdad built observatories, hospitals, and translation teams bridging Eurasian knowledge.',
      facts: [
        LearningFact(
          id: 'fact-sci-wisdom-1',
          topicId: 'sci-house-of-wisdom',
          title: 'Al-Jabr & Algorithmic Arithmetic',
          region: 'Baghdad',
          era: 'c. 820 CE',
          summary: 'Practical inheritance, surveying, and canal calculations expressed through general rules.',
          tags: ['al-khwarizmi', 'numerals'],
          factText:
              'Al-Khwarizmi solved equations geometrically by completing squares, uniting arithmetic manipulation with Greek proof traditions.',
          example:
              'Positional base-10 arithmetic with zero eliminated clumsy Roman-numeral abacus conversions.',
          historicalContext:
              'Later translations in Toledo carried Hindu-Arabic numerals and algebra across medieval Europe.',
        ),
        LearningFact(
          id: 'fact-sci-wisdom-2',
          topicId: 'sci-house-of-wisdom',
          title: 'Banu Musa Self-Regulating Automata',
          region: 'Mesopotamia',
          era: '9th Century CE',
          summary: 'Float valves, crankshafts, and feedback controls documented in the Book of Ingenious Devices.',
          tags: ['engineering', 'feedback'],
          factText:
              'The three Banu Musa brothers illustrated over 100 hydraulic lamps, fountains, and self-filling vessels using early two-state control valves.',
          example:
              'Self-trimming oil lamps kept steady wick levels automatically using balanced float chambers.',
          historicalContext:
              'Anticipated mechanical control systems explored later by Al-Jazari in the 12th century.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'sci-samarkand',
      categoryId: 'cat-science',
      title: 'Samarkand Ulugh Beg Observatory',
      region: 'Uzbekistan',
      era: '1420 – 1449 CE',
      summary: 'A monumental 40-meter subterranean marble sextant arc measuring solar and stellar altitudes.',
      tags: ['samarkand', 'observatory', 'catalog'],
      factText:
          'Ulugh Beg and astronomer Ali Qushji compiled the Zij-i Sultani catalog of 992 stars and measured the sidereal year within one minute of modern values.',
      example:
          'A narrow rooftop aperture cast a sharp beam of sunlight onto degree-engraved marble tracks deep underground.',
      historicalContext:
          'Giant fixed masonry arcs eliminated metal flexing, achieving arc-minute observational precision before telescopes.',
      facts: [
        LearningFact(
          id: 'fact-sci-samarkand-1',
          topicId: 'sci-samarkand',
          title: '40-Meter Fakhri Marble Sextant',
          region: 'Samarkand',
          era: '1428 CE',
          summary: 'Trench-cut stone tracks kept the massive sighting instrument thermally stable.',
          tags: ['sextant', 'precision'],
          factText:
              'Each degree along the curved marble meridian measured roughly 70 centimeters, letting astronomers read fractions of an arc-minute.',
          example:
              'Ulugh Beg calculated Earth’s axial tilt at 23°30′17″—remarkably close to the 15th-century true value.',
          historicalContext:
              'Built alongside a major madrasa on Registan Square where mathematics and astronomy were taught.',
        ),
        LearningFact(
          id: 'fact-sci-samarkand-2',
          topicId: 'sci-samarkand',
          title: 'Zij-i Sultani Trigonometric Tables',
          region: 'Timurid Central Asia',
          era: '1437 CE',
          summary: 'Sine and tangent tables computed to ten sexagesimal places.',
          tags: ['trigonometry', 'stars'],
          factText:
              'Mathematician Jamshid al-Kashi computed sin(1°) to high accuracy using an iterative cubic method.',
          example:
              'Independent observations corrected long-copied errors in Ptolemy’s Almagest star coordinates.',
          historicalContext:
              'Copies of Zij-i Sultani circulated in Istanbul, Delhi, and Oxford by the 17th century.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'sci-compass',
      categoryId: 'cat-science',
      title: 'Magnetic Compass & Seismoscope',
      region: 'China',
      era: '200 BCE – 1100 CE',
      summary: 'Lodestone south-pointers and bronze earthquake detectors revealing invisible forces.',
      tags: ['lodestone', 'compass', 'seismoscope'],
      factText:
          'Song polymath Shen Kuo described magnetized needles and magnetic declination—the subtle offset between magnetic and true north—around 1088 CE.',
      example:
          'Earlier Han inventor Zhang Heng crafted a bronze seismoscope in 132 CE indicating distant tremor directions.',
      historicalContext:
          'Wet magnetic compass needles enabled year-round deep-water navigation even beneath overcast skies.',
      facts: [
        LearningFact(
          id: 'fact-sci-compass-1',
          topicId: 'sci-compass',
          title: 'From Diviner’s Spoon to Wet Compass',
          region: 'Han to Song China',
          era: '200 BCE – 11th Century CE',
          summary: 'Carved lodestone spoons evolved into magnetized steel needles floating in water bowls.',
          tags: ['navigation', 'magnetism'],
          factText:
              'Rubbing slim steel needles against natural magnetite yielded lightweight compasses suitable for rolling ship decks.',
          example:
              'Zhu Yu recorded Guangzhou pilots reading floating compass needles on cloudy 1119 CE voyages.',
          historicalContext:
              'Within a century, magnetic compasses appeared across Indian Ocean and Mediterranean shipping.',
        ),
        LearningFact(
          id: 'fact-sci-compass-2',
          topicId: 'sci-compass',
          title: 'Zhang Heng’s Bronze Seismoscope',
          region: 'Luoyang, Han Dynasty',
          era: '132 CE',
          summary: 'Eight perimeter dragons surrounded a precision internal pendulum mechanism.',
          tags: ['seismology', 'bronze'],
          factText:
              'When distant seismic waves tilted an internal suspended pendulum, a lever dropped a bronze ball from the dragon facing the tremor axis.',
          example:
              'Court records note it signaled a 138 CE earthquake in Gansu days before horse messengers arrived.',
          historicalContext:
              'Demonstrated early mechanical amplification of subtle low-frequency ground motion.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'sci-jantar-mantar',
      categoryId: 'cat-science',
      title: 'Jantar Mantar Masonry Sundials',
      region: 'Jaipur & Delhi, India',
      era: '1724 – 1735 CE',
      summary: 'Monumental outdoor stone-and-marble instruments measuring solar time to two seconds.',
      tags: ['jaipur', 'astronomy', 'sundial'],
      factText:
          'Maharaja Jai Singh II built five masonry observatories whose giant gnomons run parallel to Earth’s rotational axis.',
      example:
          'Jaipur’s Vrihat Samrat Yantra stands 27 meters tall, casting a shadow sweeping 6 centimeters per minute.',
      historicalContext:
          'Synthesized Sanskrit Siddhanta, Persian Zij, and European telescopic tables into public architecture.',
      facts: [
        LearningFact(
          id: 'fact-sci-jantar-1',
          topicId: 'sci-jantar-mantar',
          title: 'Samrat Yantra Equinoctial Dial',
          region: 'Rajasthan',
          era: '1734 CE',
          summary: 'Twin marble quadrants flank a triangular gnomon inclined at Jaipur’s latitude (27°N).',
          tags: ['gnomon', 'timekeeping'],
          factText:
              'By aligning the gnomon hypotenuse with the celestial pole, solar shadow movement along the curved marble arcs stays uniform all year.',
          example:
              'Observers read local solar time directly from finely inlaid dark-marble 2-second gradations.',
          historicalContext:
              'Masonry scale overcame the backlash and wear of small brass astrolabes.',
        ),
        LearningFact(
          id: 'fact-sci-jantar-2',
          topicId: 'sci-jantar-mantar',
          title: 'Jai Prakash Concave Hemispheres',
          region: 'Jaipur',
          era: '18th Century CE',
          summary: 'Sunken marble bowls mirror the celestial dome inverted overhead.',
          tags: ['ecliptic', 'coordinates'],
          factText:
              'Crossed overhead wires suspend a tiny shadow ring above carved coordinate pathways where astronomers walk inside the bowl to read zodiac longitudes.',
          example:
              'Complementary marble cutouts let daytime sun observations switch directly to nighttime star alignments.',
          historicalContext:
              'Still functions accurately today as an open-air UNESCO World Heritage scientific park.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'sci-calendars',
      categoryId: 'cat-science',
      title: 'Mesoamerican Solar-Ritual Calendars',
      region: 'Mesoamerica',
      era: '500 BCE – 1521 CE',
      summary: 'Interlocking 260-day ritual and 365-day solar wheels syncing into a 52-year Calendar Round.',
      tags: ['calendars', 'maya', 'aztec'],
      factText:
          'Because 260 and 365 share a greatest common divisor of 5, any paired day-name and solar date repeats only once every 18,980 days (52 years).',
      example:
          'Chichen Itza’s El Castillo casts a seven-triangle serpent shadow down its balustrade every equinox.',
      historicalContext:
          'Shared calendar mechanics connected Zapotec, Maya, Mixtec, and Mexica civilizations across two millennia.',
      facts: [
        LearningFact(
          id: 'fact-sci-cal-1',
          topicId: 'sci-calendars',
          title: 'The 52-Year Interlocking Gears',
          region: 'Oaxaca to Yucatan',
          era: 'Pre-Columbian Era',
          summary: 'A 260-day sacred count runs concurrently alongside the 18-month agricultural year.',
          tags: ['tzolkin', 'haab'],
          factText:
              '260 days mirrors both human gestation length and key intervals between zenith sun passages in tropical Mesoamerica.',
          example:
              'The 52-year completion marked the New Fire ceremony when hearths were relit across central Mexico.',
          historicalContext:
              'Calendar priests tracked Venus synodic periods (584 days) alongside solar-ritual rounds.',
        ),
        LearningFact(
          id: 'fact-sci-cal-2',
          topicId: 'sci-calendars',
          title: 'Zenith Passage Observatories',
          region: 'Monte Alban & Xochicalco',
          era: '400 – 900 CE',
          summary: 'Vertical sight-shafts illuminated underground chambers only when the sun stood directly overhead.',
          tags: ['zenith', 'solstice'],
          factText:
              'Inside Xochicalco’s observatory cave, a narrow stone chimney admits a vertical beam of sunlight onto the floor on the exact zenith days.',
          example:
              'Horizon stone markers at Uaxactun aligned solstices and equinoxes from a central pyramid.',
          historicalContext:
              'Zenith sun observations calibrated planting seasons accurately across tropical latitudes.',
        ),
      ],
    ),
  ],
);

const HeritageCategory traditionsCategory = HeritageCategory(
  id: 'cat-traditions',
  title: 'Living Traditions & Intangible Heritage',
  region: 'Global Communities',
  era: 'Antiquity – Present',
  summary:
      'Oral epics, agricultural terraces, tactile record-keeping, timber joinery, and paper arts.',
  tags: ['intangible', 'stewardship', 'oral-history'],
  factText:
      'Living heritage survives through community practice, apprenticeship, and seasonal stewardship passed across generations.',
  example: 'Andean quipu cords, Nordic stave joinery, and West African griot chronicles.',
  historicalContext:
      'Intangible knowledge safeguards biodiversity, collective memory, and sustainable regional craft.',
  iconName: 'spa',
  topics: [
    HeritageTopic(
      id: 'trad-terraces',
      categoryId: 'cat-traditions',
      title: 'Mediterranean & Andean Terracing',
      region: 'Mediterranean & Andes',
      era: '1000 BCE – Present',
      summary: 'Dry-stone hillside terraces preventing erosion while creating frost-buffering microclimates.',
      tags: ['agriculture', 'terraces', 'soil'],
      factText:
          'Stepped retaining walls slow mountain runoff so rainwater infiltrates terraced soil instead of washing away topsoil.',
      example:
          'Moray’s concentric circular Inca terraces create up to a 15°C temperature gradient from top rim to bottom ring.',
      historicalContext:
          'Millennia-old terrace systems in Cinque Terre, Banaue, and the Sacred Valley remain actively cultivated.',
      facts: [
        LearningFact(
          id: 'fact-trad-terrace-1',
          topicId: 'trad-terraces',
          title: 'Moray Microclimate Laboratories',
          region: 'Sacred Valley, Peru',
          era: '15th Century CE',
          summary: 'Deep bowl terraces trap daytime stone warmth to buffer Andean night frosts.',
          tags: ['moray', 'agronomy'],
          factText:
              'Sun-baked stone retaining walls radiate stored heat overnight while layered gravel sub-drains prevent waterlogging.',
          example:
              'Soil mineral analyses suggest farmers brought soil samples from diverse ecological zones to test crop varieties.',
          historicalContext:
              'Enabled domestication and adaptation of thousands of potato, maize, and quinoa landraces.',
        ),
        LearningFact(
          id: 'fact-trad-terrace-2',
          topicId: 'trad-terraces',
          title: 'Dry-Stone Olive Terraces',
          region: 'Crete, Levant & Italy',
          era: 'Bronze Age – Present',
          summary: 'Permeable fieldstone walls resist winter downpours better than solid concrete.',
          tags: ['olive', 'dry-stone'],
          factText:
              'Gaps between hand-fitted terrace stones allow excess hydrostatic water to weep safely without bulging the wall.',
          example:
              'Ancient olive groves on UNESCO-recognized dry-stone terraces still yield harvests after centuries.',
          historicalContext:
              'Community maintenance guilds repair fallen stones each spring before summer drought.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'trad-quipu',
      categoryId: 'cat-traditions',
      title: 'Andean Quipu Knotted Records',
      region: 'Andes, South America',
      era: '600 – 1600 CE',
      summary: 'Tactile decimal data strings encoding censuses, tribute, and narrative memory in dyed knots.',
      tags: ['quipu', 'tactile', 'decimal'],
      factText:
          'Quipucamayocs tied figure-eight, long, and single overhand knots in base-10 tiers along pendant cotton and camelid-wool cords.',
      example:
          'Cord color, spin direction (S-ply vs. Z-ply), and knot placement encoded categories and totals.',
      historicalContext:
          'Though early colonial administrators burned many quipus, hundreds survive in museums and highland villages.',
      facts: [
        LearningFact(
          id: 'fact-trad-quipu-1',
          topicId: 'trad-quipu',
          title: 'Base-10 Positional Knotting',
          region: 'Peru & Bolivia',
          era: '14th – 16th Century CE',
          summary: 'Units sit nearest the bottom tip while tens, hundreds, and thousands rise upward.',
          tags: ['arithmetic', 'cords'],
          factText:
              'An empty space represented zero at any power of ten, while top summary cords automatically summed groups of pendant strings.',
          example:
              'Spanish chroniclers marveled at quipu auditors reconciling granary inventories in minutes.',
          historicalContext:
              'Demonstrates complex quantitative databases can operate purely through fiber topology.',
        ),
        LearningFact(
          id: 'fact-trad-quipu-2',
          topicId: 'trad-quipu',
          title: 'Living Village Patrimonial Quipus',
          region: 'San Andrés de Tupicocha',
          era: 'Colonial – Present',
          summary: 'Highland communities still preserve ancestral quipus as emblems of civic duty.',
          tags: ['community', 'memory'],
          factText:
              'In Tupicocha, elected ayllu leaders wear sacred khipus diagonally across their chests during annual canal-cleaning assemblies.',
          example:
              'Oral testimony and knot-color matching help scholars investigate non-numerical narrative quipus.',
          historicalContext:
              'Illustrates continuity between pre-Hispanic administration and modern Andean governance.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'trad-chado',
      categoryId: 'cat-traditions',
      title: 'Japanese Tea Ceremony (Chado)',
      region: 'Japan',
      era: '15th Century CE – Present',
      summary: 'A choreographed hospitality ritual uniting ceramics, seasonal calligraphy, and quiet attention.',
      tags: ['chado', 'hospitality', 'mindfulness'],
      factText:
          'Tea master Sen no Rikyu distilled chado into four principles: wa (harmony), kei (respect), sei (purity), and jaku (tranquility).',
      example:
          'A low nijiriguchi crawl-in doorway humbles every guest regardless of rank before entering the tatami tearoom.',
      historicalContext:
          'Chado fostered interconnected craft ecosystems spanning bamboo whisks, iron kettles, raku pottery, and flower arrangement.',
      facts: [
        LearningFact(
          id: 'fact-trad-chado-1',
          topicId: 'trad-chado',
          title: 'Ichigo Ichie (One Time, One Meeting)',
          region: 'Kyoto & Sakai',
          era: '16th Century CE',
          summary: 'Each gathering is treated as unrepeatable and deserving full presence.',
          tags: ['philosophy', 'sen-no-rikyu'],
          factText:
              'Hosts curate the hanging scroll, seasonal flower, and tea bowl specifically for the weather and guests of that single hour.',
          example:
              'Hand-pinched Raku bowls retain warmth softly in the palms without sharp wheel-thrown rims.',
          historicalContext:
              'Transformed powdered matcha preparation from elite display into contemplative simplicity.',
        ),
        LearningFact(
          id: 'fact-trad-chado-2',
          topicId: 'trad-chado',
          title: 'Roji Garden & Stone Water Basin',
          region: 'Japan',
          era: '16th – 19th Century CE',
          summary: 'Stepping-stone paths transition guests mentally from noisy streets to calm stillness.',
          tags: ['garden', 'architecture'],
          factText:
              'Walking the dewy moss-lined roji path and rinsing hands at the low tsukubai stone basin quiets attention before tea begins.',
          example:
              'Even small urban tea houses recreate forest stillness using bamboo fences and raked gravel.',
          historicalContext:
              'Chado aesthetics deeply shaped modern minimalist architecture and hospitality design.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'trad-griot',
      categoryId: 'cat-traditions',
      title: 'West African Griot Chronicles',
      region: 'Mali, Senegal & Gambia',
      era: '1235 CE – Present',
      summary: 'Hereditary oral historians, diplomats, and kora musicians preserving centuries of lineage.',
      tags: ['griot', 'kora', 'oral-history'],
      factText:
          'Jeliw (griots) transmit the 13th-century Epic of Sundiata, genealogies, and mediation proverbs through voice, balafon, and 21-string kora.',
      example:
          'The Kouyate lineage at Kangaba recites Mandinka charter traditions every seven years during the Kamabolon ceremony.',
      historicalContext:
          'Griots served as trusted royal advisors, peacekeepers, and living archives across Sahelian kingdoms.',
      facts: [
        LearningFact(
          id: 'fact-trad-griot-1',
          topicId: 'trad-griot',
          title: 'The 21-String Kora Harp-Lute',
          region: 'Gambia, Mali & Senegal',
          era: '17th Century – Present',
          summary: 'Built from a large calabash gourd resonator, rosewood neck, and cowhide soundboard.',
          tags: ['kora', 'music'],
          factText:
              'Players pluck interlocking bass ostinatos with their thumbs while forefingers weave rapid cascading melodic patterns.',
          example:
              'Modern masters like Toumani Diabaté and Sona Jobarteh brought traditional kora repertoire to global concert halls.',
          historicalContext:
              'Songs often begin with spoken praise genealogies situating listeners inside family history.',
        ),
        LearningFact(
          id: 'fact-trad-griot-2',
          topicId: 'trad-griot',
          title: 'Kouroukan Fouga Oral Charter',
          region: 'Mali Empire',
          era: '1236 CE',
          summary: 'Oral constitutional principles preserved by griots emphasize social peace and hospitality.',
          tags: ['charter', 'mediation'],
          factText:
              'Proclaimed after the Battle of Krina, the Manden Charter transmitted orally by griots affirms respect for elders, food security, and mutual mediation.',
          example:
              'Traditional "joking kinship" (sanankuya) bonds taught by griots defuse disputes through humor.',
          historicalContext:
              'Inscribed by UNESCO as Intangible Cultural Heritage of Humanity.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'trad-stave',
      categoryId: 'cat-traditions',
      title: 'Nordic Timber Stave Craft',
      region: 'Norway & Northern Europe',
      era: '1100 – 1350 CE',
      summary: 'Load-bearing pine-post joinery assembled without iron nails to flex in coastal gales.',
      tags: ['timber', 'stave', 'joinery'],
      factText:
          'Builders rested vertical heartwood pine staves on raised horizontal sill beams above stone footings to stop ground rot.',
      example:
          'Borgund Stave Church (c. 1180) preserves original tar-coated dragon finials and interlocking wooden trusses.',
      historicalContext:
          'Out of more than 1,000 medieval stave churches, 28 historic examples still stand in Norway.',
      facts: [
        LearningFact(
          id: 'fact-trad-stave-1',
          topicId: 'trad-stave',
          title: 'Slow-Grown Pine & Kiln Tar',
          region: 'Sogn og Fjordane',
          era: '12th – 13th Century CE',
          summary: 'Dense resinous heartwood and distilled pine-root tar repel centuries of rain and snow.',
          tags: ['pine', 'conservation'],
          factText:
              'Carpenters girdled standing pine trees years before felling so resin saturated the outer heartwood naturally.',
          example:
              'Regular hand-brushed coats of dark pine tar give stave shingles their weatherproof sheen.',
          historicalContext:
              'Woodworking techniques shared maritime heritage with Viking clinker shipbuilding.',
        ),
        LearningFact(
          id: 'fact-trad-stave-2',
          topicId: 'trad-stave',
          title: 'Scissor Trusses & Knee Braces',
          region: 'Norway',
          era: '12th Century CE',
          summary: 'Curved tree-root knee joints brace tall vertical columns against winter winds.',
          tags: ['joinery', 'trusses'],
          factText:
              'Naturally curved pine root-knees follow continuous wood grain around corners, making joints far stronger than straight sawn cuts.',
          example:
              'Urnes Stave Church combines 11th-century carved intertwined animal portals with 12th-century stave framing.',
          historicalContext:
              'Demonstrates sophisticated empirical structural engineering in organic timber.',
        ),
      ],
    ),
    HeritageTopic(
      id: 'trad-paper',
      categoryId: 'cat-traditions',
      title: 'Traditional Papermaking & Calligraphy',
      region: 'East Asia, Middle East & Europe',
      era: '105 CE – Present',
      summary: 'Bast-fiber sheet forming using bamboo screens, rice mucilage, and mineral inks.',
      tags: ['paper', 'calligraphy', 'washi'],
      factText:
          'Long intertwined mulberry (kozo) and hemp fibers create flexible, acid-free sheets far stronger than modern wood-pulp paper.',
      example:
          'Japanese washi, Korean hanji, and Samarkand rag paper remain prized by museum book conservators worldwide.',
      historicalContext:
          'Standardized around 105 CE by Cai Lun, papermaking sparked a global revolution in affordable scholarship and art.',
      facts: [
        LearningFact(
          id: 'fact-trad-paper-1',
          topicId: 'trad-paper',
          title: 'Neri Mucilage & Nagashizuki Dipping',
          region: 'East Asia',
          era: '8th Century CE – Present',
          summary: 'Plant-root mucilage keeps long fibers suspended evenly across bamboo molds.',
          tags: ['washi', 'hanji'],
          factText:
              'Adding hibiscus-root mucilage slows drainage so the papermaker can rock the bamboo screen back and forth, weaving multi-directional fiber layers.',
          example:
              'Conservation workshops still use ultra-thin kozo washi to mend centuries-old parchment and illuminated manuscripts.',
          historicalContext:
              'Because traditional bast paper avoids harsh alum-rosin acids, sheets stay supple for over 1,000 years.',
        ),
        LearningFact(
          id: 'fact-trad-paper-2',
          topicId: 'trad-paper',
          title: 'Soot Pine-Ink Sticks & Ahar Sizing',
          region: 'China & Islamic World',
          era: '9th – 16th Century CE',
          summary: 'Burnishing paper with egg-white and starch sizing lets reed pens glide cleanly.',
          tags: ['ink', 'calligraphy'],
          factText:
              'Islamic calligraphers coated cotton-rag paper with ahar starch-and-egg-white polish and burnished sheets with agate stones so ink never feathered.',
          example:
              'A single stroke mistake on polished ahar paper could be gently lifted off with a damp cloth before drying.',
          historicalContext:
              'Paper mills in Samarkand, Damascus, and Fabriano turned calligraphy into an enduring global book art.',
        ),
      ],
    ),
  ],
);
