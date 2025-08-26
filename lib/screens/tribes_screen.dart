import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;
import '../services/qr_content_service.dart';
import '../screens/content_detail_screen.dart';
import '../utils/app_colors.dart';

class TribesScreen extends StatefulWidget {
  const TribesScreen({super.key});

  @override
  State<TribesScreen> createState() => _TribesScreenState();
}
  
class _TribesScreenState extends State<TribesScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _carouselController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final PageController _pageController = PageController(viewportFraction: 0.8);
  int _currentTribeIndex = 1; // Start with middle tribe
  String? selectedTribe;
  
  final List<TribeData> tribes = [
    TribeData(
      name: 'Ata Manobo',
      description: 'Known for their rich oral traditions and intricate beadwork',
      longDescription: '''
The Ata Manobo, also known as the Manobo people, are one of the largest indigenous groups in Mindanao, Philippines. They are part of the broader Lumad peoples and have a rich cultural heritage that spans centuries.

**Traditional Territory:**
The Ata Manobo traditionally inhabit the mountainous regions of Bukidnon, Agusan del Sur, Agusan del Norte, Davao del Norte, Compostela Valley, and Surigao del Sur. Their ancestral domain covers vast forest areas that they have protected and sustainably managed for generations.

**Social Structure:**
Their society is organized around the "purok" (village cluster) system, with each community led by a "datu" (chieftain). The datu serves as both a political leader and spiritual guide, making important decisions through consensus-building with village elders.

**Spiritual Beliefs:**
The Ata Manobo practice "Kahimunan," their traditional belief system centered on ancestor worship and nature spirits. They believe in "Magbabaya," the supreme deity, and various "diwata" (spirits) that inhabit forests, rivers, and mountains.

**Traditional Practices:**
- **Ritual Ceremonies:** "Kaamulan" festivals celebrate their culture through dance, music, and storytelling
- **Traditional Medicine:** Extensive knowledge of herbal medicine passed down through generations
- **Sustainable Agriculture:** Rotating farming methods that preserve soil fertility and forest cover
- **Craftsmanship:** Expert weavers creating intricate patterns with deep cultural meanings

**Challenges and Preservation:**
Today, the Ata Manobo face challenges from land disputes, mining operations, and cultural assimilation. However, younger generations are working to preserve their language, customs, and traditional ecological knowledge through cultural education programs and documentation efforts.
      ''',
      color: const Color(0xFFD2691E),
      accentColor: const Color(0xFFFF8C00),
      pattern: 'assets/patterns/manobo_pattern.png',
      categories: ['Instruments', 'Clothing', 'Rituals', 'Stories', 'Art'],
      keyFeatures: [
        'Expert crafters of traditional musical instruments',
        'Guardians of ancient oral traditions and epic stories',
        'Skilled in traditional medicine and herbal remedies',
        'Masters of sustainable forest management',
      ],
      culturalHighlights: [
        CulturalHighlight(
          title: 'Kudyapi Mastery',
          description: 'The two-stringed boat lute is central to Manobo musical tradition, used in storytelling and spiritual ceremonies.',
          imageUrl: 'assets/images/kudyapi.jpg',
        ),
        CulturalHighlight(
          title: 'Epic Traditions',
          description: 'The "Ulahingan" epic poems preserve historical events, moral lessons, and creation myths through oral performance.',
          imageUrl: 'assets/images/epic.jpg',
        ),
        CulturalHighlight(
          title: 'Sacred Rituals',
          description: 'Elaborate ceremonies connect the community with ancestral spirits and natural forces.',
          imageUrl: 'assets/images/ritual.jpg',
        ),
      ],
    ),
    TribeData(
      name: 'Mansaka',
      description: 'Renowned for their traditional weaving and agricultural practices',
      longDescription: '''
The Mansaka people are an indigenous Lumad group primarily found in the provinces of Davao del Norte and Compostela Valley (now Davao de Oro) in Mindanao, Philippines. They are known for their sophisticated agricultural systems and vibrant cultural traditions.

**Geographic Distribution:**
The Mansaka inhabit the mountainous and coastal regions of northeastern Mindanao, with major settlements in the municipalities of Talaingod, Kapalong, and New Bataan. Their territory includes both highland forests and lowland river valleys.

**Agricultural Excellence:**
The Mansaka are renowned for their advanced farming techniques:
- **Terraced Agriculture:** Sophisticated hillside farming systems that prevent soil erosion
- **Crop Rotation:** Multi-seasonal planting that maintains soil fertility
- **Integrated Farming:** Combining rice cultivation with livestock and aquaculture
- **Heirloom Varieties:** Preserving ancient seed varieties of rice, corn, and vegetables

**Artistic Traditions:**
The Mansaka excel in various forms of artistic expression:
- **Textile Weaving:** Creating intricate patterns that tell stories and mark social status
- **Wood Carving:** Decorative and functional items featuring geometric and nature motifs
- **Metalwork:** Traditional jewelry and tools using indigenous smelting techniques
- **Pottery:** Functional ceramics for daily use and ceremonial purposes

**Dance and Performance:**
The "Binanog" (eagle dance) is their most celebrated performance, mimicking the movements of the Philippine eagle. Other traditional dances include harvest celebrations, courtship rituals, and warrior demonstrations.

**Governance System:**
Traditional Mansaka governance follows the "Baranganic" system, where decisions are made collectively by village councils. The "Bagani" (warrior-leaders) serve as protectors and peacekeepers, while spiritual leaders guide ceremonial activities.

**Modern Adaptations:**
While maintaining their cultural identity, the Mansaka have successfully integrated modern agricultural techniques with traditional practices, becoming leaders in sustainable farming and eco-tourism initiatives.
      ''',
      color: const Color(0xFF8B4513),
      accentColor: const Color(0xFFCD853F),
      pattern: 'assets/patterns/mansaka_pattern.png',
      categories: ['Instruments', 'Textiles', 'Farming', 'Ceremonies', 'Crafts'],
      keyFeatures: [
        'Advanced terraced farming and sustainable agriculture',
        'Intricate textile weaving with symbolic patterns',
        'Master dancers of the sacred Binanog (eagle dance)',
        'Expert metalworkers and wood carvers',
      ],
      culturalHighlights: [
        CulturalHighlight(
          title: 'Binanog Dance',
          description: 'Sacred eagle dance performed during harvest festivals and important ceremonies, symbolizing freedom and connection to nature.',
          imageUrl: 'assets/images/binanog.jpg',
        ),
        CulturalHighlight(
          title: 'Terraced Gardens',
          description: 'Ingenious hillside farming systems that have sustained communities for centuries while preserving the environment.',
          imageUrl: 'assets/images/terraces.jpg',
        ),
        CulturalHighlight(
          title: 'Woven Stories',
          description: 'Traditional textiles that serve as historical records, with each pattern telling stories of ancestors and important events.',
          imageUrl: 'assets/images/weaving.jpg',
        ),
      ],
    ),
    TribeData(
      name: 'Mandaya',
      description: 'Masters of traditional music and dance ceremonies',
      longDescription: '''
The Mandaya people are one of the major Lumad groups in Mindanao, primarily concentrated in the provinces of Davao Oriental, Surigao del Sur, and parts of Agusan del Sur. They are celebrated for their rich musical traditions and elaborate ceremonial practices.

**Cultural Identity:**
The name "Mandaya" comes from "man" (first) and "daya" (upstream), literally meaning "the first people upstream." This reflects their historical migration patterns and their role as cultural preservers along major river systems.

**Musical Heritage:**
The Mandaya have one of the most sophisticated musical traditions among Philippine indigenous groups:
- **Instrumental Mastery:** Expert players of kudyapi, agong, and bamboo instruments
- **Vocal Traditions:** Complex polyphonic singing styles used in ceremonies
- **Dance Integration:** Music and dance are inseparable in Mandaya culture
- **Ritual Music:** Specific musical forms for different spiritual and social occasions

**Textile Arts:**
The "Dagmay" weaving tradition produces some of the finest textiles in Mindanao:
- **Abaca Fiber:** Expertly processed and dyed using natural materials
- **Pattern Complexity:** Geometric designs with astronomical and mythological significance
- **Ceremonial Garments:** Special textiles for rituals, weddings, and festivals
- **Trading History:** Traditional textiles were valuable trade items with neighboring groups

**Spiritual Practices:**
Mandaya spirituality is deeply connected to their environment:
- **Nature Worship:** Reverence for rivers, mountains, and forest spirits
- **Ancestor Veneration:** Elaborate ceremonies to honor deceased family members
- **Healing Rituals:** Traditional medicine combined with spiritual practices
- **Festival Cycles:** Seasonal celebrations marking agricultural and spiritual calendars

**Social Organization:**
Traditional Mandaya society is stratified but flexible:
- **Rajah System:** Hereditary leadership balanced by merit-based advancement
- **Clan Networks:** Extended family groups that provide social and economic support
- **Inter-tribal Relations:** Diplomatic marriages and trade partnerships with other Lumad groups
- **Gender Roles:** Complementary responsibilities with women holding significant spiritual authority

**Contemporary Challenges:**
The Mandaya face modern challenges while working to preserve their heritage:
- **Land Rights:** Ongoing struggles to secure ancestral domain titles
- **Cultural Education:** Establishing schools that teach traditional knowledge alongside modern subjects
- **Economic Development:** Balancing traditional livelihoods with new opportunities
- **Youth Engagement:** Encouraging younger generations to learn and practice traditional arts
      ''',
      color: const Color(0xFFA0522D),
      accentColor: const Color(0xFFDEB887),
      pattern: 'assets/patterns/mandaya_pattern.png',
      categories: ['Music', 'Dance', 'Instruments', 'Festivals', 'Costumes'],
      keyFeatures: [
        'Sophisticated polyphonic musical traditions',
        'Master weavers creating the finest Dagmay textiles',
        'Elaborate ceremonial dance performances',
        'Keepers of ancient astronomical and mythological knowledge',
      ],
      culturalHighlights: [
        CulturalHighlight(
          title: 'Dagmay Weaving',
          description: 'Intricate textile art using traditional backstrap looms, with patterns that encode cultural knowledge and family histories.',
          imageUrl: 'assets/images/dagmay.jpg',
        ),
        CulturalHighlight(
          title: 'Festival Celebrations',
          description: 'Seasonal festivals featuring elaborate costumes, traditional music, and community dances that strengthen social bonds.',
          imageUrl: 'assets/images/festival.jpg',
        ),
        CulturalHighlight(
          title: 'Sacred Music',
          description: 'Complex musical compositions used in spiritual ceremonies, featuring unique scales and rhythmic patterns.',
          imageUrl: 'assets/images/music.jpg',
        ),
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    _carouselController = AnimationController(
      duration: const Duration(seconds: 8), // Auto-rotate every 8 seconds
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _fadeController.forward();
    _slideController.forward();
    
    // Start auto-rotation
    _startAutoRotation();
  }

  void _startAutoRotation() async {
    while (mounted) {
      await Future.delayed(const Duration(seconds: 5));
      if (mounted && selectedTribe == null) {
        _nextTribe();
      }
    }
  }

  void _nextTribe() {
    if (selectedTribe == null) {
      int nextIndex = (_currentTribeIndex + 1) % tribes.length;
      _animateToTribe(nextIndex);
    }
  }

  void _animateToTribe(int index) {
    if (mounted) {
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _carouselController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1A3D2B),
              Color(0xFF0F2419),
              Color(0xFF051008),
            ],
          ),
        ),
        child: SafeArea(
          child: selectedTribe == null
              ? _buildCarouselView()
              : _buildTribeDetailView(),
        ),
      ),
    );
  }

  Widget _buildCarouselView() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Column(
        children: [
          _buildHeader(),
          const SizedBox(height: 20),
          _buildTribeCarousel(),
          const SizedBox(height: 30),
          _buildCurrentTribeInfo(),
          const SizedBox(height: 20),
          _buildNavigationHint(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [
                Color(0xFFD4AF37),
                Color(0xFFFFD700),
                Color(0xFFB8860B),
              ],
            ).createShader(bounds),
            child: const Text(
              'INDIGENOUS TRIBES',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            height: 2,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Colors.transparent,
                  Color(0xFFD4AF37),
                  Colors.transparent,
                ],
              ),
              borderRadius: BorderRadius.circular(1),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Discover the rich cultural heritage of Mindanao\'s indigenous peoples',
            style: TextStyle(
              color: Color(0xFFB8B8B8),
              fontSize: 16,
              letterSpacing: 0.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTribeCarousel() {
    return SizedBox(
      height: 320,
      child: PageView.builder(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentTribeIndex = index;
          });
          HapticFeedback.lightImpact();
        },
        itemCount: tribes.length,
        itemBuilder: (context, index) {
          return _buildCarouselItem(index);
        },
      ),
    );
  }

  Widget _buildCarouselItem(int index) {
    final tribe = tribes[index];
    final isCenter = index == _currentTribeIndex;
    
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      margin: EdgeInsets.symmetric(
        horizontal: 10,
        vertical: isCenter ? 0 : 30,
      ),
      child: Transform.scale(
        scale: isCenter ? 1.0 : 0.85,
        child: AnimatedOpacity(
          opacity: isCenter ? 1.0 : 0.6,
          duration: const Duration(milliseconds: 500),
          child: GestureDetector(
            onTap: () {
              if (isCenter) {
                HapticFeedback.mediumImpact();
                setState(() {
                  selectedTribe = tribe.name;
                });
                _fadeController.reset();
                _slideController.reset();
                _fadeController.forward();
                _slideController.forward();
              } else {
                _animateToTribe(index);
              }
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    tribe.color.withOpacity(isCenter ? 0.9 : 0.7),
                    tribe.accentColor.withOpacity(isCenter ? 0.8 : 0.6),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: tribe.color.withOpacity(isCenter ? 0.4 : 0.2),
                    blurRadius: isCenter ? 30 : 15,
                    offset: const Offset(0, 10),
                  ),
                ],
                border: isCenter
                    ? Border.all(
                        color: const Color(0xFFD4AF37),
                        width: 2,
                      )
                    : null,
              ),
              child: Stack(
                children: [
                  // Pattern overlay
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: CustomPaint(
                        painter: TribalCardPatternPainter(
                          tribe.color,
                          index.toDouble(),
                        ),
                      ),
                    ),
                  ),
                  
                  // Content
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          tribe.name.toUpperCase(),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isCenter ? 28 : 24,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                            shadows: const [
                              Shadow(
                                color: Colors.black26,
                                offset: Offset(2, 2),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                        
                        const SizedBox(height: 16),
                        
                        Text(
                          tribe.description,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: isCenter ? 16 : 14,
                            height: 1.5,
                            letterSpacing: 0.3,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        
                        if (isCenter) ...[
                          const SizedBox(height: 20),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.3),
                              ),
                            ),
                            child: const Text(
                              'TAP TO EXPLORE',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentTribeInfo() {
    final currentTribe = tribes[_currentTribeIndex];
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          Text(
            'Key Features',
            style: TextStyle(
              color: currentTribe.accentColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          
          const SizedBox(height: 16),
          
          ...currentTribe.keyFeatures.map((feature) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: currentTribe.color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: currentTribe.color.withOpacity(0.3),
              ),
            ),
            child: Text(
              '• $feature',
              style: const TextStyle(
                color: Color(0xFFE0E0E0),
                fontSize: 14,
                height: 1.4,
              ),
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildNavigationHint() {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 30),
      decoration: BoxDecoration(
        color: const Color(0xFFD4AF37).withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFD4AF37).withOpacity(0.3),
        ),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.swipe_left,
            color: Color(0xFFD4AF37),
            size: 20,
          ),
          SizedBox(width: 8),
          Text(
            'Swipe to explore • Auto-rotates every 5 seconds',
            style: TextStyle(
              color: Color(0xFFB8B8B8),
              fontSize: 12,
              letterSpacing: 0.5,
            ),
          ),
          SizedBox(width: 8),
          Icon(
            Icons.swipe_right,
            color: Color(0xFFD4AF37),
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildTribeDetailView() {
    final tribe = tribes.firstWhere((t) => t.name == selectedTribe);
    
    return CustomScrollView(
      slivers: [
        _buildSliverAppBar(tribe),
        _buildWikipediaStyleContent(tribe),
      ],
    );
  }

  Widget _buildSliverAppBar(TribeData tribe) {
    return SliverAppBar(
      expandedHeight: 120,
      floating: false,
      pinned: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: GestureDetector(
        onTap: () {
          HapticFeedback.lightImpact();
          setState(() {
            selectedTribe = null;
          });
          _fadeController.reset();
          _slideController.reset();
          _fadeController.forward();
          _slideController.forward();
        },
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.deepForest.withOpacity(0.8),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.arrow_back,
            color: AppColors.tribalGold,
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          selectedTribe!,
          style: const TextStyle(
            color: AppColors.tribalGold,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                tribe.color.withOpacity(0.8),
                Colors.transparent,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWikipediaStyleContent(TribeData tribe) {
    return SliverToBoxAdapter(
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hero section with main description
                _buildHeroSection(tribe),
                
                const SizedBox(height: 40),
                
                // Cultural highlights with images
                _buildCulturalHighlights(tribe),
                
                const SizedBox(height: 40),
                
                // Long-form content (Wikipedia style)
                _buildLongFormContent(tribe),
                
                const SizedBox(height: 40),
                
                // QR Content from the tribe
                _buildQRContent(tribe),
                
                const SizedBox(height: 100), // Bottom padding
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection(TribeData tribe) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            tribe.color.withOpacity(0.3),
            tribe.accentColor.withOpacity(0.2),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: tribe.color.withOpacity(0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: tribe.accentColor.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Text(
                  'INDIGENOUS PEOPLE',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          Text(
            tribe.description,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              height: 1.6,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCulturalHighlights(TribeData tribe) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Cultural Highlights',
          style: TextStyle(
            color: tribe.accentColor,
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        
        const SizedBox(height: 20),
        
        ...tribe.culturalHighlights.map((highlight) => Container(
          margin: const EdgeInsets.only(bottom: 24),
          decoration: BoxDecoration(
            color: AppColors.forestGreen.withOpacity(0.3),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: tribe.color.withOpacity(0.3),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image placeholder
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: tribe.color.withOpacity(0.5),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _getHighlightIcon(highlight.title),
                      size: 60,
                      color: Colors.white.withOpacity(0.8),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      highlight.imageUrl,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Content
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      highlight.title,
                      style: TextStyle(
                        color: tribe.accentColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    
                    const SizedBox(height: 12),
                    
                    Text(
                      highlight.description,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        height: 1.6,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        )),
      ],
    );
  }

  Widget _buildLongFormContent(TribeData tribe) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Detailed Information',
          style: TextStyle(
            color: tribe.accentColor,
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        
        const SizedBox(height: 20),
        
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.forestGreen.withOpacity(0.3),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.tribalGold.withOpacity(0.2),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Table of Contents style
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.tribalGold.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.tribalGold.withOpacity(0.3),
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Contents',
                      style: TextStyle(
                        color: AppColors.tribalGold,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '• Cultural Identity & Territory\n'
                      '• Social Structure & Governance\n'
                      '• Traditional Practices & Arts\n'
                      '• Spiritual Beliefs & Ceremonies\n'
                      '• Modern Challenges & Preservation',
                      style: TextStyle(
                        color: AppColors.lightText,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Long-form content broken into sections
              ...tribe.longDescription.split('\n\n').map((paragraph) {
                if (paragraph.trim().isEmpty) return const SizedBox.shrink();
                
                bool isHeader = paragraph.startsWith('**') && paragraph.endsWith(':**');
                bool isBold = paragraph.startsWith('**') && paragraph.endsWith('**') && !isHeader;
                
                if (isHeader) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 20, bottom: 12),
                    child: Text(
                      paragraph.replaceAll('**', '').replaceAll(':', ''),
                      style: TextStyle(
                        color: tribe.accentColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  );
                }
                
                if (isBold) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      paragraph.replaceAll('**', ''),
                      style: const TextStyle(
                        color: AppColors.tribalGold,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        height: 1.6,
                      ),
                    ),
                  );
                }
                
                // Handle bullet points
                if (paragraph.contains('- **')) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: paragraph.split('\n').where((line) => line.trim().isNotEmpty).map((line) {
                        if (line.trim().startsWith('- **')) {
                          String bulletPoint = line.replaceAll('- **', '').replaceAll('**', '').replaceAll(':', '');
                          String content = '';
                          if (line.contains(': ')) {
                            List<String> parts = line.split(': ');
                            bulletPoint = parts[0].replaceAll('- **', '').replaceAll('**', '');
                            content = parts.length > 1 ? parts[1] : '';
                          }
                          
                          return Padding(
                            padding: const EdgeInsets.only(left: 16, bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(top: 6, right: 12),
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: tribe.accentColor,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        bulletPoint,
                                        style: TextStyle(
                                          color: tribe.accentColor,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      if (content.isNotEmpty) ...[
                                        const SizedBox(height: 4),
                                        Text(
                                          content,
                                          style: const TextStyle(
                                            color: AppColors.lightText,
                                            fontSize: 14,
                                            height: 1.5,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      }).toList(),
                    ),
                  );
                }
                
                // Regular paragraph
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(
                    paragraph,
                    style: const TextStyle(
                      color: AppColors.whiteText,
                      fontSize: 16,
                      height: 1.7,
                      letterSpacing: 0.3,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQRContent(TribeData tribe) {
    final tribeContent = QRContentService.getContentByTribe(tribe.name);
    
    if (tribeContent.isEmpty) return const SizedBox.shrink();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Museum Exhibits',
              style: TextStyle(
                color: tribe.accentColor,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.tribalGold.withOpacity(0.2),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: AppColors.tribalGold.withOpacity(0.3),
                ),
              ),
              child: Text(
                '${tribeContent.length} exhibits',
                style: const TextStyle(
                  color: AppColors.tribalGold,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 20),
        
        ...tribeContent.map((content) => Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                tribe.color.withOpacity(0.3),
                tribe.accentColor.withOpacity(0.2),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: tribe.color.withOpacity(0.5),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image placeholder section
              Container(
                height: 150,
                decoration: BoxDecoration(
                  color: tribe.color.withOpacity(0.4),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _getContentTypeIcon(content.type),
                            size: 50,
                            color: Colors.white.withOpacity(0.9),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            content.type.name.toUpperCase(),
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // QR Code indicator
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.qr_code,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                    
                    // Media count
                    if (content.media.isNotEmpty)
                      Positioned(
                        bottom: 12,
                        left: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${content.media.length} media',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              
              // Content section
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      content.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                      ),
                    ),
                    
                    const SizedBox(height: 8),
                    
                    Text(
                      content.description,
                      style: const TextStyle(
                        color: AppColors.lightText,
                        fontSize: 15,
                        height: 1.5,
                        letterSpacing: 0.2,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Action buttons
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              HapticFeedback.lightImpact();
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ContentDetailScreen(content: content),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: tribe.accentColor,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              'VIEW EXHIBIT',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                        
                        const SizedBox(width: 12),
                        
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.tribalGold.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: AppColors.tribalGold.withOpacity(0.3),
                            ),
                          ),
                          child: Text(
                            content.qrCode,
                            style: const TextStyle(
                              color: AppColors.tribalGold,
                              fontSize: 10,
                              fontFamily: 'monospace',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        )),
        
        // Summary box
        Container(
          margin: const EdgeInsets.only(top: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.tribalGold.withOpacity(0.1),
                tribe.accentColor.withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.tribalGold.withOpacity(0.3),
            ),
          ),
          child: Column(
            children: [
              const Icon(
                Icons.info_outline,
                color: AppColors.tribalGold,
                size: 32,
              ),
              
              const SizedBox(height: 12),
              
              const Text(
                'Visit the Museum',
                style: TextStyle(
                  color: AppColors.tribalGold,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              const SizedBox(height: 8),
              
              Text(
                'Scan QR codes next to physical exhibits to access detailed information, audio guides, and multimedia content about ${tribe.name} culture.',
                style: const TextStyle(
                  color: AppColors.lightText,
                  fontSize: 14,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }

  IconData _getHighlightIcon(String title) {
    if (title.toLowerCase().contains('kudyapi') || title.toLowerCase().contains('music')) {
      return Icons.music_note;
    } else if (title.toLowerCase().contains('dance') || title.toLowerCase().contains('binanog')) {
      return Icons.self_improvement;
    } else if (title.toLowerCase().contains('weaving') || title.toLowerCase().contains('dagmay')) {
      return Icons.checkroom;
    } else if (title.toLowerCase().contains('epic') || title.toLowerCase().contains('story')) {
      return Icons.menu_book;
    } else if (title.toLowerCase().contains('ritual') || title.toLowerCase().contains('sacred')) {
      return Icons.auto_awesome;
    } else if (title.toLowerCase().contains('festival')) {
      return Icons.celebration;
    } else if (title.toLowerCase().contains('terraced') || title.toLowerCase().contains('garden')) {
      return Icons.agriculture;
    }
    return Icons.star;
  }

  IconData _getContentTypeIcon(QRContentType type) {
    switch (type) {
      case QRContentType.instrument:
        return Icons.music_note;
      case QRContentType.dance:
        return Icons.self_improvement;
      case QRContentType.textile:
        return Icons.checkroom;
      case QRContentType.story:
        return Icons.menu_book;
      case QRContentType.ritual:
        return Icons.auto_awesome;
      case QRContentType.craft:
        return Icons.brush;
      case QRContentType.food:
        return Icons.restaurant;
      case QRContentType.music:
        return Icons.music_video;
    }
  }
}

// Enhanced data classes
class TribeData {
  final String name;
  final String description;
  final String longDescription;
  final Color color;
  final Color accentColor;
  final String pattern;
  final List<String> categories;
  final List<String> keyFeatures;
  final List<CulturalHighlight> culturalHighlights;

  TribeData({
    required this.name,
    required this.description,
    required this.longDescription,
    required this.color,
    required this.accentColor,
    required this.pattern,
    required this.categories,
    required this.keyFeatures,
    required this.culturalHighlights,
  });
}

class CulturalHighlight {
  final String title;
  final String description;
  final String imageUrl;

  CulturalHighlight({
    required this.title,
    required this.description,
    required this.imageUrl,
  });
}

// Custom painter for tribal card patterns
class TribalCardPatternPainter extends CustomPainter {
  final Color color;
  final double seed;
  
  TribalCardPatternPainter(this.color, this.seed);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.1)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Draw tribal geometric patterns based on seed
    for (int i = 0; i < 3; i++) {
      final offset = seed * 50 + i * 60;
      
      // Draw diamond pattern
      final path = Path();
      path.moveTo(size.width * 0.8, offset);
      path.lineTo(size.width * 0.9, offset + 20);
      path.lineTo(size.width * 0.8, offset + 40);
      path.lineTo(size.width * 0.7, offset + 20);
      path.close();
      
      canvas.drawPath(path, paint);
      
      // Draw connecting lines
      canvas.drawLine(
        Offset(size.width * 0.8, offset - 10),
        Offset(size.width * 0.8, offset),
        paint,
      );
    }

    // Draw corner decorations
    final cornerPaint = Paint()
      ..color = color.withOpacity(0.05)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(size.width * 0.1, size.height * 0.1),
      30,
      cornerPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}