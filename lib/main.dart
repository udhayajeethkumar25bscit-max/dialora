import 'package:flutter/material.dart';

import 'audio_service.dart';

void main() {
  runApp(const DialoraApp());
}

class DialoraApp extends StatelessWidget {
  const DialoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Warm cultural earth palette: terracotta, deep indigo, sandstone & parchment
    const terracotta = Color(0xFFB8532F);
    const deepIndigo = Color(0xFF1F2A44);
    const parchment = Color(0xFFFAF5EC);
    const warmClay = Color(0xFFF2E6D6);
    const darkInk = Color(0xFF1C2434);
    const mutedSlate = Color(0xFF4F5A6E);

    final baseTextTheme = ThemeData.light().textTheme.apply(
      bodyColor: darkInk,
      displayColor: deepIndigo,
    );

    return MaterialApp(
      title: 'Dialora',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: terracotta,
          primary: terracotta,
          secondary: deepIndigo,
          tertiary: const Color(0xFF2B6B6A),
          surface: parchment,
          surfaceContainerHighest: warmClay,
          onSurface: darkInk,
        ),
        scaffoldBackgroundColor: parchment,
        textTheme: baseTextTheme.copyWith(
          headlineLarge: baseTextTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.w800,
            height: 1.18,
            letterSpacing: -0.4,
          ),
          headlineMedium: baseTextTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
            height: 1.22,
          ),
          titleLarge: baseTextTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            color: deepIndigo,
          ),
          titleMedium: baseTextTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: deepIndigo,
          ),
          bodyLarge: baseTextTheme.bodyLarge?.copyWith(
            height: 1.55,
            color: darkInk,
          ),
          bodyMedium: baseTextTheme.bodyMedium?.copyWith(
            height: 1.48,
            color: mutedSlate,
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: parchment,
          foregroundColor: deepIndigo,
          elevation: 0,
          scrolledUnderElevation: 1,
          surfaceTintColor: Colors.transparent,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size(48, 48),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            textStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(48, 48),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            foregroundColor: deepIndigo,
            side: const BorderSide(color: Color(0xFFD5C8B6), width: 1.3),
            textStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            minimumSize: const Size(48, 44),
            foregroundColor: terracotta,
            textStyle: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        iconButtonTheme: IconButtonThemeData(
          style: IconButton.styleFrom(minimumSize: const Size(44, 44)),
        ),
        chipTheme: ChipThemeData(
          backgroundColor: Colors.white,
          selectedColor: deepIndigo,
          side: const BorderSide(color: Color(0xFFE5DACB)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          labelStyle: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: deepIndigo,
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFFEAE2D6)),
          ),
        ),
        dividerTheme: const DividerThemeData(
          color: Color(0xFFE5DACB),
          thickness: 1,
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: deepIndigo,
          contentTextStyle: const TextStyle(
            color: Colors.white,
            fontSize: 13.5,
            fontWeight: FontWeight.w500,
          ),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      home: const DialoraHomePage(),
    );
  }
}

class DialectInfo {
  const DialectInfo({
    required this.name,
    required this.language,
    required this.family,
    required this.state,
    required this.region,
    required this.greeting,
    required this.meaning,
    required this.summary,
    required this.culturalNote,
    required this.phrases,
    required this.accent,
  });

  final String name;
  final String language;
  final String family;
  final String state;
  final String region;
  final String greeting;
  final String meaning;
  final String summary;
  final String culturalNote;
  final List<Map<String, String>> phrases;
  final Color accent;
}

const List<DialectInfo> _featuredDialects = [
  DialectInfo(
    name: 'Kongu Tamil',
    language: 'Tamil',
    family: 'Dravidian',
    state: 'Tamil Nadu',
    region: 'South • Western Tamil Nadu, India',
    greeting: 'Vaanga, nallaa irukkeengalaa?',
    meaning: 'Welcome, are you doing well?',
    summary: 'Known for its warm, respectful tone and melodic endings.',
    culturalNote: 'Spoken across Coimbatore, Erode, Tiruppur, and Salem, Kongu Tamil preserves classic agrarian terms and courteous speech habits rooted in local hospitality.',
    phrases: [
      {'phrase': 'Ennaanga?', 'meaning': 'Yes, what is it? (polite)'},
      {'phrase': 'Saappitteengalaa?', 'meaning': 'Have you eaten?'},
      {'phrase': 'Romba nandri', 'meaning': 'Thank you very much'},
    ],
    accent: Color(0xFFC25E3B),
  ),
  DialectInfo(
    name: 'Bhojpuri',
    language: 'Bhojpuri',
    family: 'Indo-Aryan',
    state: 'Bihar & Uttar Pradesh',
    region: 'North • Bihar & Eastern UP, India',
    greeting: 'Pranaam, kaisan baa?',
    meaning: 'Greetings, how are things?',
    summary:
        'Rich in folk songs, storytelling, and expressive everyday idioms.',
    culturalNote: 'Bhojpuri carries centuries of oral poetry, seasonal harvest music, and vibrant festival traditions celebrated across northern India and diaspora communities.',
    phrases: [
      {'phrase': 'Hum theek baani', 'meaning': 'I am doing well'},
      {'phrase': 'Aawa, baitha', 'meaning': 'Come, have a seat'},
      {'phrase': 'Bahut badhiya', 'meaning': 'Very good'},
    ],
    accent: Color(0xFF2B6B6A),
  ),
  DialectInfo(
    name: 'Konkani',
    language: 'Konkani',
    family: 'Indo-Aryan',
    state: 'Goa & Karnataka',
    region: 'West • Goa & Coastal Karnataka, India',
    greeting: 'Dev boro dis dium',
    meaning: 'May God give you a good day',
    summary:
        'A coastal language shaped by music, maritime trade, and spice lore.',
    culturalNote: 'Konkani blends rhythmic intonation with culinary and coastal heritage, passed down through lullabies, folk theatre, and family kitchens.',
    phrases: [
      {'phrase': 'Koso asa?', 'meaning': 'How are you?'},
      {'phrase': 'Boro asa', 'meaning': 'I am well'},
      {'phrase': 'Deva borem korum', 'meaning': 'Thank you'},
    ],
    accent: Color(0xFF4A5D9E),
  ),
  DialectInfo(
    name: 'Scots',
    language: 'Scots',
    family: 'Germanic',
    state: 'Scotland',
    region: 'Lowland Scotland, UK',
    greeting: 'Fit like / Hoo are ye daein?',
    meaning: 'How are you doing?',
    summary:
        'A historic tongue celebrated for vivid imagery and literary verse.',
    culturalNote: 'With roots in Old English and Norse influence, Scots lives on in everyday humor, ballads, and the poetry of Robert Burns.',
    phrases: [
      {'phrase': 'Braw day', 'meaning': 'Lovely day'},
      {'phrase': 'Haste ye back', 'meaning': 'Come back soon'},
      {'phrase': 'Wee blether', 'meaning': 'A short friendly chat'},
    ],
    accent: Color(0xFF7B4B6A),
  ),
  DialectInfo(
    name: 'Awadhi',
    language: 'Awadhi',
    family: 'Indo-Aryan',
    state: 'Uttar Pradesh',
    region: 'North • Awadh, Uttar Pradesh, India',
    greeting: 'Salaam / Ram Ram, kaise ho?',
    meaning: 'Greetings, how are you?',
    summary: 'Lyrical heartland dialect famous for classical epics and courtly politeness.',
    culturalNote: 'Centered around Lucknow and Ayodhya, Awadhi shaped devotional poetry like the Ramcharitmanas and remains beloved for its gentle etiquette.',
    phrases: [
      {'phrase': 'Hum theek hai', 'meaning': 'I am fine'},
      {'phrase': 'Ka haal ba?', 'meaning': 'What is the news?'},
      {'phrase': 'Bahut sukriya', 'meaning': 'Many thanks'},
    ],
    accent: Color(0xFF3A7D6C),
  ),
  DialectInfo(
    name: 'Bengali (Rarh)',
    language: 'Bengali',
    family: 'Indo-Aryan',
    state: 'West Bengal',
    region: 'East • Western Bengal, India',
    greeting: 'Namaskar, kemon achen?',
    meaning: 'Hello, how are you?',
    summary: 'Warm literary rhythm rooted in riverine folk culture and poetry.',
    culturalNote: 'Spoken across Kolkata and surrounding districts, this variety carries the musicality of Baul songs, theatre, and seasonal festivals.',
    phrases: [
      {'phrase': 'Bhalo achi', 'meaning': 'I am well'},
      {'phrase': 'Ki khobor?', 'meaning': 'What is new?'},
      {'phrase': 'Dhonnobad', 'meaning': 'Thank you'},
    ],
    accent: Color(0xFFB37B24),
  ),
  DialectInfo(
    name: 'Varhadi Marathi',
    language: 'Marathi',
    family: 'Indo-Aryan',
    state: 'Maharashtra',
    region: 'West • Vidarbha, Maharashtra, India',
    greeting: 'Ram Ram, kase ahat?',
    meaning: 'Greetings, how are you?',
    summary: 'A lively, candid dialect celebrated in humor, theatre, and folk tales.',
    culturalNote: 'Spoken in the Vidarbha region, Varhadi stands out for crisp consonant shifts, witty proverbs, and warm community gatherings.',
    phrases: [
      {'phrase': 'Kay mhanta?', 'meaning': 'What do you say?'},
      {'phrase': 'Mi bara ahe', 'meaning': 'I am fine'},
      {'phrase': 'Khuup dhanyavaad', 'meaning': 'Thank you very much'},
    ],
    accent: Color(0xFF3C6382),
  ),
  DialectInfo(
    name: 'Assamese (Kamrupi)',
    language: 'Assamese',
    family: 'Indo-Aryan',
    state: 'Assam',
    region: 'Northeast • Lower Assam, India',
    greeting: 'Nomoskar, kene ase?',
    meaning: 'Hello, how are you?',
    summary: 'Distinctive hill-and-valley speech tied to Bihu music and silk weaving.',
    culturalNote: 'Kamrupi Assamese preserves vibrant vowel tones and ancient folk sayings echoed during Bihu celebrations across the Brahmaputra valley.',
    phrases: [
      {'phrase': 'Bhal ase', 'meaning': 'I am doing well'},
      {'phrase': 'Ki khobor?', 'meaning': 'How are things?'},
      {'phrase': 'Dhonyobad', 'meaning': 'Thank you'},
    ],
    accent: Color(0xFF5E7A3C),
  ),
];

class _RegionCategory {
  const _RegionCategory({
    required this.name,
    required this.subtitle,
    required this.examples,
    required this.icon,
    required this.color,
    required this.searchTerm,
  });

  final String name;
  final String subtitle;
  final String examples;
  final IconData icon;
  final Color color;
  final String searchTerm;
}

const List<_RegionCategory> _regionCategories = [
  _RegionCategory(
    name: 'North',
    subtitle: 'Mountain, valley & plains tongues',
    examples: 'Bhojpuri • Awadhi • Punjabi',
    icon: Icons.terrain_rounded,
    color: Color(0xFF2B6B6A),
    searchTerm: 'Bihar',
  ),
  _RegionCategory(
    name: 'South',
    subtitle: 'Dravidian heritage & melodic cadence',
    examples: 'Kongu Tamil • Tulu • Malayalam',
    icon: Icons.temple_hindu_rounded,
    color: Color(0xFFC25E3B),
    searchTerm: 'Tamil Nadu',
  ),
  _RegionCategory(
    name: 'East',
    subtitle: 'Folk poetry & riverine storytelling',
    examples: 'Bengali • Odia • Maithili',
    icon: Icons.auto_stories_rounded,
    color: Color(0xFFB37B24),
    searchTerm: 'Bhojpuri',
  ),
  _RegionCategory(
    name: 'West',
    subtitle: 'Coastal rhythms & desert idioms',
    examples: 'Konkani • Gujarati • Marathi',
    icon: Icons.waves_rounded,
    color: Color(0xFF4A5D9E),
    searchTerm: 'Goa',
  ),
  _RegionCategory(
    name: 'Northeast',
    subtitle: 'Vibrant hill communities & oral lore',
    examples: 'Assamese • Khasi • Mizo',
    icon: Icons.park_rounded,
    color: Color(0xFF5E7A3C),
    searchTerm: 'Northeast',
  ),
];

class _TraditionItem {
  const _TraditionItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;
}

const List<_TraditionItem> _traditions = [
  _TraditionItem(
    icon: Icons.music_note_rounded,
    title: 'Folk Songs & Oral Verse',
    subtitle: 'Hear how melody preserves vocabulary across generations.',
  ),
  _TraditionItem(
    icon: Icons.restaurant_rounded,
    title: 'Food & Local Idioms',
    subtitle: 'Everyday expressions born around family kitchens and markets.',
  ),
  _TraditionItem(
    icon: Icons.celebration_rounded,
    title: 'Festivals & Greetings',
    subtitle: 'Warm wishes tied to harvest seasons and community gatherings.',
  ),
];

class DialoraHomePage extends StatefulWidget {
  const DialoraHomePage({super.key});

  @override
  State<DialoraHomePage> createState() => _DialoraHomePageState();
}

class _NavItem {
  const _NavItem({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

const List<_NavItem> _navItems = [
  _NavItem(label: 'Home', icon: Icons.home_rounded),
  _NavItem(label: 'Explore', icon: Icons.explore_rounded),
  _NavItem(label: 'Learn', icon: Icons.menu_book_rounded),
  _NavItem(label: 'Activities', icon: Icons.extension_rounded),
  _NavItem(label: 'My Record', icon: Icons.bar_chart_rounded),
];

class _DialoraHomePageState extends State<DialoraHomePage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final GlobalKey _dialectsKey = GlobalKey();
  int _selectedTabIndex = 0;
  String _searchQuery = '';
  String _searchFilter = 'All';
  String? _selectedMapRegion;
  final Set<String> _savedDialects = <String>{};
  final Set<String> _completedActivities = <String>{
    'Greetings & Hospitality',
    'Interactive Flashcards',
  };
  final List<int> _quizScores = <int>[4, 5];

  void _recordQuizScore(int score) {
    setState(() {
      _quizScores.add(score);
      _completedActivities.add('Dialect & Region Quiz');
    });
  }

  void _markActivityCompleted(String activityName) {
    if (_completedActivities.contains(activityName)) return;
    setState(() => _completedActivities.add(activityName));
  }

  void _toggleSaveDialect(DialectInfo dialect) {
    final alreadySaved = _savedDialects.contains(dialect.name);
    setState(() {
      if (alreadySaved) {
        _savedDialects.remove(dialect.name);
      } else {
        _savedDialects.add(dialect.name);
      }
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          content: Text(
            alreadySaved
                ? 'Removed ${dialect.name} from saved dialects.'
                : 'Saved ${dialect.name} to your favorites!',
          ),
        ),
      );
  }

  static const List<String> _searchFilters = [
    'All',
    'Region',
    'Language',
    'State',
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<DialectInfo> get _filteredDialects {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return _featuredDialects;

    return _featuredDialects.where((dialect) {
      switch (_searchFilter) {
        case 'Region':
          return dialect.region.toLowerCase().contains(query);
        case 'Language':
          return dialect.language.toLowerCase().contains(query) ||
              dialect.name.toLowerCase().contains(query);
        case 'State':
          return dialect.state.toLowerCase().contains(query);
        default:
          return dialect.name.toLowerCase().contains(query) ||
              dialect.language.toLowerCase().contains(query) ||
              dialect.family.toLowerCase().contains(query) ||
              dialect.state.toLowerCase().contains(query) ||
              dialect.region.toLowerCase().contains(query);
      }
    }).toList();
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
      _searchFilter = 'All';
      _selectedMapRegion = null;
    });
  }

  void _selectMapRegion(String? regionName) {
    setState(() {
      if (_selectedMapRegion == regionName || regionName == null) {
        _selectedMapRegion = null;
        _searchQuery = '';
        _searchController.clear();
      } else {
        _selectedMapRegion = regionName;
        _searchQuery = regionName;
        _searchFilter = 'All';
        _searchController.text = regionName;
      }
    });
  }

  Widget _buildSearchSection({required String heading}) {
    final results = _filteredDialects;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1F2A44),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Search dialects by region, language, or state.',
          style: TextStyle(fontSize: 14, color: Color(0xFF5A6478)),
        ),
        const SizedBox(height: 14),
        TextField(
          controller: _searchController,
          onChanged: (value) => setState(() => _searchQuery = value),
          decoration: InputDecoration(
            hintText: _searchFilter == 'All'
                ? 'Search by region, language, or state...'
                : 'Search by $_searchFilter...',
            prefixIcon: const Icon(
              Icons.search_rounded,
              color: Color(0xFF5A6478),
            ),
            suffixIcon: _searchQuery.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.close_rounded),
                    tooltip: 'Clear search',
                    onPressed: _clearSearch,
                  )
                : null,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFEAE2D6)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFEAE2D6)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: Color(0xFFC25E3B),
                width: 1.5,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _searchFilters.map((filter) {
              final selected = _searchFilter == filter;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(filter),
                  selected: selected,
                  onSelected: (_) => setState(() => _searchFilter = filter),
                  selectedColor: const Color(0xFF1F2A44),
                  backgroundColor: Colors.white,
                  side: BorderSide(
                    color: selected
                        ? const Color(0xFF1F2A44)
                        : const Color(0xFFEAE2D6),
                  ),
                  labelStyle: TextStyle(
                    fontSize: 12,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected ? Colors.white : const Color(0xFF1F2A44),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 12),
        if (_searchQuery.trim().isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              '${results.length} ${results.length == 1 ? 'result' : 'results'} found',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF5A6478),
              ),
            ),
          ),
        if (results.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFEAE2D6)),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.search_off_rounded,
                  size: 32,
                  color: Color(0xFF8A92A3),
                ),
                const SizedBox(height: 8),
                const Text(
                  'No dialects found',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F2A44),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Try searching another region, language, or state.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: Color(0xFF5A6478)),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: _clearSearch,
                  child: const Text('Clear search'),
                ),
              ],
            ),
          )
        else
          ...results.map(
            (dialect) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _DialectCard(
                dialect: dialect,
                isSaved: _savedDialects.contains(dialect.name),
                onToggleSave: () => _toggleSaveDialect(dialect),
                onTap: () => _showDialectDetails(dialect),
              ),
            ),
          ),
      ],
    );
  }

  void _scrollToDialects() {
    final target = _dialectsKey.currentContext;
    if (target != null) {
      Scrollable.ensureVisible(
        target,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  void _showDialectDetails(DialectInfo dialect) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DialectDetailPage(
          dialect: dialect,
          isSaved: _savedDialects.contains(dialect.name),
          onToggleSave: () => _toggleSaveDialect(dialect),
        ),
      ),
    );
  }

  void _selectTab(int index) {
    if (_selectedTabIndex == index) return;
    setState(() => _selectedTabIndex = index);
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  Widget _buildSectionPlaceholder({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFEAE2D6)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF3E8DC),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(icon, size: 36, color: const Color(0xFFC25E3B)),
          ),
          const SizedBox(height: 18),
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1F2A44),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              height: 1.5,
              color: Color(0xFF5A6478),
            ),
          ),
          const SizedBox(height: 22),
          OutlinedButton.icon(
            onPressed: () => _selectTab(0),
            icon: const Icon(Icons.arrow_back_rounded, size: 18),
            label: const Text('Back to Home'),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveTabContent() {
    switch (_selectedTabIndex) {
      case 1:
        return Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 28),
          child: _buildArchivePage(),
        );
      case 2:
        return Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 28),
          child: _ListenAndLearnSection(
            dialects: _featuredDialects,
            onOpenDialect: _showDialectDetails,
          ),
        );
      case 3:
        return Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 28),
          child: _ActivitiesHubSection(
            onQuizCompleted: _recordQuizScore,
            onActivityCompleted: _markActivityCompleted,
          ),
        );
      case 4:
        return Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 28),
          child: _MyRecordSection(
            savedDialects: _featuredDialects
                .where((d) => _savedDialects.contains(d.name))
                .toList(),
            completedActivities: _completedActivities.toList(),
            quizScores: _quizScores,
            onOpenDialect: _showDialectDetails,
            onRemoveSaved: _toggleSaveDialect,
          ),
        );
      default:
        return _buildHomeContent();
    }
  }

  Widget _buildArchivePage() {
    final results = _filteredDialects;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dialect Archive',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1F2A44),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Explore regional dialects by name, region, language, family, and cultural summary.',
                    style: TextStyle(fontSize: 14, color: Color(0xFF5A6478)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF1F2A44),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${results.length} ${results.length == 1 ? 'Dialect' : 'Dialects'}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _IndiaRegionalMap(
          selectedRegion: _selectedMapRegion,
          onSelectRegion: _selectMapRegion,
        ),
        const SizedBox(height: 18),
        TextField(
          controller: _searchController,
          onChanged: (value) => setState(() => _searchQuery = value),
          decoration: InputDecoration(
            hintText: 'Filter archive by name, region, language, or family...',
            prefixIcon: const Icon(
              Icons.search_rounded,
              color: Color(0xFF5A6478),
            ),
            suffixIcon: _searchQuery.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.close_rounded),
                    tooltip: 'Clear search',
                    onPressed: _clearSearch,
                  )
                : null,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFEAE2D6)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFEAE2D6)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: Color(0xFFC25E3B),
                width: 1.5,
              ),
            ),
          ),
        ),
        const SizedBox(height: 18),
        if (results.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFEAE2D6)),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.search_off_rounded,
                  size: 32,
                  color: Color(0xFF8A92A3),
                ),
                const SizedBox(height: 8),
                const Text(
                  'No archived dialects match your search',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F2A44),
                  ),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: _clearSearch,
                  child: const Text('Clear filter'),
                ),
              ],
            ),
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final isTwoCol = constraints.maxWidth >= 620;
              const spacing = 14.0;
              final cardWidth = isTwoCol
                  ? (constraints.maxWidth - spacing) / 2
                  : constraints.maxWidth;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: results.map((dialect) {
                  return SizedBox(
                    width: cardWidth,
                    child: _DialectArchiveCard(
                      dialect: dialect,
                      isSaved: _savedDialects.contains(dialect.name),
                      onToggleSave: () => _toggleSaveDialect(dialect),
                      onTap: () => _showDialectDetails(dialect),
                    ),
                  );
                }).toList(),
              );
            },
          ),
      ],
    );
  }

  Widget _buildHomeContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Large hero section with colorful regional dialect map illustration
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1F2A44), Color(0xFF283A5E), Color(0xFF1B3A4B)],
            ),
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF1F2A44).withValues(alpha: 0.16),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 680;
              final heroText = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'REGIONAL VOICES & HERITAGE',
                      style: TextStyle(
                        color: Color(0xFFF3C6A8),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Discover Regional Dialects & Living Culture',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isWide ? 36 : 30,
                      fontWeight: FontWeight.w800,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Dialora connects you with local expressions, greetings, and cultural stories across regions — tap any colored area on the map to explore its voice.',
                    style: TextStyle(
                      color: Color(0xFFD6DCE8),
                      fontSize: 15,
                      height: 1.55,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      FilledButton.icon(
                        onPressed: _scrollToDialects,
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFC25E3B),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: const Icon(Icons.explore_rounded, size: 18),
                        label: const Text(
                          'Explore Dialects',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _selectTab(1),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: BorderSide(
                            color: Colors.white.withValues(alpha: 0.35),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: const Icon(Icons.search_rounded, size: 18),
                        label: const Text(
                          'Search Map',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ],
              );

              final mapWidget = _DialectMapIllustration(
                dialects: _featuredDialects.take(4).toList(),
                onDialectTap: _showDialectDetails,
              );

              if (isWide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 5, child: heroText),
                    const SizedBox(width: 28),
                    Expanded(flex: 5, child: mapWidget),
                  ],
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [heroText, const SizedBox(height: 24), mapWidget],
              );
            },
          ),
        ),

        const SizedBox(height: 24),

        // Quick highlights strip
        Row(
          children: const [
            Expanded(
              child: _HighlightTile(value: '4', label: 'Featured Dialects'),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _HighlightTile(value: '3', label: 'Cultural Themes'),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _HighlightTile(value: '12+', label: 'Local Phrases'),
            ),
          ],
        ),

        const SizedBox(height: 32),

        // Regional Dialect Category Cards
        const Text(
          'Explore by Region',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1F2A44),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Browse North, South, East, West, and Northeast dialect regions.',
          style: TextStyle(fontSize: 14, color: Color(0xFF5A6478)),
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            final maxWidth = constraints.maxWidth;
            final columns = maxWidth >= 720
                ? 3
                : maxWidth >= 460
                ? 2
                : 1;
            const spacing = 12.0;
            final cardWidth = (maxWidth - spacing * (columns - 1)) / columns;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: _regionCategories.map((category) {
                return SizedBox(
                  width: cardWidth,
                  child: _RegionCategoryCard(
                    category: category,
                    onTap: () {
                      _searchController.text = category.searchTerm;
                      setState(() {
                        _searchQuery = category.searchTerm;
                        _searchFilter = 'All';
                      });
                      _scrollToDialects();
                    },
                  ),
                );
              }).toList(),
            );
          },
        ),

        const SizedBox(height: 32),

        // Featured Dialects & Search
        Container(
          key: _dialectsKey,
          child: _buildSearchSection(heading: 'Featured Dialects'),
        ),

        const SizedBox(height: 28),

        // Common Words section
        const _CommonWordsSection(),

        const SizedBox(height: 28),

        // Visual 3-region phrase comparison
        const _RegionalPhraseComparisonSection(),

        const SizedBox(height: 28),

        // Did You Know? section
        const _DidYouKnowSection(),

        const SizedBox(height: 28),

        // Visual Dialect Evolution Timeline
        const _DialectTimelineSection(),

        const SizedBox(height: 28),

        // Cultural Image Galleries
        const _CulturalGallerySection(),

        const SizedBox(height: 28),

        // Regional Stories & Folklore
        const _RegionalStoriesSection(),

        const SizedBox(height: 28),

        // Language Features Visual Guide (Tone, Pronunciation, Vocabulary)
        const _LanguageFeaturesGuideSection(),

        const SizedBox(height: 28),

        // Traditions section
        const Text(
          'Culture Through Language',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1F2A44),
          ),
        ),
        const SizedBox(height: 12),
        ..._traditions.map(
          (item) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFEAE2D6)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3E8DC),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(item.icon, color: const Color(0xFFC25E3B)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1F2A44),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.subtitle,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF5A6478),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 28),
        const Divider(color: Color(0xFFE3DACB)),
        const SizedBox(height: 12),
        const Center(
          child: Text(
            'Dialora — Celebrating regional dialects and culture.',
            style: TextStyle(fontSize: 12, color: Color(0xFF6B7385)),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildNavPill(int index) {
    final item = _navItems[index];
    final isSelected = _selectedTabIndex == index;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Material(
        color: isSelected ? const Color(0xFF1F2A44) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _selectTab(index),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  item.icon,
                  size: 17,
                  color: isSelected ? Colors.white : const Color(0xFF5A6478),
                ),
                const SizedBox(width: 6),
                Text(
                  item.label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected ? Colors.white : const Color(0xFF1F2A44),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isDesktop = screenWidth >= 1024;
    final isTablet = screenWidth >= 600 && !isDesktop;
    final contentMaxWidth = isDesktop
        ? 1160.0
        : isTablet
        ? 920.0
        : double.infinity;
    final horizontalPadding = isDesktop
        ? 32.0
        : isTablet
        ? 24.0
        : 16.0;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: horizontalPadding,
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                'assets/images/dialora_icon.png',
                width: 34,
                height: 34,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF3B1D8F), Color(0xFF2563EB), Color(0xFF06B6D4)],
                      begin: Alignment.bottomLeft,
                      end: Alignment.topRight,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.graphic_eq_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'Dialora',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
          ],
        ),
        actions: isDesktop
            ? [
                Row(children: List.generate(_navItems.length, _buildNavPill)),
                SizedBox(width: horizontalPadding - 8),
              ]
            : null,
        bottom: isDesktop
            ? const PreferredSize(
                preferredSize: Size.fromHeight(1),
                child: Divider(height: 1, color: Color(0xFFEAE2D6)),
              )
            : PreferredSize(
                preferredSize: const Size.fromHeight(52),
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0xFFEAE2D6)),
                    ),
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                      vertical: 8,
                    ),
                    child: Row(
                      children: List.generate(_navItems.length, _buildNavPill),
                    ),
                  ),
                ),
              ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: contentMaxWidth),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: isDesktop ? 24 : 16,
              ),
              child: _buildActiveTabContent(),
            ),
          ),
        ),
      ),
    );
  }
}

class _HighlightTile extends StatelessWidget {
  const _HighlightTile({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEAE2D6)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Color(0xFFC25E3B),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: Color(0xFF5A6478)),
          ),
        ],
      ),
    );
  }
}

class _DialectCard extends StatelessWidget {
  const _DialectCard({
    required this.dialect,
    required this.isSaved,
    required this.onToggleSave,
    required this.onTap,
  });

  final DialectInfo dialect;
  final bool isSaved;
  final VoidCallback onToggleSave;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFEAE2D6)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 4,
                height: 64,
                decoration: BoxDecoration(
                  color: dialect.accent,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            dialect.name,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1F2A44),
                            ),
                          ),
                        ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          tooltip: isSaved ? 'Remove favorite' : 'Save dialect',
                          onPressed: onToggleSave,
                          icon: Icon(
                            isSaved
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            size: 20,
                            color: isSaved
                                ? dialect.accent
                                : const Color(0xFF8A92A3),
                          ),
                        ),
                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 14,
                          color: Color(0xFF8A92A3),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      dialect.region,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF6B7385),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '"${dialect.greeting}" — ${dialect.meaning}',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: dialect.accent,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      dialect.summary,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF4F586B),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DialectMapIllustration extends StatelessWidget {
  const _DialectMapIllustration({
    required this.dialects,
    required this.onDialectTap,
  });

  final List<DialectInfo> dialects;
  final ValueChanged<DialectInfo> onDialectTap;

  @override
  Widget build(BuildContext context) {
    final pinPositions = <Alignment>[
      const Alignment(0.32, 0.56), // Kongu Tamil
      const Alignment(0.28, -0.32), // Bhojpuri
      const Alignment(-0.22, 0.36), // Konkani
      const Alignment(-0.56, -0.44), // Scots
    ];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF142138).withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.map_rounded, size: 15, color: Color(0xFFF3C6A8)),
              const SizedBox(width: 6),
              const Expanded(
                child: Text(
                  'Regional Dialect Map',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${dialects.length} Regions',
                  style: const TextStyle(
                    color: Color(0xFFD6DCE8),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 230,
            width: double.infinity,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(painter: _DialectMapPainter()),
                  ),
                  ...List.generate(
                    dialects.length.clamp(0, pinPositions.length),
                    (index) {
                      final dialect = dialects[index];
                      return Align(
                        alignment: pinPositions[index],
                        child: _MapRegionPin(
                          label: dialect.name,
                          color: dialect.accent,
                          onTap: () => onDialectTap(dialect),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 6,
            children: dialects.map((dialect) {
              return InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: () => onDialectTap(dialect),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 2,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: dialect.accent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        dialect.name,
                        style: const TextStyle(
                          color: Color(0xFFD6DCE8),
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _MapRegionPin extends StatelessWidget {
  const _MapRegionPin({
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFF0E1A2E).withValues(alpha: 0.88),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color, width: 1.4),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.4),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 5),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DialectMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Ocean / background gradient
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF1A3152), Color(0xFF18435A), Color(0xFF162A44)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), bgPaint);

    // Subtle latitude/longitude grid
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..strokeWidth = 1;
    for (double x = w * 0.16; x < w; x += w * 0.16) {
      canvas.drawLine(Offset(x, 0), Offset(x, h), gridPaint);
    }
    for (double y = h * 0.2; y < h; y += h * 0.2) {
      canvas.drawLine(Offset(0, y), Offset(w, y), gridPaint);
    }

    // Stylized colorful dialect zones
    final scotsZone = Path()
      ..moveTo(w * 0.04, h * 0.14)
      ..quadraticBezierTo(w * 0.26, h * 0.04, w * 0.36, h * 0.22)
      ..quadraticBezierTo(w * 0.40, h * 0.42, w * 0.20, h * 0.44)
      ..quadraticBezierTo(w * 0.02, h * 0.42, w * 0.04, h * 0.14)
      ..close();
    canvas.drawPath(
      scotsZone,
      Paint()..color = const Color(0xFF9C5B84).withValues(alpha: 0.72),
    );
    canvas.drawPath(
      scotsZone,
      Paint()
        ..color = const Color(0xFFF3B7D5).withValues(alpha: 0.38)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    final bhojpuriZone = Path()
      ..moveTo(w * 0.46, h * 0.12)
      ..quadraticBezierTo(w * 0.78, h * 0.04, w * 0.94, h * 0.24)
      ..quadraticBezierTo(w * 0.96, h * 0.44, w * 0.68, h * 0.48)
      ..quadraticBezierTo(w * 0.42, h * 0.46, w * 0.46, h * 0.12)
      ..close();
    canvas.drawPath(
      bhojpuriZone,
      Paint()..color = const Color(0xFF2D8C85).withValues(alpha: 0.75),
    );
    canvas.drawPath(
      bhojpuriZone,
      Paint()
        ..color = const Color(0xFF9CECE4).withValues(alpha: 0.38)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    final konkaniZone = Path()
      ..moveTo(w * 0.18, h * 0.50)
      ..quadraticBezierTo(w * 0.46, h * 0.46, w * 0.54, h * 0.66)
      ..quadraticBezierTo(w * 0.50, h * 0.88, w * 0.24, h * 0.86)
      ..quadraticBezierTo(w * 0.10, h * 0.74, w * 0.18, h * 0.50)
      ..close();
    canvas.drawPath(
      konkaniZone,
      Paint()..color = const Color(0xFF516BC4).withValues(alpha: 0.76),
    );
    canvas.drawPath(
      konkaniZone,
      Paint()
        ..color = const Color(0xFFB5C7FF).withValues(alpha: 0.38)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    final konguZone = Path()
      ..moveTo(w * 0.54, h * 0.54)
      ..quadraticBezierTo(w * 0.86, h * 0.48, w * 0.94, h * 0.72)
      ..quadraticBezierTo(w * 0.90, h * 0.94, w * 0.62, h * 0.92)
      ..quadraticBezierTo(w * 0.46, h * 0.82, w * 0.54, h * 0.54)
      ..close();
    canvas.drawPath(
      konguZone,
      Paint()..color = const Color(0xFFD96D43).withValues(alpha: 0.80),
    );
    canvas.drawPath(
      konguZone,
      Paint()
        ..color = const Color(0xFFFFD0B8).withValues(alpha: 0.42)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    // Connecting cultural routes (curved dotted arcs)
    final routePaint = Paint()
      ..color = const Color(0xFFF6D5A9).withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final routes = [
      (Offset(w * 0.22, h * 0.28), Offset(w * 0.66, h * 0.28)),
      (Offset(w * 0.38, h * 0.68), Offset(w * 0.66, h * 0.74)),
      (Offset(w * 0.66, h * 0.34), Offset(w * 0.66, h * 0.68)),
    ];

    for (final (start, end) in routes) {
      final mid = Offset((start.dx + end.dx) / 2, (start.dy + end.dy) / 2 - 14);
      final path = Path()
        ..moveTo(start.dx, start.dy)
        ..quadraticBezierTo(mid.dx, mid.dy, end.dx, end.dy);
      for (final metric in path.computeMetrics()) {
        double distance = 0;
        while (distance < metric.length) {
          canvas.drawPath(
            metric.extractPath(distance, distance + 5),
            routePaint,
          );
          distance += 10;
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _RegionCategoryCard extends StatelessWidget {
  const _RegionCategoryCard({required this.category, required this.onTap});

  final _RegionCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFEAE2D6)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: category.color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(category.icon, color: category.color, size: 20),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 16,
                    color: category.color,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                category.name,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1F2A44),
                ),
              ),
              const SizedBox(height: 3),
              Text(
                category.subtitle,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF5A6478),
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                category.examples,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: category.color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DialectArchiveCard extends StatelessWidget {
  const _DialectArchiveCard({
    required this.dialect,
    required this.isSaved,
    required this.onToggleSave,
    required this.onTap,
  });

  final DialectInfo dialect;
  final bool isSaved;
  final VoidCallback onToggleSave;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFEAE2D6)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      dialect.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1F2A44),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: dialect.accent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      dialect.family,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: dialect.accent,
                      ),
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    tooltip: isSaved ? 'Remove favorite' : 'Save dialect',
                    onPressed: onToggleSave,
                    icon: Icon(
                      isSaved
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      size: 19,
                      color: isSaved ? dialect.accent : const Color(0xFF8A92A3),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _ArchiveMetaRow(
                icon: Icons.location_on_outlined,
                label: 'Region',
                value: dialect.region,
              ),
              const SizedBox(height: 4),
              _ArchiveMetaRow(
                icon: Icons.translate_rounded,
                label: 'Language',
                value: dialect.language,
              ),
              const SizedBox(height: 4),
              _ArchiveMetaRow(
                icon: Icons.account_tree_outlined,
                label: 'Family',
                value: dialect.family,
              ),
              const SizedBox(height: 12),
              Text(
                dialect.summary,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.45,
                  color: Color(0xFF4F586B),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ArchiveMetaRow extends StatelessWidget {
  const _ArchiveMetaRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 14, color: const Color(0xFF6B7385)),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            '$label: $value',
            style: const TextStyle(fontSize: 12, color: Color(0xFF5A6478)),
          ),
        ),
      ],
    );
  }
}

class _IndiaRegionHotspot {
  const _IndiaRegionHotspot({
    required this.label,
    required this.regionKey,
    required this.statesHint,
    required this.color,
    required this.alignment,
  });

  final String label;
  final String regionKey;
  final String statesHint;
  final Color color;
  final Alignment alignment;
}

const List<_IndiaRegionHotspot> _indiaHotspots = [
  _IndiaRegionHotspot(
    label: 'North',
    regionKey: 'North',
    statesHint: 'UP & Bihar',
    color: Color(0xFF2B6B6A),
    alignment: Alignment(-0.08, -0.42),
  ),
  _IndiaRegionHotspot(
    label: 'West',
    regionKey: 'West',
    statesHint: 'Goa & Maharashtra',
    color: Color(0xFF4A5D9E),
    alignment: Alignment(-0.56, 0.14),
  ),
  _IndiaRegionHotspot(
    label: 'East',
    regionKey: 'East',
    statesHint: 'West Bengal',
    color: Color(0xFFB37B24),
    alignment: Alignment(0.28, -0.02),
  ),
  _IndiaRegionHotspot(
    label: 'Northeast',
    regionKey: 'Northeast',
    statesHint: 'Assam',
    color: Color(0xFF5E7A3C),
    alignment: Alignment(0.76, -0.34),
  ),
  _IndiaRegionHotspot(
    label: 'South',
    regionKey: 'South',
    statesHint: 'Tamil Nadu',
    color: Color(0xFFC25E3B),
    alignment: Alignment(-0.14, 0.68),
  ),
];

class _IndiaRegionalMap extends StatelessWidget {
  const _IndiaRegionalMap({
    required this.selectedRegion,
    required this.onSelectRegion,
  });

  final String? selectedRegion;
  final ValueChanged<String?> onSelectRegion;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFEAE2D6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.map_rounded, size: 18, color: Color(0xFFC25E3B)),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'India Regional Dialect Map',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1F2A44),
                  ),
                ),
              ),
              if (selectedRegion != null)
                TextButton(
                  onPressed: () => onSelectRegion(null),
                  child: const Text('Show All'),
                ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            selectedRegion == null
                ? 'Tap a state or region on the map to filter the Dialect Archive below.'
                : 'Showing dialects for the $selectedRegion region.',
            style: const TextStyle(fontSize: 12, color: Color(0xFF5A6478)),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 270,
            width: double.infinity,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _IndiaMapPainter(selectedRegion: selectedRegion),
                    ),
                  ),
                  ..._indiaHotspots.map((hotspot) {
                    final isSelected = selectedRegion == hotspot.regionKey;
                    return Align(
                      alignment: hotspot.alignment,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () => onSelectRegion(hotspot.regionKey),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? hotspot.color
                                  : Colors.white.withValues(alpha: 0.94),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: hotspot.color,
                                width: isSelected ? 2 : 1.4,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.14),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  hotspot.label,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    color: isSelected
                                        ? Colors.white
                                        : const Color(0xFF1F2A44),
                                  ),
                                ),
                                Text(
                                  hotspot.statesHint,
                                  style: TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w500,
                                    color: isSelected
                                        ? Colors.white.withValues(alpha: 0.9)
                                        : const Color(0xFF5A6478),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _indiaHotspots.map((hotspot) {
              final isSelected = selectedRegion == hotspot.regionKey;
              return ChoiceChip(
                label: Text('${hotspot.label} (${hotspot.statesHint})'),
                selected: isSelected,
                onSelected: (_) => onSelectRegion(hotspot.regionKey),
                selectedColor: hotspot.color,
                backgroundColor: const Color(0xFFFAF6F0),
                side: BorderSide(
                  color: isSelected ? hotspot.color : const Color(0xFFEAE2D6),
                ),
                labelStyle: TextStyle(
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? Colors.white : const Color(0xFF1F2A44),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _IndiaMapPainter extends CustomPainter {
  const _IndiaMapPainter({required this.selectedRegion});

  final String? selectedRegion;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft coastal background
    canvas.drawRect(
      Rect.fromLTWH(0, 0, w, h),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFEEF4F8), Color(0xFFE2EEF5)],
        ).createShader(Rect.fromLTWH(0, 0, w, h)),
    );

    // Subtle sea grid lines
    final gridPaint = Paint()
      ..color = const Color(0xFF1F2A44).withValues(alpha: 0.05)
      ..strokeWidth = 1;
    for (double x = w * 0.2; x < w; x += w * 0.2) {
      canvas.drawLine(Offset(x, 0), Offset(x, h), gridPaint);
    }
    for (double y = h * 0.2; y < h; y += h * 0.2) {
      canvas.drawLine(Offset(0, y), Offset(w, y), gridPaint);
    }

    void drawZone(Path path, Color color, String key) {
      final isSelected = selectedRegion == key;
      final dimmed = selectedRegion != null && !isSelected;
      canvas.drawPath(
        path,
        Paint()
          ..color = color.withValues(
            alpha: isSelected
                ? 0.92
                : dimmed
                ? 0.28
                : 0.68,
          ),
      );
      canvas.drawPath(
        path,
        Paint()
          ..color = Colors.white.withValues(alpha: 0.85)
          ..style = PaintingStyle.stroke
          ..strokeWidth = isSelected ? 2.4 : 1.4,
      );
    }

    // North (J&K, Punjab, Rajasthan-north, UP, Bihar)
    final northPath = Path()
      ..moveTo(w * 0.36, h * 0.06)
      ..lineTo(w * 0.49, h * 0.08)
      ..lineTo(w * 0.50, h * 0.20)
      ..lineTo(w * 0.60, h * 0.28)
      ..lineTo(w * 0.59, h * 0.42)
      ..lineTo(w * 0.34, h * 0.42)
      ..lineTo(w * 0.28, h * 0.24)
      ..close();
    drawZone(northPath, const Color(0xFF2B6B6A), 'North');

    // West (Gujarat, Maharashtra, Goa)
    final westPath = Path()
      ..moveTo(w * 0.20, h * 0.40)
      ..lineTo(w * 0.38, h * 0.42)
      ..lineTo(w * 0.44, h * 0.58)
      ..lineTo(w * 0.36, h * 0.72)
      ..lineTo(w * 0.26, h * 0.62)
      ..lineTo(w * 0.16, h * 0.50)
      ..close();
    drawZone(westPath, const Color(0xFF4A5D9E), 'West');

    // East (West Bengal, Odisha, Jharkhand)
    final eastPath = Path()
      ..moveTo(w * 0.56, h * 0.38)
      ..lineTo(w * 0.72, h * 0.38)
      ..lineTo(w * 0.70, h * 0.58)
      ..lineTo(w * 0.54, h * 0.62)
      ..lineTo(w * 0.48, h * 0.48)
      ..close();
    drawZone(eastPath, const Color(0xFFB37B24), 'East');

    // Northeast (Assam & Seven Sisters)
    final nePath = Path()
      ..moveTo(w * 0.72, h * 0.34)
      ..lineTo(w * 0.88, h * 0.24)
      ..lineTo(w * 0.94, h * 0.34)
      ..lineTo(w * 0.84, h * 0.46)
      ..lineTo(w * 0.74, h * 0.42)
      ..close();
    drawZone(nePath, const Color(0xFF5E7A3C), 'Northeast');

    // South (Karnataka, Kerala, Tamil Nadu, AP, Telangana)
    final southPath = Path()
      ..moveTo(w * 0.34, h * 0.64)
      ..lineTo(w * 0.56, h * 0.62)
      ..lineTo(w * 0.50, h * 0.84)
      ..lineTo(w * 0.42, h * 0.94)
      ..lineTo(w * 0.34, h * 0.84)
      ..close();
    drawZone(southPath, const Color(0xFFC25E3B), 'South');
  }

  @override
  bool shouldRepaint(covariant _IndiaMapPainter oldDelegate) {
    return oldDelegate.selectedRegion != selectedRegion;
  }
}

class DialectDetailPage extends StatefulWidget {
  const DialectDetailPage({
    super.key,
    required this.dialect,
    this.isSaved = false,
    this.onToggleSave,
  });

  final DialectInfo dialect;
  final bool isSaved;
  final VoidCallback? onToggleSave;

  @override
  State<DialectDetailPage> createState() => _DialectDetailPageState();
}

class _DialectDetailPageState extends State<DialectDetailPage> {
  final DialoraAudioService _audioService = DialoraAudioService.instance;
  bool _isSlowMode = false;
  late bool _isSaved = widget.isSaved;

  String get _audioId => 'detail:${widget.dialect.name}';

  @override
  void initState() {
    super.initState();
    _audioService.addListener(_onAudioChanged);
  }

  @override
  void dispose() {
    _audioService.removeListener(_onAudioChanged);
    if (_audioService.activeId == _audioId) {
      _audioService.stop();
    }
    super.dispose();
  }

  void _onAudioChanged() {
    if (!mounted) return;
    setState(() {});
  }

  void _handleToggleSave() {
    setState(() => _isSaved = !_isSaved);
    widget.onToggleSave?.call();
  }

  List<String> _characteristicsFor(DialectInfo dialect) {
    return [
      'Belongs to the ${dialect.family} language family (${dialect.language}).',
      'Commonly spoken across ${dialect.state} and neighboring communities.',
      dialect.summary,
      'Preserves warm regional greetings such as "${dialect.greeting}".',
    ];
  }

  Future<void> _toggleAudio() async {
    final prevState = _audioService.stateFor(_audioId);
    await _audioService.togglePlayPause(
      id: _audioId,
      text: widget.dialect.greeting,
      language: widget.dialect.language,
      slowMode: _isSlowMode,
    );
    if (!mounted) return;
    final nextState = _audioService.stateFor(_audioId);
    String message;
    if (nextState == DialoraPlaybackState.error) {
      message = _audioService.errorMessage ?? 'Unable to play pronunciation.';
    } else if (nextState == DialoraPlaybackState.paused) {
      message = 'Paused ${widget.dialect.name} pronunciation.';
    } else if (nextState == DialoraPlaybackState.playing ||
        nextState == DialoraPlaybackState.loading) {
      message = prevState == DialoraPlaybackState.paused
          ? 'Resuming ${widget.dialect.name} pronunciation.'
          : 'Playing pronunciation (${_isSlowMode ? '0.75x slow' : '1x normal'}): "${widget.dialect.greeting}"';
    } else {
      message = 'Pronunciation stopped.';
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          content: Text(message),
        ),
      );
  }

  Future<void> _stopAudio() async {
    await _audioService.stop();
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          duration: Duration(seconds: 2),
          content: Text('Pronunciation stopped.'),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final dialect = widget.dialect;
    final characteristics = _characteristicsFor(dialect);
    final playbackState = _audioService.stateFor(_audioId);
    final isPlaying = playbackState == DialoraPlaybackState.playing;
    final isLoading = playbackState == DialoraPlaybackState.loading;
    final isPaused = playbackState == DialoraPlaybackState.paused;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          dialect.name,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: TextButton.icon(
              onPressed: _handleToggleSave,
              icon: Icon(
                _isSaved
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                color: _isSaved ? dialect.accent : const Color(0xFF1F2A44),
              ),
              label: Text(
                _isSaved ? 'Saved' : 'Save Dialect',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: _isSaved ? dialect.accent : const Color(0xFF1F2A44),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Heading & Region banner
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [dialect.accent, const Color(0xFF1F2A44)],
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _DetailBadge(label: dialect.language),
                            _DetailBadge(label: dialect.family),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          dialect.name,
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            height: 1.15,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on_rounded,
                              size: 16,
                              color: Color(0xFFF6D5A9),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                '${dialect.region}  •  ${dialect.state}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  // Audio Pronunciation Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFEAE2D6)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.volume_up_rounded,
                              color: dialect.accent,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Text(
                                'Audio Pronunciation',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF1F2A44),
                                ),
                              ),
                            ),
                            ChoiceChip(
                              label: Text(
                                _isSlowMode ? '0.75x Slow' : '1x Normal',
                              ),
                              selected: _isSlowMode,
                              onSelected: (val) =>
                                  setState(() => _isSlowMode = val),
                              visualDensity: VisualDensity.compact,
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          '"${dialect.greeting}"',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: dialect.accent,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          dialect.meaning,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF5A6478),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            FilledButton.icon(
                              onPressed: _toggleAudio,
                              style: FilledButton.styleFrom(
                                backgroundColor: dialect.accent,
                                foregroundColor: Colors.white,
                              ),
                              icon: isLoading
                                  ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : Icon(
                                      isPlaying
                                          ? Icons.pause_rounded
                                          : Icons.play_arrow_rounded,
                                    ),
                              label: Text(
                                isLoading
                                    ? 'Loading...'
                                    : isPlaying
                                    ? 'Pause'
                                    : isPaused
                                    ? 'Resume'
                                    : 'Play Pronunciation',
                              ),
                            ),
                            if (isPlaying || isPaused) ...[
                              const SizedBox(width: 8),
                              IconButton(
                                onPressed: _stopAudio,
                                tooltip: 'Stop Audio',
                                icon: Icon(
                                  Icons.stop_circle_outlined,
                                  color: dialect.accent,
                                ),
                              ),
                            ],
                            const SizedBox(width: 14),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: List.generate(10, (i) {
                                  final heights = [
                                    10.0,
                                    18.0,
                                    14.0,
                                    24.0,
                                    16.0,
                                    22.0,
                                    12.0,
                                    20.0,
                                    14.0,
                                    10.0,
                                  ];
                                  return AnimatedContainer(
                                    duration: const Duration(milliseconds: 250),
                                    margin: const EdgeInsets.only(right: 4),
                                    width: 4,
                                    height: isPlaying ? heights[i] : 8,
                                    decoration: BoxDecoration(
                                      color: isPlaying
                                          ? dialect.accent
                                          : const Color(0xFFDAD3C6),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  // Description
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1F2A44),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFEAE2D6)),
                    ),
                    child: Text(
                      dialect.culturalNote,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.6,
                        color: Color(0xFF3E4759),
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),

                  // Key Characteristics
                  const Text(
                    'Key Characteristics',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1F2A44),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...characteristics.map(
                    (item) => Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFEAE2D6)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_rounded,
                            size: 18,
                            color: dialect.accent,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              item,
                              style: const TextStyle(
                                fontSize: 13.5,
                                height: 1.4,
                                color: Color(0xFF3E4759),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Common Words
                  const Text(
                    'Common Words',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1F2A44),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Regional words and expressions with English meanings.',
                    style: TextStyle(fontSize: 13, color: Color(0xFF5A6478)),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFEAE2D6)),
                    ),
                    child: Column(
                      children: dialect.phrases.map((entry) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: dialect.accent.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  entry['phrase'] ?? '',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: dialect.accent,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 3),
                                  child: Text(
                                    entry['meaning'] ?? '',
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      color: Color(0xFF3E4759),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 28),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CommonWordItem {
  const _CommonWordItem({
    required this.word,
    required this.meaning,
    required this.dialect,
    required this.color,
  });

  final String word;
  final String meaning;
  final String dialect;
  final Color color;
}

const List<_CommonWordItem> _commonWords = [
  _CommonWordItem(
    word: 'Vaanga',
    meaning: 'Welcome / Come in',
    dialect: 'Kongu Tamil',
    color: Color(0xFFC25E3B),
  ),
  _CommonWordItem(
    word: 'Pranaam',
    meaning: 'Respectful greeting',
    dialect: 'Bhojpuri',
    color: Color(0xFF2B6B6A),
  ),
  _CommonWordItem(
    word: 'Boro',
    meaning: 'Good / Well',
    dialect: 'Konkani',
    color: Color(0xFF4A5D9E),
  ),
  _CommonWordItem(
    word: 'Braw',
    meaning: 'Lovely / Fine',
    dialect: 'Scots',
    color: Color(0xFF7B4B6A),
  ),
  _CommonWordItem(
    word: 'Bhalo',
    meaning: 'Good / Doing well',
    dialect: 'Bengali (Rarh)',
    color: Color(0xFFB37B24),
  ),
  _CommonWordItem(
    word: 'Nomoskar',
    meaning: 'Hello / Greetings',
    dialect: 'Assamese (Kamrupi)',
    color: Color(0xFF5E7A3C),
  ),
  _CommonWordItem(
    word: 'Sukriya',
    meaning: 'Thank you',
    dialect: 'Awadhi',
    color: Color(0xFF3A7D6C),
  ),
  _CommonWordItem(
    word: 'Mi bara ahe',
    meaning: 'I am fine',
    dialect: 'Varhadi Marathi',
    color: Color(0xFF3C6382),
  ),
];

class _CommonWordsSection extends StatelessWidget {
  const _CommonWordsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Common Words',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1F2A44),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Everyday regional words paired with their English meanings.',
          style: TextStyle(fontSize: 14, color: Color(0xFF5A6478)),
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 560;
            const spacing = 12.0;
            final cardWidth = isWide
                ? (constraints.maxWidth - spacing) / 2
                : constraints.maxWidth;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: _commonWords.map((item) {
                return SizedBox(
                  width: cardWidth,
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFEAE2D6)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.word,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF1F2A44),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.meaning,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF5A6478),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: item.color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            item.dialect,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: item.color,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}

class _DetailBadge extends StatelessWidget {
  const _DetailBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _ListenSample {
  const _ListenSample({
    required this.id,
    required this.dialect,
    required this.phrase,
    required this.meaning,
    required this.phonetic,
  });

  final String id;
  final DialectInfo dialect;
  final String phrase;
  final String meaning;
  final String phonetic;
}

class _ListenAndLearnSection extends StatefulWidget {
  const _ListenAndLearnSection({
    required this.dialects,
    required this.onOpenDialect,
  });

  final List<DialectInfo> dialects;
  final ValueChanged<DialectInfo> onOpenDialect;

  @override
  State<_ListenAndLearnSection> createState() => _ListenAndLearnSectionState();
}

class _ListenAndLearnSectionState extends State<_ListenAndLearnSection> {
  final DialoraAudioService _audioService = DialoraAudioService.instance;
  String _selectedDialectName = 'All';
  bool _slowMode = false;
  final Set<String> _listenedIds = <String>{};

  late final List<_ListenSample> _samples = widget.dialects
      .map(
        (d) => _ListenSample(
          id: d.name,
          dialect: d,
          phrase: d.greeting,
          meaning: d.meaning,
          phonetic: d.greeting.toLowerCase().replaceAll('?', ''),
        ),
      )
      .toList();

  @override
  void initState() {
    super.initState();
    _audioService.addListener(_onAudioChanged);
  }

  @override
  void dispose() {
    _audioService.removeListener(_onAudioChanged);
    super.dispose();
  }

  void _onAudioChanged() {
    if (!mounted) return;
    setState(() {});
  }

  List<_ListenSample> get _visibleSamples {
    if (_selectedDialectName == 'All') return _samples;
    return _samples
        .where((sample) => sample.dialect.name == _selectedDialectName)
        .toList();
  }

  Future<void> _togglePlay(_ListenSample sample) async {
    final prevState = _audioService.stateFor(sample.id);
    if (prevState == DialoraPlaybackState.idle ||
        prevState == DialoraPlaybackState.error) {
      setState(() => _listenedIds.add(sample.id));
    }

    await _audioService.togglePlayPause(
      id: sample.id,
      text: sample.phrase,
      language: sample.dialect.language,
      slowMode: _slowMode,
    );

    if (!mounted) return;
    final nextState = _audioService.stateFor(sample.id);
    String message;
    if (nextState == DialoraPlaybackState.error) {
      message = _audioService.errorMessage ?? 'Could not play ${sample.dialect.name} audio.';
    } else if (nextState == DialoraPlaybackState.paused) {
      message = 'Paused ${sample.dialect.name} pronunciation.';
    } else if (nextState == DialoraPlaybackState.playing ||
        nextState == DialoraPlaybackState.loading) {
      message = prevState == DialoraPlaybackState.paused
          ? 'Resuming ${sample.dialect.name} pronunciation.'
          : 'Playing ${sample.dialect.name} (${_slowMode ? '0.75x slow' : '1x normal'}): "${sample.phrase}"';
    } else {
      message = 'Stopped ${sample.dialect.name} pronunciation.';
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          content: Text(message),
        ),
      );
  }

  Future<void> _stopSample(_ListenSample sample) async {
    await _audioService.stop();
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          content: Text('Stopped ${sample.dialect.name} pronunciation.'),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final progress = _samples.isEmpty
        ? 0.0
        : _listenedIds.length / _samples.length;
    final visible = _visibleSamples;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header + Speed toggle
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Listen & Learn',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1F2A44),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Tap Play on any sample to hear regional dialect pronunciations and practice along.',
                    style: TextStyle(fontSize: 14, color: Color(0xFF5A6478)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            ChoiceChip(
              label: Text(_slowMode ? '0.75x Slow' : '1x Normal'),
              selected: _slowMode,
              onSelected: (value) => setState(() => _slowMode = value),
              selectedColor: const Color(0xFF1F2A44),
              labelStyle: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: _slowMode ? Colors.white : const Color(0xFF1F2A44),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Progress Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1F2A44),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.headphones_rounded,
                    color: Color(0xFFF3C6A8),
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Listening Progress',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${_listenedIds.length} / ${_samples.length} played',
                    style: const TextStyle(
                      color: Color(0xFFF3C6A8),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 7,
                  backgroundColor: Colors.white.withValues(alpha: 0.16),
                  color: const Color(0xFFC25E3B),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 14),

        // Dialect Filter Chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: ['All', ...widget.dialects.map((d) => d.name)].map((
              name,
            ) {
              final selected = _selectedDialectName == name;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(name),
                  selected: selected,
                  onSelected: (_) =>
                      setState(() => _selectedDialectName = name),
                  selectedColor: const Color(0xFFC25E3B),
                  backgroundColor: Colors.white,
                  side: BorderSide(
                    color: selected
                        ? const Color(0xFFC25E3B)
                        : const Color(0xFFEAE2D6),
                  ),
                  labelStyle: TextStyle(
                    fontSize: 12,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected ? Colors.white : const Color(0xFF1F2A44),
                  ),
                ),
              );
            }).toList(),
          ),
        ),

        const SizedBox(height: 16),

        // Sample Pronunciation Cards
        ...visible.map((sample) {
          final playbackState = _audioService.stateFor(sample.id);
          final isPlaying = playbackState == DialoraPlaybackState.playing;
          final isLoading = playbackState == DialoraPlaybackState.loading;
          final isPaused = playbackState == DialoraPlaybackState.paused;
          final hasError = playbackState == DialoraPlaybackState.error;
          final listened = _listenedIds.contains(sample.id);
          final color = sample.dialect.accent;

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isPlaying ? color : const Color(0xFFEAE2D6),
                width: isPlaying ? 1.6 : 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        sample.dialect.name,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: color,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        sample.dialect.region,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF6B7385),
                        ),
                      ),
                    ),
                    if (listened)
                      Icon(Icons.check_circle_rounded, size: 16, color: color),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  '"${sample.phrase}"',
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1F2A44),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  sample.meaning,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: Color(0xFF5A6478),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Pronounced: /${sample.phonetic}/',
                  style: const TextStyle(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    color: Color(0xFF7B8396),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    FilledButton.icon(
                      onPressed: () => _togglePlay(sample),
                      style: FilledButton.styleFrom(
                        backgroundColor: hasError ? Colors.red.shade700 : color,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                      ),
                      icon: isLoading
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.2,
                                color: Colors.white,
                              ),
                            )
                          : Icon(
                              isPlaying
                                  ? Icons.pause_rounded
                                  : isPaused
                                  ? Icons.play_arrow_rounded
                                  : hasError
                                  ? Icons.refresh_rounded
                                  : Icons.play_arrow_rounded,
                              size: 20,
                            ),
                      label: Text(
                        isLoading
                            ? 'Loading'
                            : isPlaying
                            ? 'Pause'
                            : isPaused
                            ? 'Resume'
                            : hasError
                            ? 'Retry'
                            : 'Play',
                      ),
                    ),
                    if (isPlaying || isPaused) ...[
                      const SizedBox(width: 6),
                      IconButton(
                        onPressed: () => _stopSample(sample),
                        tooltip: 'Stop',
                        icon: Icon(
                          Icons.stop_circle_outlined,
                          color: color,
                          size: 22,
                        ),
                      ),
                    ],
                    const SizedBox(width: 8),
                    Row(
                      children: List.generate(7, (i) {
                        const bars = [8.0, 16.0, 12.0, 20.0, 14.0, 18.0, 9.0];
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          margin: const EdgeInsets.only(right: 3),
                          width: 3.5,
                          height: isPlaying ? bars[i] : 6,
                          decoration: BoxDecoration(
                            color: isPlaying ? color : const Color(0xFFDAD3C6),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        );
                      }),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () => widget.onOpenDialect(sample.dialect),
                      child: const Text('Details'),
                    ),
                  ],
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class _RegionPhraseVariant {
  const _RegionPhraseVariant({
    required this.region,
    required this.dialect,
    required this.expression,
    required this.pronunciation,
    required this.toneNote,
    required this.color,
  });

  final String region;
  final String dialect;
  final String expression;
  final String pronunciation;
  final String toneNote;
  final Color color;
}

class _PhraseComparisonSet {
  const _PhraseComparisonSet({
    required this.englishPhrase,
    required this.variants,
  });

  final String englishPhrase;
  final List<_RegionPhraseVariant> variants;
}

const List<_PhraseComparisonSet> _phraseComparisons = [
  _PhraseComparisonSet(
    englishPhrase: 'How are you?',
    variants: [
      _RegionPhraseVariant(
        region: 'South',
        dialect: 'Kongu Tamil',
        expression: 'Nallaa irukkeengalaa?',
        pronunciation: 'nal-laa i-ruk-keen-ga-laa',
        toneNote: 'Polite plural ending showing warmth and respect.',
        color: Color(0xFFC25E3B),
      ),
      _RegionPhraseVariant(
        region: 'North',
        dialect: 'Bhojpuri',
        expression: 'Kaisan baa?',
        pronunciation: 'kai-san baa',
        toneNote: 'Short, friendly everyday greeting full of warmth.',
        color: Color(0xFF2B6B6A),
      ),
      _RegionPhraseVariant(
        region: 'West',
        dialect: 'Konkani',
        expression: 'Koso asa?',
        pronunciation: 'ko-so a-saa',
        toneNote: 'Casual coastal phrasing often followed by family news.',
        color: Color(0xFF4A5D9E),
      ),
    ],
  ),
  _PhraseComparisonSet(
    englishPhrase: 'Thank you',
    variants: [
      _RegionPhraseVariant(
        region: 'South',
        dialect: 'Kongu Tamil',
        expression: 'Romba nandri',
        pronunciation: 'rom-baa nan-dree',
        toneNote: 'Literally “great gratitude” in everyday courtesy.',
        color: Color(0xFFC25E3B),
      ),
      _RegionPhraseVariant(
        region: 'North',
        dialect: 'Awadhi',
        expression: 'Bahut sukriya',
        pronunciation: 'ba-hut shuk-ri-yaa',
        toneNote: 'Gentle, courtly expression rooted in hospitality.',
        color: Color(0xFF2B6B6A),
      ),
      _RegionPhraseVariant(
        region: 'West',
        dialect: 'Konkani',
        expression: 'Deva borem korum',
        pronunciation: 'de-vaa bo-rem ko-rum',
        toneNote: 'Literally “May God do good to you.”',
        color: Color(0xFF4A5D9E),
      ),
    ],
  ),
  _PhraseComparisonSet(
    englishPhrase: 'Welcome / Hello',
    variants: [
      _RegionPhraseVariant(
        region: 'South',
        dialect: 'Kongu Tamil',
        expression: 'Vaanga, vaanga',
        pronunciation: 'vaan-ga vaan-ga',
        toneNote: 'Repeated warmly to invite guests right inside.',
        color: Color(0xFFC25E3B),
      ),
      _RegionPhraseVariant(
        region: 'East',
        dialect: 'Bengali (Rarh)',
        expression: 'Namaskar',
        pronunciation: 'na-mas-kaar',
        toneNote: 'Graceful literary greeting used across generations.',
        color: Color(0xFFB37B24),
      ),
      _RegionPhraseVariant(
        region: 'Northeast',
        dialect: 'Assamese (Kamrupi)',
        expression: 'Nomoskar',
        pronunciation: 'no-mos-kaar',
        toneNote: 'Rounded vowel sound echoing Brahmaputra folk speech.',
        color: Color(0xFF5E7A3C),
      ),
    ],
  ),
];

class _RegionalPhraseComparisonSection extends StatefulWidget {
  const _RegionalPhraseComparisonSection();

  @override
  State<_RegionalPhraseComparisonSection> createState() =>
      _RegionalPhraseComparisonSectionState();
}

class _RegionalPhraseComparisonSectionState
    extends State<_RegionalPhraseComparisonSection> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final currentSet = _phraseComparisons[_selectedIndex];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF3ECE2),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE5DACB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(
                Icons.compare_arrows_rounded,
                color: Color(0xFFC25E3B),
                size: 22,
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Same Phrase, Three Regions',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1F2A44),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'Compare how a common English phrase sounds across different regional dialects.',
            style: TextStyle(fontSize: 13.5, color: Color(0xFF5A6478)),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(_phraseComparisons.length, (index) {
              final selected = _selectedIndex == index;
              return ChoiceChip(
                label: Text('"${_phraseComparisons[index].englishPhrase}"'),
                selected: selected,
                onSelected: (_) => setState(() => _selectedIndex = index),
                selectedColor: const Color(0xFF1F2A44),
                backgroundColor: Colors.white,
                side: BorderSide(
                  color: selected
                      ? const Color(0xFF1F2A44)
                      : const Color(0xFFEAE2D6),
                ),
                labelStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected ? Colors.white : const Color(0xFF1F2A44),
                ),
              );
            }),
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final isThreeCol = constraints.maxWidth >= 660;
              const spacing = 12.0;
              final cardWidth = isThreeCol
                  ? (constraints.maxWidth - spacing * 2) / 3
                  : constraints.maxWidth;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: currentSet.variants.map((variant) {
                  return SizedBox(
                    width: cardWidth,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFFEAE2D6)),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(height: 5, color: variant.color),
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 9,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: variant.color.withValues(
                                          alpha: 0.12,
                                        ),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Text(
                                        variant.region,
                                        style: TextStyle(
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w700,
                                          color: variant.color,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        variant.dialect,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF5A6478),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  '"${variant.expression}"',
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF1F2A44),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '/${variant.pronunciation}/',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontStyle: FontStyle.italic,
                                    color: variant.color,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  variant.toneNote,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    height: 1.4,
                                    color: Color(0xFF4F586B),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _FlashcardsActivitySection extends StatefulWidget {
  const _FlashcardsActivitySection();

  @override
  State<_FlashcardsActivitySection> createState() =>
      _FlashcardsActivitySectionState();
}

class _FlashcardsActivitySectionState
    extends State<_FlashcardsActivitySection> {
  int _currentIndex = 0;
  bool _showMeaning = false;
  final Set<int> _learnedIndices = <int>{};

  void _flipCard() {
    setState(() => _showMeaning = !_showMeaning);
  }

  void _goToCard(int index) {
    setState(() {
      _currentIndex = index.clamp(0, _commonWords.length - 1);
      _showMeaning = false;
    });
  }

  void _toggleLearned() {
    setState(() {
      if (_learnedIndices.contains(_currentIndex)) {
        _learnedIndices.remove(_currentIndex);
      } else {
        _learnedIndices.add(_currentIndex);
      }
    });
  }

  void _resetDeck() {
    setState(() {
      _currentIndex = 0;
      _showMeaning = false;
      _learnedIndices.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final card = _commonWords[_currentIndex];
    final isLearned = _learnedIndices.contains(_currentIndex);
    final progress = _learnedIndices.length / _commonWords.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Interactive Flashcards',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1F2A44),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Tap a flashcard to reveal the English meaning of each regional word.',
                    style: TextStyle(fontSize: 14, color: Color(0xFF5A6478)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            TextButton.icon(
              onPressed: _resetDeck,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Reset'),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Mastered progress bar
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFEAE2D6)),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  const Text(
                    'Deck Progress',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1F2A44),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${_learnedIndices.length} / ${_commonWords.length} learned',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFC25E3B),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 7,
                  backgroundColor: const Color(0xFFEAE2D6),
                  color: const Color(0xFFC25E3B),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Flip Card
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: GestureDetector(
              onTap: _flipCard,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 260),
                transitionBuilder: (child, animation) =>
                    FadeTransition(opacity: animation, child: child),
                child: Container(
                  key: ValueKey('card_${_currentIndex}_$_showMeaning'),
                  width: double.infinity,
                  height: 250,
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    gradient: _showMeaning
                        ? LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [card.color, const Color(0xFF1F2A44)],
                          )
                        : null,
                    color: _showMeaning ? null : Colors.white,
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(
                      color: _showMeaning
                          ? Colors.transparent
                          : card.color.withValues(alpha: 0.45),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF1F2A44).withValues(alpha: 0.08),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: _showMeaning
                              ? Colors.white.withValues(alpha: 0.18)
                              : card.color.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _showMeaning ? 'ENGLISH MEANING' : card.dialect,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.6,
                            color: _showMeaning ? Colors.white : card.color,
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      Text(
                        _showMeaning ? card.meaning : card.word,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: _showMeaning ? 26 : 34,
                          fontWeight: FontWeight.w800,
                          color: _showMeaning
                              ? Colors.white
                              : const Color(0xFF1F2A44),
                        ),
                      ),
                      if (_showMeaning) ...[
                        const SizedBox(height: 8),
                        Text(
                          '${card.word} • ${card.dialect}',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                      const SizedBox(height: 24),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.touch_app_rounded,
                            size: 16,
                            color: _showMeaning
                                ? Colors.white70
                                : const Color(0xFF6B7385),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _showMeaning
                                ? 'Tap to flip back'
                                : 'Tap to reveal meaning',
                            style: TextStyle(
                              fontSize: 12,
                              color: _showMeaning
                                  ? Colors.white70
                                  : const Color(0xFF6B7385),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Controls
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Row(
              children: [
                OutlinedButton.icon(
                  onPressed: _currentIndex > 0
                      ? () => _goToCard(_currentIndex - 1)
                      : null,
                  icon: const Icon(Icons.chevron_left_rounded),
                  label: const Text('Previous'),
                ),
                const Spacer(),
                Text(
                  '${_currentIndex + 1} / ${_commonWords.length}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF5A6478),
                  ),
                ),
                const Spacer(),
                FilledButton.icon(
                  onPressed: _currentIndex < _commonWords.length - 1
                      ? () => _goToCard(_currentIndex + 1)
                      : null,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF1F2A44),
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.chevron_right_rounded),
                  label: const Text('Next'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: TextButton.icon(
            onPressed: _toggleLearned,
            icon: Icon(
              isLearned
                  ? Icons.check_circle_rounded
                  : Icons.check_circle_outline_rounded,
              color: isLearned
                  ? const Color(0xFF2B6B6A)
                  : const Color(0xFF5A6478),
            ),
            label: Text(
              isLearned ? 'Marked as Learned' : 'Mark as Learned',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: isLearned
                    ? const Color(0xFF2B6B6A)
                    : const Color(0xFF5A6478),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ActivitiesHubSection extends StatefulWidget {
  const _ActivitiesHubSection({this.onQuizCompleted, this.onActivityCompleted});

  final ValueChanged<int>? onQuizCompleted;
  final ValueChanged<String>? onActivityCompleted;

  @override
  State<_ActivitiesHubSection> createState() => _ActivitiesHubSectionState();
}

class _ActivitiesHubSectionState extends State<_ActivitiesHubSection> {
  int _selectedMode = 0; // 0 = Flashcards, 1 = Quiz, 2 = Match Words

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: [
            ChoiceChip(
              avatar: const Icon(Icons.style_rounded, size: 16),
              label: const Text('Flashcards'),
              selected: _selectedMode == 0,
              onSelected: (_) => setState(() => _selectedMode = 0),
              selectedColor: const Color(0xFF1F2A44),
              backgroundColor: Colors.white,
              side: BorderSide(
                color: _selectedMode == 0
                    ? const Color(0xFF1F2A44)
                    : const Color(0xFFEAE2D6),
              ),
              labelStyle: TextStyle(
                fontWeight: FontWeight.w700,
                color: _selectedMode == 0
                    ? Colors.white
                    : const Color(0xFF1F2A44),
              ),
            ),
            ChoiceChip(
              avatar: const Icon(Icons.quiz_rounded, size: 16),
              label: const Text('Quiz'),
              selected: _selectedMode == 1,
              onSelected: (_) => setState(() => _selectedMode = 1),
              selectedColor: const Color(0xFFC25E3B),
              backgroundColor: Colors.white,
              side: BorderSide(
                color: _selectedMode == 1
                    ? const Color(0xFFC25E3B)
                    : const Color(0xFFEAE2D6),
              ),
              labelStyle: TextStyle(
                fontWeight: FontWeight.w700,
                color: _selectedMode == 1
                    ? Colors.white
                    : const Color(0xFF1F2A44),
              ),
            ),
            ChoiceChip(
              avatar: const Icon(Icons.compare_arrows_rounded, size: 16),
              label: const Text('Match Words'),
              selected: _selectedMode == 2,
              onSelected: (_) => setState(() => _selectedMode = 2),
              selectedColor: const Color(0xFF2B6B6A),
              backgroundColor: Colors.white,
              side: BorderSide(
                color: _selectedMode == 2
                    ? const Color(0xFF2B6B6A)
                    : const Color(0xFFEAE2D6),
              ),
              labelStyle: TextStyle(
                fontWeight: FontWeight.w700,
                color: _selectedMode == 2
                    ? Colors.white
                    : const Color(0xFF1F2A44),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        if (_selectedMode == 0)
          const _FlashcardsActivitySection()
        else if (_selectedMode == 1)
          _DialectQuizSection(onQuizCompleted: widget.onQuizCompleted)
        else
          _WordMatchingSection(
            onCompleted: () =>
                widget.onActivityCompleted?.call('Match Words & Meanings'),
          ),
      ],
    );
  }
}

class _QuizQuestion {
  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

const List<_QuizQuestion> _quizQuestions = [
  _QuizQuestion(
    question: 'Which region of India is Kongu Tamil primarily spoken in?',
    options: [
      'Western Tamil Nadu',
      'Lower Assam',
      'Coastal Goa',
      'Eastern Bihar',
    ],
    correctIndex: 0,
    explanation: 'Kongu Tamil is spoken across Coimbatore, Erode, Tiruppur, and Salem in western Tamil Nadu.',
  ),
  _QuizQuestion(
    question:
        'Which language family does Tamil (including Kongu Tamil) belong to?',
    options: ['Indo-Aryan', 'Dravidian', 'Germanic', 'Austroasiatic'],
    correctIndex: 1,
    explanation:
        'Tamil is a classical language of the Dravidian language family.',
  ),
  _QuizQuestion(
    question: 'What does the Bhojpuri greeting "Pranaam, kaisan baa?" mean?',
    options: [
      'Thank you very much',
      'Where is the market?',
      'Greetings, how are things?',
      'Have a safe journey',
    ],
    correctIndex: 2,
    explanation:
        '"Kaisan baa?" is a warm everyday way to ask how things are going.',
  ),
  _QuizQuestion(
    question: 'Which dialect is closely tied to Bihu celebrations in Assam?',
    options: ['Varhadi Marathi', 'Assamese (Kamrupi)', 'Konkani', 'Scots'],
    correctIndex: 1,
    explanation: 'Kamrupi Assamese is spoken in lower Assam (Northeast India) and echoes Bihu folk traditions.',
  ),
  _QuizQuestion(
    question:
        'Which coastal western region is famous for the Konkani language?',
    options: [
      'Lowland Scotland',
      'Awadh, Uttar Pradesh',
      'Goa & Coastal Karnataka',
      'Western Bengal',
    ],
    correctIndex: 2,
    explanation: 'Konkani is widely spoken along India’s western coast in Goa and coastal Karnataka.',
  ),
];

class _DialectQuizSection extends StatefulWidget {
  const _DialectQuizSection({this.onQuizCompleted});

  final ValueChanged<int>? onQuizCompleted;

  @override
  State<_DialectQuizSection> createState() => _DialectQuizSectionState();
}

class _DialectQuizSectionState extends State<_DialectQuizSection> {
  int _questionIndex = 0;
  int? _selectedOption;
  int _score = 0;
  bool _quizFinished = false;

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final question = _quizQuestions[_questionIndex];
    setState(() {
      _selectedOption = index;
      if (index == question.correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_questionIndex < _quizQuestions.length - 1) {
      setState(() {
        _questionIndex++;
        _selectedOption = null;
      });
    } else {
      widget.onQuizCompleted?.call(_score);
      setState(() => _quizFinished = true);
    }
  }

  void _retakeQuiz() {
    setState(() {
      _questionIndex = 0;
      _selectedOption = null;
      _score = 0;
      _quizFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_quizFinished) {
      final percent = ((_score / _quizQuestions.length) * 100).round();
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFEAE2D6)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFC25E3B).withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.emoji_events_rounded,
                size: 40,
                color: Color(0xFFC25E3B),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Quiz Complete!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1F2A44),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'You scored $_score out of ${_quizQuestions.length} ($percent%)',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF5A6478),
              ),
            ),
            const SizedBox(height: 22),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                FilledButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ResultsSummaryPage(
                          latestQuizScore: _score,
                          totalQuestions: _quizQuestions.length,
                          quizScores: [_score],
                          completedActivities: const ['Dialect & Region Quiz'],
                          savedDialects: const [],
                        ),
                      ),
                    );
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFC25E3B),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                  ),
                  icon: const Icon(Icons.assessment_rounded),
                  label: const Text('View Full Results'),
                ),
                OutlinedButton.icon(
                  onPressed: _retakeQuiz,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                  ),
                  icon: const Icon(Icons.replay_rounded),
                  label: const Text('Retake Quiz'),
                ),
              ],
            ),
          ],
        ),
      );
    }

    final question = _quizQuestions[_questionIndex];
    final progress = (_questionIndex + 1) / _quizQuestions.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dialect & Region Quiz',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1F2A44),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Test your knowledge of regional dialects, greetings, and language families.',
                    style: TextStyle(fontSize: 14, color: Color(0xFF5A6478)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF1F2A44),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Score: $_score',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 7,
            backgroundColor: const Color(0xFFEAE2D6),
            color: const Color(0xFFC25E3B),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Question ${_questionIndex + 1} of ${_quizQuestions.length}',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF5A6478),
          ),
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xFFEAE2D6)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                question.question,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1F2A44),
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 18),
              ...List.generate(question.options.length, (index) {
                final option = question.options[index];
                final answered = _selectedOption != null;
                final isSelected = _selectedOption == index;
                final isCorrect = index == question.correctIndex;

                Color borderColor = const Color(0xFFEAE2D6);
                Color bgColor = const Color(0xFFFAF6F0);
                IconData? statusIcon;
                Color iconColor = const Color(0xFF5A6478);

                if (answered) {
                  if (isCorrect) {
                    borderColor = const Color(0xFF2B6B6A);
                    bgColor = const Color(0xFFE7F4F2);
                    statusIcon = Icons.check_circle_rounded;
                    iconColor = const Color(0xFF2B6B6A);
                  } else if (isSelected) {
                    borderColor = const Color(0xFFC25E3B);
                    bgColor = const Color(0xFFFCEEE9);
                    statusIcon = Icons.cancel_rounded;
                    iconColor = const Color(0xFFC25E3B);
                  }
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(14),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: answered ? null : () => _selectOption(index),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: borderColor,
                            width: answered && (isCorrect || isSelected)
                                ? 1.8
                                : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                option,
                                style: const TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1F2A44),
                                ),
                              ),
                            ),
                            if (statusIcon != null)
                              Icon(statusIcon, size: 20, color: iconColor),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
              if (_selectedOption != null) ...[
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3ECE2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    question.explanation,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.45,
                      color: Color(0xFF3E4759),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton.icon(
                    onPressed: _nextQuestion,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFC25E3B),
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.arrow_forward_rounded),
                    label: Text(
                      _questionIndex < _quizQuestions.length - 1
                          ? 'Next Question'
                          : 'See Results',
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _MatchPair {
  const _MatchPair({
    required this.word,
    required this.meaning,
    required this.dialect,
    required this.color,
  });

  final String word;
  final String meaning;
  final String dialect;
  final Color color;
}

const List<_MatchPair> _matchPairs = [
  _MatchPair(
    word: 'Vaanga',
    meaning: 'Welcome / Come in',
    dialect: 'Kongu Tamil',
    color: Color(0xFFC25E3B),
  ),
  _MatchPair(
    word: 'Pranaam',
    meaning: 'Respectful greeting',
    dialect: 'Bhojpuri',
    color: Color(0xFF2B6B6A),
  ),
  _MatchPair(
    word: 'Boro',
    meaning: 'Good / Well',
    dialect: 'Konkani',
    color: Color(0xFF4A5D9E),
  ),
  _MatchPair(
    word: 'Braw',
    meaning: 'Lovely / Fine',
    dialect: 'Scots',
    color: Color(0xFF7B4B6A),
  ),
  _MatchPair(
    word: 'Sukriya',
    meaning: 'Thank you',
    dialect: 'Awadhi',
    color: Color(0xFF3A7D6C),
  ),
];

class _WordMatchingSection extends StatefulWidget {
  const _WordMatchingSection({this.onCompleted});

  final VoidCallback? onCompleted;

  @override
  State<_WordMatchingSection> createState() => _WordMatchingSectionState();
}

class _WordMatchingSectionState extends State<_WordMatchingSection> {
  // Fixed shuffled order so meanings never mirror words row-by-row.
  static const List<int> _meaningOrder = [3, 0, 4, 1, 2];

  int? _selectedWordIndex;
  final Set<int> _matchedIndices = <int>{};
  String _feedback =
      'Tap a regional word on the left, then its English meaning on the right.';
  bool _isErrorFeedback = false;

  void _tapWord(int index) {
    if (_matchedIndices.contains(index)) return;
    setState(() {
      _selectedWordIndex = index;
      _feedback =
          'Now tap the English meaning for "${_matchPairs[index].word}".';
      _isErrorFeedback = false;
    });
  }

  void _tapMeaning(int pairIndex) {
    if (_matchedIndices.contains(pairIndex)) return;
    if (_selectedWordIndex == null) {
      setState(() {
        _feedback = 'Select a regional word on the left first.';
        _isErrorFeedback = false;
      });
      return;
    }

    if (_selectedWordIndex == pairIndex) {
      setState(() {
        _matchedIndices.add(pairIndex);
        _selectedWordIndex = null;
        _isErrorFeedback = false;
        _feedback = _matchedIndices.length == _matchPairs.length
            ? 'All pairs matched! Great job!'
            : 'Matched "${_matchPairs[pairIndex].word}" correctly!';
      });
      if (_matchedIndices.length == _matchPairs.length) {
        widget.onCompleted?.call();
      }
    } else {
      final chosenWord = _matchPairs[_selectedWordIndex!].word;
      setState(() {
        _selectedWordIndex = null;
        _isErrorFeedback = true;
        _feedback = '"$chosenWord" does not match that meaning. Try again!';
      });
    }
  }

  void _resetGame() {
    setState(() {
      _selectedWordIndex = null;
      _matchedIndices.clear();
      _isErrorFeedback = false;
      _feedback = 'Tap a regional word on the left, then its English meaning on the right.';
    });
  }

  @override
  Widget build(BuildContext context) {
    final progress = _matchedIndices.length / _matchPairs.length;
    final allDone = _matchedIndices.length == _matchPairs.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Match Words & Meanings',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1F2A44),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Pair each regional word with its correct English meaning.',
                    style: TextStyle(fontSize: 14, color: Color(0xFF5A6478)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            TextButton.icon(
              onPressed: _resetGame,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Reset'),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: _isErrorFeedback
                ? const Color(0xFFFCEEE9)
                : allDone
                ? const Color(0xFFE7F4F2)
                : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _isErrorFeedback
                  ? const Color(0xFFC25E3B)
                  : allDone
                  ? const Color(0xFF2B6B6A)
                  : const Color(0xFFEAE2D6),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _feedback,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: _isErrorFeedback
                            ? const Color(0xFFC25E3B)
                            : const Color(0xFF1F2A44),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${_matchedIndices.length} / ${_matchPairs.length}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF2B6B6A),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor: const Color(0xFFEAE2D6),
                  color: const Color(0xFF2B6B6A),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, constraints) {
            final wordsColumn = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Regional Words',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF5A6478),
                  ),
                ),
                const SizedBox(height: 10),
                ...List.generate(_matchPairs.length, (index) {
                  final pair = _matchPairs[index];
                  final isMatched = _matchedIndices.contains(index);
                  final isSelected = _selectedWordIndex == index;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Material(
                      color: isMatched
                          ? const Color(0xFFE7F4F2)
                          : isSelected
                          ? const Color(0xFF1F2A44)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: isMatched ? null : () => _tapWord(index),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isMatched
                                  ? const Color(0xFF2B6B6A)
                                  : isSelected
                                  ? const Color(0xFF1F2A44)
                                  : const Color(0xFFEAE2D6),
                              width: isSelected || isMatched ? 1.6 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      pair.word,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                        color: isSelected
                                            ? Colors.white
                                            : const Color(0xFF1F2A44),
                                      ),
                                    ),
                                    Text(
                                      pair.dialect,
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: isSelected
                                            ? Colors.white70
                                            : pair.color,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (isMatched)
                                const Icon(
                                  Icons.check_circle_rounded,
                                  size: 18,
                                  color: Color(0xFF2B6B6A),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            );

            final meaningsColumn = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'English Meanings',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF5A6478),
                  ),
                ),
                const SizedBox(height: 10),
                ..._meaningOrder.map((pairIndex) {
                  final pair = _matchPairs[pairIndex];
                  final isMatched = _matchedIndices.contains(pairIndex);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Material(
                      color: isMatched ? const Color(0xFFE7F4F2) : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: isMatched ? null : () => _tapMeaning(pairIndex),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 19,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isMatched
                                  ? const Color(0xFF2B6B6A)
                                  : const Color(0xFFEAE2D6),
                              width: isMatched ? 1.6 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  pair.meaning,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF1F2A44),
                                  ),
                                ),
                              ),
                              if (isMatched)
                                const Icon(
                                  Icons.check_circle_rounded,
                                  size: 18,
                                  color: Color(0xFF2B6B6A),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            );

            if (constraints.maxWidth < 460) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  wordsColumn,
                  const SizedBox(height: 16),
                  meaningsColumn,
                ],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: wordsColumn),
                const SizedBox(width: 12),
                Expanded(child: meaningsColumn),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _LearningTopic {
  const _LearningTopic({
    required this.title,
    required this.subtitle,
    required this.totalLessons,
    required this.initialCompleted,
    required this.icon,
    required this.color,
  });

  final String title;
  final String subtitle;
  final int totalLessons;
  final int initialCompleted;
  final IconData icon;
  final Color color;
}

const List<_LearningTopic> _learningTopics = [
  _LearningTopic(
    title: 'Greetings & Hospitality',
    subtitle: 'Everyday welcomes across North, South, East & West',
    totalLessons: 4,
    initialCompleted: 4,
    icon: Icons.waving_hand_rounded,
    color: Color(0xFFC25E3B),
  ),
  _LearningTopic(
    title: 'Regional Dialect Archive',
    subtitle: 'Read language family notes and cultural summaries',
    totalLessons: 8,
    initialCompleted: 5,
    icon: Icons.menu_book_rounded,
    color: Color(0xFF2B6B6A),
  ),
  _LearningTopic(
    title: 'Listen & Learn Audio',
    subtitle: 'Practice pronunciation with sample dialect clips',
    totalLessons: 8,
    initialCompleted: 3,
    icon: Icons.headphones_rounded,
    color: Color(0xFF4A5D9E),
  ),
  _LearningTopic(
    title: 'Flashcards Mastery',
    subtitle: 'Recall regional words and their English meanings',
    totalLessons: 8,
    initialCompleted: 4,
    icon: Icons.style_rounded,
    color: Color(0xFFB37B24),
  ),
  _LearningTopic(
    title: 'Dialect & Region Quiz',
    subtitle: 'Answer multiple-choice heritage questions',
    totalLessons: 5,
    initialCompleted: 2,
    icon: Icons.quiz_rounded,
    color: Color(0xFF5E7A3C),
  ),
];

class _MyRecordSection extends StatefulWidget {
  const _MyRecordSection({
    required this.savedDialects,
    required this.completedActivities,
    required this.quizScores,
    required this.onOpenDialect,
    required this.onRemoveSaved,
  });

  final List<DialectInfo> savedDialects;
  final List<String> completedActivities;
  final List<int> quizScores;
  final ValueChanged<DialectInfo> onOpenDialect;
  final ValueChanged<DialectInfo> onRemoveSaved;

  @override
  State<_MyRecordSection> createState() => _MyRecordSectionState();
}

class _MyRecordSectionState extends State<_MyRecordSection> {
  late List<int> _completedCounts = _learningTopics
      .map((topic) => topic.initialCompleted)
      .toList();

  void _incrementTopic(int index) {
    final topic = _learningTopics[index];
    if (_completedCounts[index] >= topic.totalLessons) return;
    setState(() => _completedCounts[index]++);
  }

  void _resetAll() {
    setState(() {
      _completedCounts = List<int>.filled(_learningTopics.length, 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    final totalLessons = _learningTopics.fold<int>(
      0,
      (sum, topic) => sum + topic.totalLessons,
    );
    final totalDone = _completedCounts.fold<int>(0, (sum, val) => sum + val);
    final overallProgress = totalLessons == 0 ? 0.0 : totalDone / totalLessons;
    final overallPercent = (overallProgress * 100).round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'My Record',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1F2A44),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Track how much of each learning topic you have completed.',
                    style: TextStyle(fontSize: 14, color: Color(0xFF5A6478)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            TextButton.icon(
              onPressed: _resetAll,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Reset'),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Overall Completion Progress Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1F2A44), Color(0xFF283A5E)],
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Overall Learning Progress',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    '$overallPercent%',
                    style: const TextStyle(
                      color: Color(0xFFF3C6A8),
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '$totalDone of $totalLessons lessons completed across ${_learningTopics.length} topics',
                style: const TextStyle(
                  color: Color(0xFFD6DCE8),
                  fontSize: 12.5,
                ),
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: overallProgress,
                  minHeight: 10,
                  backgroundColor: Colors.white.withValues(alpha: 0.16),
                  color: const Color(0xFFC25E3B),
                ),
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ResultsSummaryPage(
                          latestQuizScore: widget.quizScores.isEmpty
                              ? 0
                              : widget.quizScores.last,
                          totalQuestions: _quizQuestions.length,
                          quizScores: widget.quizScores,
                          completedActivities: widget.completedActivities,
                          savedDialects: widget.savedDialects,
                          overallCompletionPercent: overallPercent,
                        ),
                      ),
                    );
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFC25E3B),
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.assessment_rounded, size: 18),
                  label: const Text('View Results Summary'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Saved Dialects section
        Row(
          children: [
            const Text(
              'Saved Dialects',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1F2A44),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFC25E3B).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                '${widget.savedDialects.length}',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFC25E3B),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (widget.savedDialects.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFEAE2D6)),
            ),
            child: const Text(
              'No saved dialects yet. Tap Save Dialect on any dialect page or card to bookmark it here.',
              style: TextStyle(fontSize: 13, color: Color(0xFF5A6478)),
            ),
          )
        else
          ...widget.savedDialects.map(
            (dialect) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFEAE2D6)),
              ),
              child: ListTile(
                onTap: () => widget.onOpenDialect(dialect),
                leading: CircleAvatar(
                  backgroundColor: dialect.accent.withValues(alpha: 0.14),
                  child: Icon(Icons.bookmark_rounded, color: dialect.accent),
                ),
                title: Text(
                  dialect.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F2A44),
                  ),
                ),
                subtitle: Text(
                  '${dialect.region} • ${dialect.family}',
                  style: const TextStyle(fontSize: 12),
                ),
                trailing: IconButton(
                  tooltip: 'Remove favorite',
                  icon: const Icon(Icons.close_rounded, size: 18),
                  onPressed: () => widget.onRemoveSaved(dialect),
                ),
              ),
            ),
          ),

        const SizedBox(height: 22),

        // Completed Activities section
        Row(
          children: [
            const Text(
              'Completed Activities',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1F2A44),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFF2B6B6A).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                '${widget.completedActivities.length}',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2B6B6A),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (widget.completedActivities.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFEAE2D6)),
            ),
            child: const Text(
              'Complete flashcards, word matching, or a quiz to see them listed here.',
              style: TextStyle(fontSize: 13, color: Color(0xFF5A6478)),
            ),
          )
        else
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: widget.completedActivities.map((activity) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFEAE2D6)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.check_circle_rounded,
                      size: 18,
                      color: Color(0xFF2B6B6A),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      activity,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1F2A44),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),

        const SizedBox(height: 22),

        // Quiz Scores section
        const Text(
          'Quiz Scores',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1F2A44),
          ),
        ),
        const SizedBox(height: 10),
        if (widget.quizScores.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFEAE2D6)),
            ),
            child: const Text(
              'No quiz attempts yet. Head to Activities → Quiz to test your knowledge!',
              style: TextStyle(fontSize: 13, color: Color(0xFF5A6478)),
            ),
          )
        else
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFEAE2D6)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.emoji_events_rounded,
                      color: Color(0xFFC25E3B),
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Best Score: ${widget.quizScores.reduce((a, b) => a > b ? a : b)} / ${_quizQuestions.length}',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1F2A44),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${widget.quizScores.length} ${widget.quizScores.length == 1 ? 'Attempt' : 'Attempts'}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF5A6478),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 22, color: Color(0xFFEAE2D6)),
                ...List.generate(widget.quizScores.length, (i) {
                  final score = widget.quizScores[i];
                  final pct = ((score / _quizQuestions.length) * 100).round();
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Text(
                          'Attempt ${i + 1}',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF5A6478),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '$score / ${_quizQuestions.length} ($pct%)',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1F2A44),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),

        const SizedBox(height: 22),

        const Text(
          'Topic Completion',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1F2A44),
          ),
        ),
        const SizedBox(height: 12),

        ...List.generate(_learningTopics.length, (index) {
          final topic = _learningTopics[index];
          final done = _completedCounts[index];
          final progress = done / topic.totalLessons;
          final percent = (progress * 100).round();
          final isComplete = done >= topic.totalLessons;

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFEAE2D6)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: topic.color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(topic.icon, color: topic.color, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            topic.title,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1F2A44),
                            ),
                          ),
                          Text(
                            topic.subtitle,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF5A6478),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '$percent%',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: topic.color,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: const Color(0xFFEAE2D6),
                    color: topic.color,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      '$done / ${topic.totalLessons} completed',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF5A6478),
                      ),
                    ),
                    const Spacer(),
                    if (isComplete)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.check_circle_rounded,
                            size: 16,
                            color: topic.color,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Completed',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: topic.color,
                            ),
                          ),
                        ],
                      )
                    else
                      TextButton.icon(
                        onPressed: () => _incrementTopic(index),
                        icon: const Icon(Icons.add_rounded, size: 16),
                        label: const Text('+1 Lesson'),
                      ),
                  ],
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class _DialectFact {
  const _DialectFact({
    required this.title,
    required this.fact,
    required this.tag,
    required this.icon,
    required this.color,
  });

  final String title;
  final String fact;
  final String tag;
  final IconData icon;
  final Color color;
}

const List<_DialectFact> _dialectFacts = [
  _DialectFact(
    title: 'Over 19,500 Spoken Tongues',
    fact: 'India’s census records more than 19,500 distinct mother tongues and dialects, shaped by centuries of migration, trade, and geography.',
    tag: 'Diversity',
    icon: Icons.public_rounded,
    color: Color(0xFFC25E3B),
  ),
  _DialectFact(
    title: 'Polite Melodic Endings',
    fact: 'Kongu Tamil is widely admired for softening everyday requests with respectful plural endings like "-nga", turning simple questions into warm welcomes.',
    tag: 'South',
    icon: Icons.record_voice_over_rounded,
    color: Color(0xFF2B6B6A),
  ),
  _DialectFact(
    title: 'Folk Songs Carry History',
    fact: 'Bhojpuri and Awadhi preserved centuries of seasonal farming vocabulary, festival stories, and oral poetry long before printed books reached villages.',
    tag: 'North',
    icon: Icons.music_note_rounded,
    color: Color(0xFFB37B24),
  ),
  _DialectFact(
    title: 'Coastal Spice-Trade Blends',
    fact: 'Konkani absorbed words from Portuguese, Marathi, and Kannada across coastal harbors, creating a rhythmic dialect uniquely tied to sea and kitchen culture.',
    tag: 'West',
    icon: Icons.waves_rounded,
    color: Color(0xFF4A5D9E),
  ),
];

class _DidYouKnowSection extends StatelessWidget {
  const _DidYouKnowSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFEAE2D6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: const Color(0xFFC25E3B).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.lightbulb_rounded,
                  color: Color(0xFFC25E3B),
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'Did You Know?',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1F2A44),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'Interesting facts about regional dialects and how communities keep them alive.',
            style: TextStyle(fontSize: 13.5, color: Color(0xFF5A6478)),
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final isTwoCol = constraints.maxWidth >= 600;
              const spacing = 12.0;
              final cardWidth = isTwoCol
                  ? (constraints.maxWidth - spacing) / 2
                  : constraints.maxWidth;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: _dialectFacts.map((item) {
                  return SizedBox(
                    width: cardWidth,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFAF6F0),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFEAE2D6)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(item.icon, size: 18, color: item.color),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: item.color.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  item.tag,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: item.color,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1F2A44),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.fact,
                            style: const TextStyle(
                              fontSize: 12.5,
                              height: 1.45,
                              color: Color(0xFF4F586B),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _TimelineStage {
  const _TimelineStage({
    required this.era,
    required this.title,
    required this.description,
    required this.sampleWord,
  });

  final String era;
  final String title;
  final String description;
  final String sampleWord;
}

class _DialectTimelineData {
  const _DialectTimelineData({
    required this.dialectName,
    required this.color,
    required this.stages,
  });

  final String dialectName;
  final Color color;
  final List<_TimelineStage> stages;
}

const List<_DialectTimelineData> _dialectTimelines = [
  _DialectTimelineData(
    dialectName: 'Kongu Tamil',
    color: Color(0xFFC25E3B),
    stages: [
      _TimelineStage(
        era: '300 BCE – 300 CE',
        title: 'Sangam Roots',
        description: 'Early poetic Tamil established agrarian and trade vocabulary across the western Kongu Nadu plains.',
        sampleWord: '“Naadu” (region / land)',
      ),
      _TimelineStage(
        era: '900 – 1400 CE',
        title: 'Medieval Hospitality Speech',
        description: 'Temple towns and weaving guilds fostered gentle, courteous endings that distinguished Kongu speech.',
        sampleWord: '“Vaanga” (warm welcome)',
      ),
      _TimelineStage(
        era: '1800s',
        title: 'Regional Consolidation',
        description: 'Coimbatore, Erode, and Salem grew into commercial hubs, carrying local idioms into everyday markets.',
        sampleWord: '“Ennaanga?” (polite yes)',
      ),
      _TimelineStage(
        era: 'Today',
        title: 'Modern Media & Pride',
        description: 'Cinema, podcasts, and social media celebrate Kongu Tamil’s melodic tone across younger generations.',
        sampleWord: '“Nallaa irukkeengalaa?”',
      ),
    ],
  ),
  _DialectTimelineData(
    dialectName: 'Bhojpuri',
    color: Color(0xFF2B6B6A),
    stages: [
      _TimelineStage(
        era: '600 – 1000 CE',
        title: 'Prakrit & Apabhramsa Origins',
        description: 'Evolved from eastern Indo-Aryan Prakrit dialects spoken along the fertile Gangetic plains.',
        sampleWord: '“Baa” (is / exists)',
      ),
      _TimelineStage(
        era: '1400 – 1700 CE',
        title: 'Bhakti & Folk Traditions',
        description: 'Saint-poets and seasonal harvest songs spread expressive idioms from village to village.',
        sampleWord: '“Pranaam” (greeting)',
      ),
      _TimelineStage(
        era: '1800s – 1900s',
        title: 'Global Diaspora Journeys',
        description: 'Speakers carried Bhojpuri music and storytelling to Mauritius, Fiji, Suriname, and the Caribbean.',
        sampleWord: '“Aawa, baitha”',
      ),
      _TimelineStage(
        era: 'Today',
        title: 'Vibrant Cinema & Digital Voice',
        description: 'Film, folk fusion, and online creators keep Bhojpuri thriving across India and worldwide communities.',
        sampleWord: '“Kaisan baa?”',
      ),
    ],
  ),
];

class _DialectTimelineSection extends StatefulWidget {
  const _DialectTimelineSection();

  @override
  State<_DialectTimelineSection> createState() =>
      _DialectTimelineSectionState();
}

class _DialectTimelineSectionState extends State<_DialectTimelineSection> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final data = _dialectTimelines[_selectedIndex];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFEAE2D6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: data.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.timeline_rounded,
                  color: data.color,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'How Dialects Evolved',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1F2A44),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'A visual timeline showing how regional speech developed and changed over time.',
            style: TextStyle(fontSize: 13.5, color: Color(0xFF5A6478)),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(_dialectTimelines.length, (index) {
              final item = _dialectTimelines[index];
              final selected = _selectedIndex == index;
              return ChoiceChip(
                label: Text(item.dialectName),
                selected: selected,
                onSelected: (_) => setState(() => _selectedIndex = index),
                selectedColor: item.color,
                backgroundColor: const Color(0xFFFAF6F0),
                side: BorderSide(
                  color: selected ? item.color : const Color(0xFFEAE2D6),
                ),
                labelStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected ? Colors.white : const Color(0xFF1F2A44),
                ),
              );
            }),
          ),
          const SizedBox(height: 20),
          ...List.generate(data.stages.length, (index) {
            final stage = data.stages[index];
            final isLast = index == data.stages.length - 1;

            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: 28,
                    child: Column(
                      children: [
                        Container(
                          width: 14,
                          height: 14,
                          margin: const EdgeInsets.only(top: 6),
                          decoration: BoxDecoration(
                            color: data.color,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: data.color.withValues(alpha: 0.3),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                        if (!isLast)
                          Expanded(
                            child: Container(
                              width: 2.5,
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              color: data.color.withValues(alpha: 0.28),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.only(bottom: isLast ? 0 : 14),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFAF6F0),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFEAE2D6)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: data.color.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              stage.era,
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: data.color,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            stage.title,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1F2A44),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            stage.description,
                            style: const TextStyle(
                              fontSize: 12.5,
                              height: 1.45,
                              color: Color(0xFF4F586B),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            stage.sampleWord,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              fontStyle: FontStyle.italic,
                              color: data.color,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _GalleryItem {
  const _GalleryItem({
    required this.title,
    required this.category,
    required this.region,
    required this.description,
    required this.icon,
    required this.gradientStart,
    required this.gradientEnd,
  });

  final String title;
  final String category; // Clothing, Festivals, Foods, Symbols
  final String region;
  final String description;
  final IconData icon;
  final Color gradientStart;
  final Color gradientEnd;
}

const List<_GalleryItem> _culturalGalleryItems = [
  _GalleryItem(
    title: 'Kanchipuram Silk & Veshti',
    category: 'Clothing',
    region: 'South',
    description: 'Woven with rich zari borders, worn during temple festivals, weddings, and family gatherings across Tamil Nadu.',
    icon: Icons.checkroom_rounded,
    gradientStart: Color(0xFFC25E3B),
    gradientEnd: Color(0xFF7D2E2A),
  ),
  _GalleryItem(
    title: 'Pongal Harvest Festival',
    category: 'Festivals',
    region: 'South',
    description: 'Four-day harvest celebration featuring kolam artwork, sweet rice cooked in clay pots, and heartfelt thanks to nature.',
    icon: Icons.celebration_rounded,
    gradientStart: Color(0xFFD9822B),
    gradientEnd: Color(0xFFA84C24),
  ),
  _GalleryItem(
    title: 'Banarasi Silk & Kurta',
    category: 'Clothing',
    region: 'North',
    description: 'Fine brocade craftsmanship from Uttar Pradesh celebrated across North Indian ceremonies and folk performances.',
    icon: Icons.checkroom_rounded,
    gradientStart: Color(0xFF2B6B6A),
    gradientEnd: Color(0xFF1A3E4C),
  ),
  _GalleryItem(
    title: 'Litti Chokha & Sattu',
    category: 'Foods',
    region: 'North',
    description: 'Smoky roasted dough balls paired with spiced mashed vegetables, a beloved staple across Bihar and eastern UP.',
    icon: Icons.restaurant_rounded,
    gradientStart: Color(0xFF8E5A2B),
    gradientEnd: Color(0xFF5C3419),
  ),
  _GalleryItem(
    title: 'Durga Puja & Dhunuchi',
    category: 'Festivals',
    region: 'East',
    description: 'Vibrant autumn festival uniting art pandals, rhythmic dhak drums, and Bengali literary gatherings.',
    icon: Icons.celebration_rounded,
    gradientStart: Color(0xFFB37B24),
    gradientEnd: Color(0xFF7A4519),
  ),
  _GalleryItem(
    title: 'Coastal Fish Curry & Rice',
    category: 'Foods',
    region: 'West',
    description: 'Fragrant coconut, kokum, and local spices reflecting Goa’s maritime heritage and Konkani kitchen traditions.',
    icon: Icons.restaurant_rounded,
    gradientStart: Color(0xFF4A5D9E),
    gradientEnd: Color(0xFF263363),
  ),
  _GalleryItem(
    title: 'Kolam & Lotus Motifs',
    category: 'Symbols',
    region: 'South',
    description: 'Geometric rice-flour patterns drawn at doorsteps each morning to invite warmth, prosperity, and community spirit.',
    icon: Icons.auto_awesome_rounded,
    gradientStart: Color(0xFF9C4D64),
    gradientEnd: Color(0xFF582942),
  ),
  _GalleryItem(
    title: 'Gamosa & Bihu Drum',
    category: 'Symbols',
    region: 'Northeast',
    description: 'Handwoven white cotton cloth with crimson borders presented as a cherished token of respect and Assamese hospitality.',
    icon: Icons.auto_awesome_rounded,
    gradientStart: Color(0xFF5E7A3C),
    gradientEnd: Color(0xFF334A22),
  ),
];

class _CulturalGallerySection extends StatefulWidget {
  const _CulturalGallerySection();

  @override
  State<_CulturalGallerySection> createState() =>
      _CulturalGallerySectionState();
}

class _CulturalGallerySectionState extends State<_CulturalGallerySection> {
  static const List<String> _categories = [
    'All',
    'Clothing',
    'Festivals',
    'Foods',
    'Symbols',
  ];

  String _selectedCategory = 'All';

  List<_GalleryItem> get _filteredItems {
    if (_selectedCategory == 'All') return _culturalGalleryItems;
    return _culturalGalleryItems
        .where((item) => item.category == _selectedCategory)
        .toList();
  }

  void _showGalleryPreview(_GalleryItem item) {
    showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: const Color(0xFFFAF6F0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 170,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [item.gradientStart, item.gradientEnd],
                  ),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Icon(
                        item.icon,
                        size: 68,
                        color: Colors.white.withValues(alpha: 0.92),
                      ),
                    ),
                    Positioned(
                      top: 12,
                      left: 14,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.28),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          '${item.region} • ${item.category}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1F2A44),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.description,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: Color(0xFF3E4759),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF1F2A44),
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Close'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredItems;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(
              Icons.photo_library_rounded,
              color: Color(0xFFC25E3B),
              size: 22,
            ),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Regional Cultural Galleries',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1F2A44),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        const Text(
          'Explore traditional clothing, festivals, foods, and cultural symbols connected to each region.',
          style: TextStyle(fontSize: 13.5, color: Color(0xFF5A6478)),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _categories.map((category) {
              final selected = _selectedCategory == category;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(category),
                  selected: selected,
                  onSelected: (_) =>
                      setState(() => _selectedCategory = category),
                  selectedColor: const Color(0xFF1F2A44),
                  backgroundColor: Colors.white,
                  side: BorderSide(
                    color: selected
                        ? const Color(0xFF1F2A44)
                        : const Color(0xFFEAE2D6),
                  ),
                  labelStyle: TextStyle(
                    fontSize: 12,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected ? Colors.white : const Color(0xFF1F2A44),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final columns = width >= 720
                ? 4
                : width >= 460
                ? 2
                : 1;
            const spacing = 12.0;
            final cardWidth = (width - spacing * (columns - 1)) / columns;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: items.map((item) {
                return SizedBox(
                  width: cardWidth,
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => _showGalleryPreview(item),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: const Color(0xFFEAE2D6)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 112,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    item.gradientStart,
                                    item.gradientEnd,
                                  ],
                                ),
                              ),
                              child: Stack(
                                children: [
                                  Positioned(
                                    right: -12,
                                    bottom: -14,
                                    child: Icon(
                                      item.icon,
                                      size: 74,
                                      color: Colors.white.withValues(
                                        alpha: 0.18,
                                      ),
                                    ),
                                  ),
                                  Center(
                                    child: Icon(
                                      item.icon,
                                      size: 38,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Positioned(
                                    top: 8,
                                    left: 8,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black.withValues(
                                          alpha: 0.28,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        item.region,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.category.toUpperCase(),
                                    style: TextStyle(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.6,
                                      color: item.gradientStart,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    item.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF1F2A44),
                                      height: 1.25,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}

class _RegionalStory {
  const _RegionalStory({
    required this.title,
    required this.dialect,
    required this.region,
    required this.dialectExcerpt,
    required this.englishTranslation,
    required this.moral,
    required this.color,
  });

  final String title;
  final String dialect;
  final String region;
  final String dialectExcerpt;
  final String englishTranslation;
  final String moral;
  final Color color;
}

const List<_RegionalStory> _regionalStories = [
  _RegionalStory(
    title: 'The Banyan Tree’s Shade',
    dialect: 'Kongu Tamil',
    region: 'South • Western Tamil Nadu',
    dialectExcerpt: '"Oorukku naduvula oru periya aalamaram irundhuchu. Veyil kaalam vandhaa, ellaarum anga vandhu ‘vaanga, ukkaarunga’ nu sollitu nizhalla iruppaanga."',
    englishTranslation: 'In the center of the village stood a great banyan tree. Whenever summer arrived, everyone gathered there saying, "Come, sit awhile," sharing its cool shade together.',
    moral: 'Shared shade makes the hardest summer feel gentle.',
    color: Color(0xFFC25E3B),
  ),
  _RegionalStory(
    title: 'The Sparrow and the Grain',
    dialect: 'Bhojpuri',
    region: 'North • Bihar & Eastern UP',
    dialectExcerpt: '"Ek din eko chirai khet se chhota daana leke aail. Baaki sab chidiya ke bolawal: ‘aawa, mil ke khaa jaai, sabka bhookh mit jaai.’"',
    englishTranslation: 'One day a little sparrow brought a single grain from the field. She called out to the other birds: "Come, let us share it together so everyone’s hunger fades."',
    moral: 'Even the smallest harvest grows larger when shared with kindness.',
    color: Color(0xFF2B6B6A),
  ),
  _RegionalStory(
    title: 'The Lantern by the Shore',
    dialect: 'Konkani',
    region: 'West • Goa & Coastal Karnataka',
    dialectExcerpt: '"Saanj jali ki aaji darya kinare ek divo dhorit. ‘Konu vaat chuklo zalear, divo poloun ghara yevum,’ ti mhonntali."',
    englishTranslation: 'Every evening, grandmother placed a lantern by the seashore. "If anyone loses their way, may they see this light and return home safely," she would say.',
    moral: 'A steady welcome can guide travelers home across dark waters.',
    color: Color(0xFF4A5D9E),
  ),
  _RegionalStory(
    title: 'The First Drum of Bihu',
    dialect: 'Assamese (Kamrupi)',
    region: 'Northeast • Lower Assam',
    dialectExcerpt: '"Bohag aahile gaonor sob manuh dhol bajai uthe. ‘Nomoskar, bhal ase ne?’ buli hasi-dhemali kori notun bosorok adori ane."',
    englishTranslation: 'When spring arrives, the whole village wakes to the beat of the dhol. Greeting each other with smiles and laughter, they welcome the new year together.',
    moral: 'Joy multiplies when every voice joins the same song.',
    color: Color(0xFF5E7A3C),
  ),
];

class _RegionalStoriesSection extends StatefulWidget {
  const _RegionalStoriesSection();

  @override
  State<_RegionalStoriesSection> createState() =>
      _RegionalStoriesSectionState();
}

class _RegionalStoriesSectionState extends State<_RegionalStoriesSection> {
  final Set<int> _expandedTranslations = <int>{0};

  void _toggleTranslation(int index) {
    setState(() {
      if (_expandedTranslations.contains(index)) {
        _expandedTranslations.remove(index);
      } else {
        _expandedTranslations.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(
              Icons.auto_stories_rounded,
              color: Color(0xFFC25E3B),
              size: 22,
            ),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Regional Stories & Folklore',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1F2A44),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        const Text(
          'Short folk tales presented in regional dialects with optional English translations.',
          style: TextStyle(fontSize: 13.5, color: Color(0xFF5A6478)),
        ),
        const SizedBox(height: 14),
        ...List.generate(_regionalStories.length, (index) {
          final story = _regionalStories[index];
          final showTranslation = _expandedTranslations.contains(index);

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFEAE2D6)),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 4, color: story.color),
                Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: story.color.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              story.dialect,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: story.color,
                              ),
                            ),
                          ),
                          Text(
                            story.region,
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: Color(0xFF6B7385),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        story.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1F2A44),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFAF6F0),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xFFEAE2D6)),
                        ),
                        child: Text(
                          story.dialectExcerpt,
                          style: TextStyle(
                            fontSize: 13.5,
                            height: 1.5,
                            fontStyle: FontStyle.italic,
                            fontWeight: FontWeight.w600,
                            color: story.color,
                          ),
                        ),
                      ),
                      if (showTranslation) ...[
                        const SizedBox(height: 10),
                        Text(
                          story.englishTranslation,
                          style: const TextStyle(
                            fontSize: 13.5,
                            height: 1.5,
                            color: Color(0xFF3E4759),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.spa_rounded,
                              size: 16,
                              color: story.color,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                'Moral: ${story.moral}',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1F2A44),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton.icon(
                          onPressed: () => _toggleTranslation(index),
                          icon: Icon(
                            showTranslation
                                ? Icons.visibility_off_outlined
                                : Icons.translate_rounded,
                            size: 16,
                          ),
                          label: Text(
                            showTranslation
                                ? 'Hide Translation'
                                : 'Show Translation',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class _LanguageFeatureItem {
  const _LanguageFeatureItem({
    required this.title,
    required this.subtitle,
    required this.example,
    required this.icon,
    required this.color,
    required this.visualType,
  });

  final String title;
  final String subtitle;
  final String example;
  final IconData icon;
  final Color color;
  final String visualType; // 'tone', 'pronunciation', 'vocabulary'
}

const List<_LanguageFeatureItem> _languageFeatures = [
  _LanguageFeatureItem(
    title: 'Tone & Intonation',
    subtitle: 'How pitch rises and falls at the end of a phrase to signal warmth, politeness, or a question.',
    example: '“Vaanga?” (gentle rising tone)',
    icon: Icons.graphic_eq_rounded,
    color: Color(0xFFC25E3B),
    visualType: 'tone',
  ),
  _LanguageFeatureItem(
    title: 'Pronunciation',
    subtitle: 'Distinct vowel lengths and soft regional consonants that give every dialect its recognizable sound.',
    example: 'nal-laa  •  i-ruk-keen-ga-laa',
    icon: Icons.record_voice_over_rounded,
    color: Color(0xFF2B6B6A),
    visualType: 'pronunciation',
  ),
  _LanguageFeatureItem(
    title: 'Vocabulary & Idioms',
    subtitle: 'Unique local words shaped by farming, coastal life, kitchens, and centuries of oral storytelling.',
    example: '“Boro” (Good)  •  “Braw” (Lovely)',
    icon: Icons.menu_book_rounded,
    color: Color(0xFF4A5D9E),
    visualType: 'vocabulary',
  ),
];

class _LanguageFeaturesGuideSection extends StatelessWidget {
  const _LanguageFeaturesGuideSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF3ECE2),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE5DACB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(
                Icons.psychology_rounded,
                color: Color(0xFF1F2A44),
                size: 22,
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Understanding Dialect Features',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1F2A44),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'Simple visual guides to tone, pronunciation, and vocabulary across regional speech.',
            style: TextStyle(fontSize: 13.5, color: Color(0xFF5A6478)),
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final isThreeCol = constraints.maxWidth >= 680;
              const spacing = 12.0;
              final cardWidth = isThreeCol
                  ? (constraints.maxWidth - spacing * 2) / 3
                  : constraints.maxWidth;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: _languageFeatures.map((feature) {
                  return SizedBox(
                    width: cardWidth,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFFEAE2D6)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(9),
                                decoration: BoxDecoration(
                                  color: feature.color.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  feature.icon,
                                  color: feature.color,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  feature.title,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF1F2A44),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 54,
                            width: double.infinity,
                            child: CustomPaint(
                              painter: _FeatureIllustrationPainter(
                                type: feature.visualType,
                                color: feature.color,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            feature.subtitle,
                            style: const TextStyle(
                              fontSize: 12.5,
                              height: 1.45,
                              color: Color(0xFF4F586B),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: feature.color.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              feature.example,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: feature.color,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _FeatureIllustrationPainter extends CustomPainter {
  const _FeatureIllustrationPainter({required this.type, required this.color});

  final String type;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bgRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, w, h),
      const Radius.circular(12),
    );
    canvas.drawRRect(bgRect, Paint()..color = color.withValues(alpha: 0.06));

    if (type == 'tone') {
      final path = Path()
        ..moveTo(w * 0.08, h * 0.65)
        ..cubicTo(w * 0.25, h * 0.20, w * 0.42, h * 0.85, w * 0.62, h * 0.42)
        ..quadraticBezierTo(w * 0.78, h * 0.16, w * 0.92, h * 0.28);
      canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round,
      );
      for (final point in [
        Offset(w * 0.08, h * 0.65),
        Offset(w * 0.62, h * 0.42),
        Offset(w * 0.92, h * 0.28),
      ]) {
        canvas.drawCircle(point, 4.5, Paint()..color = color);
      }
    } else if (type == 'pronunciation') {
      const heights = [0.28, 0.56, 0.38, 0.78, 0.52, 0.66, 0.34, 0.72, 0.44];
      final step = (w * 0.82) / (heights.length - 1);
      final paint = Paint()
        ..color = color
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round;
      for (var i = 0; i < heights.length; i++) {
        final x = w * 0.09 + i * step;
        final barH = h * heights[i] * 0.72;
        canvas.drawLine(
          Offset(x, h / 2 - barH / 2),
          Offset(x, h / 2 + barH / 2),
          paint,
        );
      }
    } else {
      // Vocabulary: stacked mini word cards / tiles
      final tilePaint = Paint()..color = color.withValues(alpha: 0.18);
      final strokePaint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6;
      final rects = [
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.08, h * 0.22, w * 0.34, h * 0.56),
          const Radius.circular(8),
        ),
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.58, h * 0.22, w * 0.34, h * 0.56),
          const Radius.circular(8),
        ),
      ];
      for (final r in rects) {
        canvas.drawRRect(r, tilePaint);
        canvas.drawRRect(r, strokePaint);
      }
      canvas.drawLine(
        Offset(w * 0.44, h * 0.5),
        Offset(w * 0.56, h * 0.5),
        Paint()
          ..color = color
          ..strokeWidth = 2.2
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawCircle(Offset(w * 0.25, h * 0.5), 4, Paint()..color = color);
      canvas.drawCircle(Offset(w * 0.75, h * 0.5), 4, Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(covariant _FeatureIllustrationPainter oldDelegate) {
    return oldDelegate.type != type || oldDelegate.color != color;
  }
}

class ResultsSummaryPage extends StatelessWidget {
  const ResultsSummaryPage({
    super.key,
    required this.latestQuizScore,
    required this.totalQuestions,
    required this.quizScores,
    required this.completedActivities,
    required this.savedDialects,
    this.overallCompletionPercent,
  });

  final int latestQuizScore;
  final int totalQuestions;
  final List<int> quizScores;
  final List<String> completedActivities;
  final List<DialectInfo> savedDialects;
  final int? overallCompletionPercent;

  String _badgeForPercent(int percent) {
    if (percent >= 90) return 'Dialect Master';
    if (percent >= 70) return 'Culture Explorer';
    if (percent >= 40) return 'Rising Learner';
    return 'Getting Started';
  }

  @override
  Widget build(BuildContext context) {
    final bestScore = quizScores.isEmpty
        ? latestQuizScore
        : quizScores.reduce((a, b) => a > b ? a : b);
    final percent = totalQuestions == 0
        ? 0
        : ((latestQuizScore / totalQuestions) * 100).round();
    final progressValue = totalQuestions == 0
        ? 0.0
        : (latestQuizScore / totalQuestions).clamp(0.0, 1.0);
    final badgeTitle = _badgeForPercent(percent);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Results Summary',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Score hero card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF1F2A44), Color(0xFF283A5E)],
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFC25E3B),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            badgeTitle.toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: 116,
                          height: 116,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              CircularProgressIndicator(
                                value: progressValue,
                                strokeWidth: 10,
                                backgroundColor: Colors.white.withValues(
                                  alpha: 0.16,
                                ),
                                color: const Color(0xFFF3C6A8),
                              ),
                              Center(
                                child: Text(
                                  '$percent%',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 28,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Latest Quiz Score: $latestQuizScore / $totalQuestions',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Best Score: $bestScore / $totalQuestions${overallCompletionPercent != null ? '  •  Topic Progress: $overallCompletionPercent%' : ''}',
                          style: const TextStyle(
                            color: Color(0xFFD6DCE8),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Summary stat tiles
                  Row(
                    children: [
                      Expanded(
                        child: _HighlightTile(
                          value: '${savedDialects.length}',
                          label: 'Saved Dialects',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _HighlightTile(
                          value: '${completedActivities.length}',
                          label: 'Activities Done',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _HighlightTile(
                          value: '${quizScores.length}',
                          label: 'Quiz Attempts',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Quiz history breakdown
                  const Text(
                    'Quiz Score Breakdown',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1F2A44),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFEAE2D6)),
                    ),
                    child: quizScores.isEmpty
                        ? const Text(
                            'No quiz attempts recorded yet.',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF5A6478),
                            ),
                          )
                        : Column(
                            children: List.generate(quizScores.length, (i) {
                              final s = quizScores[i];
                              final p = totalQuestions == 0
                                  ? 0
                                  : ((s / totalQuestions) * 100).round();
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 6,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          'Attempt ${i + 1}',
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF1F2A44),
                                          ),
                                        ),
                                        const Spacer(),
                                        Text(
                                          '$s / $totalQuestions ($p%)',
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w800,
                                            color: Color(0xFFC25E3B),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(6),
                                      child: LinearProgressIndicator(
                                        value: totalQuestions == 0
                                            ? 0
                                            : s / totalQuestions,
                                        minHeight: 6,
                                        backgroundColor: const Color(
                                          0xFFEAE2D6,
                                        ),
                                        color: const Color(0xFFC25E3B),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ),
                  ),

                  const SizedBox(height: 24),

                  // Completed Activities
                  const Text(
                    'Learning Record',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1F2A44),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFEAE2D6)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Completed Activities',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1F2A44),
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (completedActivities.isEmpty)
                          const Text(
                            'No completed activities yet.',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF5A6478),
                            ),
                          )
                        else
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: completedActivities.map((name) {
                              return Chip(
                                avatar: const Icon(
                                  Icons.check_circle_rounded,
                                  size: 16,
                                  color: Color(0xFF2B6B6A),
                                ),
                                label: Text(
                                  name,
                                  style: const TextStyle(fontSize: 12),
                                ),
                                backgroundColor: const Color(0xFFE7F4F2),
                                side: BorderSide.none,
                              );
                            }).toList(),
                          ),
                        const Divider(height: 24, color: Color(0xFFEAE2D6)),
                        const Text(
                          'Saved Dialects',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1F2A44),
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (savedDialects.isEmpty)
                          const Text(
                            'No saved dialects yet.',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF5A6478),
                            ),
                          )
                        else
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: savedDialects.map((d) {
                              return Chip(
                                avatar: Icon(
                                  Icons.bookmark_rounded,
                                  size: 16,
                                  color: d.accent,
                                ),
                                label: Text(
                                  d.name,
                                  style: const TextStyle(fontSize: 12),
                                ),
                                backgroundColor: d.accent.withValues(
                                  alpha: 0.1,
                                ),
                                side: BorderSide.none,
                              );
                            }).toList(),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  Center(
                    child: FilledButton.icon(
                      onPressed: () => Navigator.of(context).pop(),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF1F2A44),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                      ),
                      icon: const Icon(Icons.arrow_back_rounded),
                      label: const Text('Back to Learning'),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
