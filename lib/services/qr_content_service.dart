
class QRContentService {
  // Mock QR codes that would be generated for museum exhibits
  static final Map<String, QRContent> _mockData = {
    // Ata Manobo Instrument
    'ATM_INST_001': QRContent(
      id: 'ATM_INST_001',
      type: QRContentType.instrument,
      tribe: 'Ata Manobo',
      title: 'Kudyapi (Two-stringed Guitar)',
      description: 'The kudyapi is a traditional boat-shaped plucked string instrument used by the Ata Manobo tribe. It is carved from a single piece of wood and produces haunting melodies that accompany epic chants and storytelling.',
      content: '''
The Kudyapi: Heart of Manobo Music

Construction:
• Made from a single piece of jackfruit or other resonant wood
• Boat-shaped body with 2-4 strings traditionally made from abaca fiber
• Modern versions may use nylon or steel strings
• Length typically ranges from 60-90 cm

Cultural Significance:
The kudyapi is more than just a musical instrument - it's a vessel for preserving oral traditions. Master players, called "ma-udyapi," spend years learning not just the techniques but also the stories and legends that each melody carries.

Playing Techniques:
• Plucked with fingernails or small plectrum
• Produces both melody and rhythmic accompaniment
• Often played during "tudling" (epic chant performances)
• Used in courtship rituals and community gatherings

Sound Characteristics:
The instrument produces a gentle, melancholic tone that perfectly complements the Manobo's introspective musical style. The resonance of the wooden body creates rich harmonics that fill the forest clearings where it's traditionally played.
      ''',
      media: [
        MediaItem(type: MediaType.audio, url: 'kudyapi_sample.mp3', title: 'Traditional Kudyapi Melody'),
        MediaItem(type: MediaType.video, url: 'kudyapi_making.mp4', title: 'How to Make a Kudyapi'),
      ],
      shareUrl: 'https://hunisatribu.museum/exhibit/ATM_INST_001',
      qrCode: 'ATM_INST_001',
    ),
    
    // Mansaka Dance
    'MSK_DANCE_001': QRContent(
      id: 'MSK_DANCE_001',
      type: QRContentType.dance,
      tribe: 'Mansaka',
      title: 'Binanog (Eagle Dance)',
      description: 'The Binanog is a traditional courtship dance of the Mansaka people that mimics the flight patterns and mating rituals of the Philippine eagle, their sacred bird.',
      content: '''
Binanog: Dance of the Sacred Eagle

Origin and Meaning:
The Binanog dance draws its inspiration from the majestic Philippine eagle (Pithecophaga jefferyi), considered sacred by the Mansaka people. The dance represents the courtship behavior of eagles, with dancers moving gracefully to imitate the bird's soaring flight and elaborate mating rituals.

Performance Elements:
• Performed by pairs representing male and female eagles
• Dancers wear elaborate feathered headdresses and arm extensions
• Movements include swooping, circling, and intricate hand gestures
• Accompanied by traditional gongs and bamboo instruments

Cultural Context:
Traditionally performed during harvest festivals and wedding ceremonies, the Binanog serves multiple purposes:
- Celebration of nature's abundance
- Blessing for new couples
- Connection with ancestral spirits
- Preservation of ecological awareness

Costume Details:
Male dancers wear:
• Large feathered headdresses with eagle feather replicas
• Earth-toned traditional clothing with geometric patterns
• Arm extensions with feather attachments for wing simulation

Female dancers wear:
• Smaller, more delicate headdresses
• Flowing skirts that mimic tail feather movement
• Intricate beadwork representing eagle markings

The dance typically lasts 15-20 minutes and tells the story of courtship, union, and the continuation of life cycles in nature.
      ''',
      media: [
        MediaItem(type: MediaType.video, url: 'binanog_performance.mp4', title: 'Complete Binanog Performance'),
        MediaItem(type: MediaType.audio, url: 'binanog_music.mp3', title: 'Traditional Binanog Music'),
        MediaItem(type: MediaType.image, url: 'binanog_costume.jpg', title: 'Traditional Costume Details'),
      ],
      shareUrl: 'https://hunisatribu.museum/exhibit/MSK_DANCE_001',
      qrCode: 'MSK_DANCE_001',
    ),
    
    // Mandaya Textile
    'MDY_TEXT_001': QRContent(
      id: 'MDY_TEXT_001',
      type: QRContentType.textile,
      tribe: 'Mandaya',
      title: 'Dagmay (Traditional Weaving)',
      description: 'Dagmay is the traditional textile art of the Mandaya people, featuring intricate geometric patterns that tell stories of their ancestors and natural world.',
      content: '''
Dagmay: Threads of Mandaya Heritage

The Art of Dagmay:
Dagmay refers to both the traditional backstrap loom used by Mandaya women and the beautiful textiles created with it. This ancient weaving technique has been passed down through generations of Mandaya women, serving as a primary form of artistic expression and cultural preservation.

Weaving Process:
• Abaca fibers are hand-processed and dyed with natural materials
• Dyes come from local plants: indigo for blue, turmeric for yellow, bark for red
• The backstrap loom allows for precise tension control
• Weaving can take several weeks to months for complex pieces

Traditional Patterns:
The geometric designs are not merely decorative but carry deep cultural meanings:

"Sinamuk" - Diamond patterns representing the scales of the sacred python
"Linantay" - Human figures depicting ancestors and family lineage  
"Pinagpagan" - Leaf motifs symbolizing growth and prosperity
"Binasbasan" - Zigzag patterns representing the flow of rivers

Cultural Significance:
Each woven piece serves specific purposes:
- Ceremonial garments for rituals and celebrations
- Wedding gifts symbolizing the bride's skills and family honor
- Trade items for inter-tribal commerce
- Sacred cloths for spiritual ceremonies

Modern Challenges:
While the tradition continues, master weavers are becoming rare. Efforts to preserve this art include:
- Training programs for younger generations
- Documentation of traditional patterns and techniques
- Fair trade initiatives to support Mandaya weavers
- Cultural festivals showcasing dagmay artistry

A single traditional tapis (women's wraparound skirt) can contain over 50 different pattern combinations, each requiring precise memory and skill to execute correctly.
      ''',
      media: [
        MediaItem(type: MediaType.image, url: 'dagmay_patterns.jpg', title: 'Traditional Dagmay Patterns'),
        MediaItem(type: MediaType.video, url: 'weaving_process.mp4', title: 'Master Weaver at Work'),
        MediaItem(type: MediaType.audio, url: 'weaving_songs.mp3', title: 'Traditional Weaving Songs'),
      ],
      shareUrl: 'https://hunisatribu.museum/exhibit/MDY_TEXT_001',
      qrCode: 'MDY_TEXT_001',
    ),
  };

  static QRContent? getContentByQRCode(String qrCode) {
    return _mockData[qrCode];
  }

  static List<QRContent> getAllContent() {
    return _mockData.values.toList();
  }

  static List<QRContent> getContentByTribe(String tribe) {
    return _mockData.values
        .where((content) => content.tribe.toLowerCase() == tribe.toLowerCase())
        .toList();
  }

  static List<QRContent> getContentByType(QRContentType type) {
    return _mockData.values
        .where((content) => content.type == type)
        .toList();
  }

  static String generateShareableLink(String qrCode) {
    final content = getContentByQRCode(qrCode);
    if (content != null) {
      return content.shareUrl;
    }
    return 'https://hunisatribu.museum/exhibit/not-found';
  }
}

enum QRContentType {
  instrument,
  dance,
  textile,
  story,
  ritual,
  craft,
  food,
  music,
}

enum MediaType {
  image,
  audio,
  video,
}

class QRContent {
  final String id;
  final QRContentType type;
  final String tribe;
  final String title;
  final String description;
  final String content;
  final List<MediaItem> media;
  final String shareUrl;
  final String qrCode;

  QRContent({
    required this.id,
    required this.type,
    required this.tribe,
    required this.title,
    required this.description,
    required this.content,
    required this.media,
    required this.shareUrl,
    required this.qrCode,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'tribe': tribe,
      'title': title,
      'description': description,
      'content': content,
      'media': media.map((m) => m.toJson()).toList(),
      'shareUrl': shareUrl,
      'qrCode': qrCode,
    };
  }

  static QRContent fromJson(Map<String, dynamic> json) {
    return QRContent(
      id: json['id'],
      type: QRContentType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => QRContentType.story,
      ),
      tribe: json['tribe'],
      title: json['title'],
      description: json['description'],
      content: json['content'],
      media: (json['media'] as List)
          .map((m) => MediaItem.fromJson(m))
          .toList(),
      shareUrl: json['shareUrl'],
      qrCode: json['qrCode'],
    );
  }
}

class MediaItem {
  final MediaType type;
  final String url;
  final String title;
  final String? description;

  MediaItem({
    required this.type,
    required this.url,
    required this.title,
    this.description,
  });

  Map<String, dynamic> toJson() {
    return {
      'type': type.name,
      'url': url,
      'title': title,
      'description': description,
    };
  }

  static MediaItem fromJson(Map<String, dynamic> json) {
    return MediaItem(
      type: MediaType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => MediaType.image,
      ),
      url: json['url'],
      title: json['title'],
      description: json['description'],
    );
  }
}