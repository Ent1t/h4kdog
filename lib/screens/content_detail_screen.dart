import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'dart:math' as math;
import '../services/qr_content_service.dart';
import '../utils/app_colors.dart';

class ContentDetailScreen extends StatefulWidget {
  final QRContent content;
  
  const ContentDetailScreen({super.key, required this.content});

  @override
  State<ContentDetailScreen> createState() => _ContentDetailScreenState();
}

class _ContentDetailScreenState extends State<ContentDetailScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _floatController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _floatAnimation;
  
  int _selectedMediaIndex = 0;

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
    
    _floatController = AnimationController(
      duration: const Duration(seconds: 3),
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
    
    _floatAnimation = Tween<double>(
      begin: -5.0,
      end: 5.0,
    ).animate(CurvedAnimation(
      parent: _floatController,
      curve: Curves.easeInOut,
    ));

    _fadeController.forward();
    _slideController.forward();
    _floatController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _floatController.dispose();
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
              AppColors.deepForest,
              AppColors.forestGreen,
              AppColors.darkestGreen,
            ],
          ),
        ),
        child: Stack(
          children: [
            // Floating tribal pattern background
            _buildFloatingPatterns(),
            
            // Main content
            CustomScrollView(
              slivers: [
                _buildSliverAppBar(),
                _buildContentSliver(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingPatterns() {
    return AnimatedBuilder(
      animation: _floatAnimation,
      builder: (context, child) {
        return Positioned.fill(
          child: CustomPaint(
            painter: ContentPatternPainter(_floatAnimation.value),
          ),
        );
      },
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 120,
      floating: false,
      pinned: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: GestureDetector(
        onTap: () {
          HapticFeedback.lightImpact();
          Navigator.pop(context);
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
      actions: [
        GestureDetector(
          onTap: () {
            HapticFeedback.lightImpact();
            _showShareOptions();
          },
          child: Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.deepForest.withOpacity(0.8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.share,
              color: AppColors.tribalGold,
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            HapticFeedback.lightImpact();
            _showQRCode();
          },
          child: Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.deepForest.withOpacity(0.8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.qr_code,
              color: AppColors.tribalGold,
            ),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.deepForest.withOpacity(0.8),
                Colors.transparent,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContentSliver() {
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
                _buildHeader(),
                const SizedBox(height: 30),
                _buildMediaSection(),
                const SizedBox(height: 30),
                _buildContentSection(),
                const SizedBox(height: 30),
                _buildRelatedContent(),
                const SizedBox(height: 100), // Bottom padding for floating action
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tribe and type badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.tribalGold.withOpacity(0.2),
                AppColors.lightGold.withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: AppColors.tribalGold.withOpacity(0.5),
            ),
          ),
          child: Text(
            '${widget.content.tribe} • ${widget.content.type.name.toUpperCase()}',
            style: const TextStyle(
              color: AppColors.tribalGold,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
          ),
        ),
        
        const SizedBox(height: 20),
        
        // Title
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [
              AppColors.tribalGold,
              AppColors.lightGold,
              AppColors.darkGold,
            ],
          ).createShader(bounds),
          child: Text(
            widget.content.title,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
              color: Colors.white,
              height: 1.2,
            ),
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Description
        Text(
          widget.content.description,
          style: const TextStyle(
            color: AppColors.lightText,
            fontSize: 18,
            height: 1.6,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }

  Widget _buildMediaSection() {
    if (widget.content.media.isEmpty) return const SizedBox.shrink();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'MEDIA GALLERY',
          style: TextStyle(
            color: AppColors.tribalGold,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Media preview
        Container(
          height: 200,
          decoration: BoxDecoration(
            color: AppColors.forestGreen,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.tribalGold.withOpacity(0.3),
            ),
          ),
          child: Stack(
            children: [
              // Media placeholder
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _getMediaIcon(widget.content.media[_selectedMediaIndex].type),
                      size: 60,
                      color: AppColors.tribalGold,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      widget.content.media[_selectedMediaIndex].title,
                      style: const TextStyle(
                        color: AppColors.whiteText,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.content.media[_selectedMediaIndex].type.name.toUpperCase(),
                      style: TextStyle(
                        color: AppColors.lightText.withOpacity(0.7),
                        fontSize: 12,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Play button overlay for audio/video
              if (widget.content.media[_selectedMediaIndex].type == MediaType.audio ||
                  widget.content.media[_selectedMediaIndex].type == MediaType.video)
                Center(
                  child: GestureDetector(
                    onTap: () {
                      HapticFeedback.mediumImpact();
                      _playMedia(widget.content.media[_selectedMediaIndex]);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.tribalGold.withOpacity(0.9),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.play_arrow,
                        color: AppColors.deepForest,
                        size: 32,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        
        // Media selector
        if (widget.content.media.length > 1) ...[
          const SizedBox(height: 16),
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.content.media.length,
              itemBuilder: (context, index) {
                final isSelected = index == _selectedMediaIndex;
                return GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    setState(() {
                      _selectedMediaIndex = index;
                    });
                  },
                  child: Container(
                    width: 60,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: isSelected 
                          ? AppColors.tribalGold.withOpacity(0.3)
                          : AppColors.forestGreen.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected 
                            ? AppColors.tribalGold
                            : AppColors.tribalGold.withOpacity(0.3),
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _getMediaIcon(widget.content.media[index].type),
                          color: isSelected 
                              ? AppColors.tribalGold
                              : AppColors.lightText,
                          size: 20,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${index + 1}',
                          style: TextStyle(
                            color: isSelected 
                                ? AppColors.tribalGold
                                : AppColors.lightText,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildContentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'DETAILED INFORMATION',
          style: TextStyle(
            color: AppColors.tribalGold,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        
        const SizedBox(height: 16),
        
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.forestGreen.withOpacity(0.5),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.tribalGold.withOpacity(0.2),
            ),
          ),
          child: Text(
            widget.content.content,
            style: const TextStyle(
              color: AppColors.whiteText,
              fontSize: 16,
              height: 1.8,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRelatedContent() {
    final relatedContent = QRContentService.getContentByTribe(widget.content.tribe)
        .where((content) => content.id != widget.content.id)
        .take(3)
        .toList();
    
    if (relatedContent.isEmpty) return const SizedBox.shrink();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'MORE FROM ${widget.content.tribe.toUpperCase()}',
          style: const TextStyle(
            color: AppColors.tribalGold,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        
        const SizedBox(height: 16),
        
        ...relatedContent.map((content) => Container(
          margin: const EdgeInsets.only(bottom: 12),
          child: GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => ContentDetailScreen(content: content),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.forestGreen.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.tribalGold.withOpacity(0.2),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    _getContentTypeIcon(content.type),
                    color: AppColors.tribalGold,
                    size: 24,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          content.title,
                          style: const TextStyle(
                            color: AppColors.whiteText,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          content.type.name.toUpperCase(),
                          style: TextStyle(
                            color: AppColors.lightText.withOpacity(0.7),
                            fontSize: 12,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios,
                    color: AppColors.tribalGold,
                    size: 16,
                  ),
                ],
              ),
            ),
          ),
        )),
      ],
    );
  }

  IconData _getMediaIcon(MediaType type) {
    switch (type) {
      case MediaType.image:
        return Icons.image;
      case MediaType.audio:
        return Icons.audiotrack;
      case MediaType.video:
        return Icons.play_circle;
    }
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

  void _playMedia(MediaItem media) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.forestGreen,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          'Playing ${media.type.name}',
          style: const TextStyle(
            color: AppColors.tribalGold,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _getMediaIcon(media.type),
              size: 64,
              color: AppColors.tribalGold,
            ),
            const SizedBox(height: 16),
            Text(
              media.title,
              style: const TextStyle(
                color: AppColors.whiteText,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'This is a demo. In a real app, this would play: ${media.url}',
              style: TextStyle(
                color: AppColors.lightText.withOpacity(0.8),
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Close',
              style: TextStyle(color: AppColors.tribalGold),
            ),
          ),
        ],
      ),
    );
  }

  void _showShareOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.forestGreen,
              AppColors.deepForest,
            ],
          ),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 50,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.tribalGold.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            
            const SizedBox(height: 20),
            
            const Text(
              'Share This Exhibit',
              style: TextStyle(
                color: AppColors.tribalGold,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 30),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildShareOption(
                  icon: Icons.link,
                  label: 'Copy Link',
                  onTap: () {
                    Navigator.pop(context);
                    Clipboard.setData(ClipboardData(text: widget.content.shareUrl));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Link copied to clipboard'),
                        backgroundColor: AppColors.tribalGold,
                      ),
                    );
                  },
                ),
                _buildShareOption(
                  icon: Icons.qr_code,
                  label: 'QR Code',
                  onTap: () {
                    Navigator.pop(context);
                    _showQRCode();
                  },
                ),
                _buildShareOption(
                  icon: Icons.share,
                  label: 'Share',
                  onTap: () {
                    Navigator.pop(context);
                    Share.share(
                      'Check out this ${widget.content.tribe} exhibit: ${widget.content.title}\n\n${widget.content.description}\n\nView more: ${widget.content.shareUrl}',
                      subject: '${widget.content.tribe} Cultural Exhibit',
                    );
                  },
                ),
              ],
            ),
            
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildShareOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.tribalGold.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.tribalGold.withOpacity(0.3),
              ),
            ),
            child: Icon(
              icon,
              color: AppColors.tribalGold,
              size: 28,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.lightText,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  void _showQRCode() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.whiteText,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          'QR Code',
          style: TextStyle(
            color: AppColors.deepForest,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // QR Code placeholder
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: AppColors.deepForest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.qr_code_2,
                    color: AppColors.whiteText,
                    size: 80,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'QR Code',
                    style: TextStyle(
                      color: AppColors.whiteText,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              widget.content.qrCode,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
                color: AppColors.deepForest,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Scan this QR code to view this exhibit',
              style: TextStyle(
                color: AppColors.deepForest.withOpacity(0.7),
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Close',
              style: TextStyle(color: AppColors.deepForest),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Clipboard.setData(ClipboardData(text: widget.content.shareUrl));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Share link copied to clipboard'),
                  backgroundColor: AppColors.tribalGold,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.tribalGold,
              foregroundColor: AppColors.deepForest,
            ),
            child: const Text('Copy Link'),
          ),
        ],
      ),
    );
  }
}

// Custom painter for floating tribal patterns
class ContentPatternPainter extends CustomPainter {
  final double offset;
  
  ContentPatternPainter(this.offset);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.tribalGold.withOpacity(0.05)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    // Draw floating diamond patterns
    for (int i = 0; i < 8; i++) {
      final x = (i * size.width / 8) + offset * (i.isEven ? 1 : -1);
      final y = size.height * 0.2 + (i * 50) + offset;
      
      final path = Path();
      path.moveTo(x, y - 15);
      path.lineTo(x + 10, y);
      path.lineTo(x, y + 15);
      path.lineTo(x - 10, y);
      path.close();
      
      canvas.drawPath(path, paint);
    }

    // Draw subtle connecting lines
    for (int i = 0; i < 3; i++) {
      final y = size.height * (0.3 + i * 0.2) + offset;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint..strokeWidth = 0.5,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}