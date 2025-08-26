import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:share_plus/share_plus.dart';
import '../utils/app_colors.dart';
import '../services/qr_content_service.dart';
import '../screens/content_detail_screen.dart';

class QRScannerScreen extends StatefulWidget {
  const QRScannerScreen({super.key});

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  MobileScannerController cameraController = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    facing: CameraFacing.back,
    torchEnabled: false,
  );
  
  String? barcodeResult;
  bool isScanning = true;
  String? errorMessage;
  bool torchEnabled = false;

  @override
  void initState() {
    super.initState();
    cameraController.start();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepForest,
      appBar: AppBar(
        title: const Text(
          'QR Scanner',
          style: TextStyle(
            color: AppColors.tribalGold,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        actions: [
          // Toggle flashlight
          IconButton(
            icon: Icon(
              torchEnabled ? Icons.flash_on : Icons.flash_off,
              color: torchEnabled ? AppColors.tribalGold : AppColors.lightText,
            ),
            onPressed: () async {
              try {
                await cameraController.toggleTorch();
                setState(() {
                  torchEnabled = !torchEnabled;
                });
                HapticFeedback.lightImpact();
              } catch (e) {
                print('Error toggling torch: $e');
              }
            },
          ),
          // Switch camera
          IconButton(
            icon: const Icon(
              Icons.cameraswitch,
              color: AppColors.lightText,
            ),
            onPressed: () async {
              try {
                await cameraController.switchCamera();
                HapticFeedback.lightImpact();
              } catch (e) {
                print('Error switching camera: $e');
              }
            },
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            flex: 4,
            child: Stack(
              children: [
                // Camera preview
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                  child: MobileScanner(
                    controller: cameraController,
                    onDetect: (capture) {
                      if (!isScanning) return;
                      
                      final List<Barcode> barcodes = capture.barcodes;
                      if (barcodes.isNotEmpty) {
                        final barcode = barcodes.first;
                        final qrData = barcode.rawValue ?? '';
                        
                        setState(() {
                          barcodeResult = qrData;
                          isScanning = false;
                          errorMessage = null;
                        });
                        
                        HapticFeedback.mediumImpact();
                        _handleQRCodeDetection(qrData);
                      }
                    },
                  ),
                ),
                
                // Scanning overlay
                if (isScanning) _buildScanningOverlay(),
                
                // Demo QR codes floating buttons
                if (isScanning) _buildDemoQRButtons(),
              ],
            ),
          ),
          
          // Bottom section
          Expanded(
            flex: 1,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20.0),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.forestGreen,
                    AppColors.deepForest,
                  ],
                ),
              ),
              child: _buildBottomContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScanningOverlay() {
    return Container(
      decoration: ShapeDecoration(
        shape: QrScannerOverlayShape(
          borderColor: AppColors.tribalGold,
          borderRadius: 20,
          borderLength: 40,
          borderWidth: 4,
          cutOutSize: 280,
          overlayColor: AppColors.deepForest.withOpacity(0.8),
        ),
      ),
      child: const Center(
        child: Padding(
          padding: EdgeInsets.only(top: 350),
          child: Text(
            'Align QR code within the frame',
            style: TextStyle(
              color: AppColors.tribalGold,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDemoQRButtons() {
    final demoQRCodes = ['ATM_INST_001', 'MSK_DANCE_001', 'MDY_TEXT_001'];
    
    return Positioned(
      top: 20,
      left: 20,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.tribalGold.withOpacity(0.9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'Demo QR Codes',
              style: TextStyle(
                color: AppColors.deepForest,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 8),
          ...demoQRCodes.map((qrCode) {
            final content = QRContentService.getContentByQRCode(qrCode);
            return Container(
              margin: const EdgeInsets.only(bottom: 4),
              child: ElevatedButton(
                onPressed: () {
                  HapticFeedback.lightImpact();
                  _simulateQRScan(qrCode);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.tribalGold.withOpacity(0.8),
                  foregroundColor: AppColors.deepForest,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  content?.tribe ?? qrCode,
                  style: const TextStyle(fontSize: 10),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildBottomContent() {
    if (barcodeResult != null) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.check_circle,
            color: AppColors.tribalGold,
            size: 32,
          ),
          const SizedBox(height: 8),
          const Text(
            'QR Code Detected!',
            style: TextStyle(
              color: AppColors.tribalGold,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _resetScanner,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.tribalGold,
              foregroundColor: AppColors.deepForest,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
            ),
            child: const Text('Scan Another'),
          ),
        ],
      );
    } else if (errorMessage != null) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            color: AppColors.error,
            size: 32,
          ),
          const SizedBox(height: 8),
          Text(
            errorMessage!,
            style: const TextStyle(color: AppColors.error),
            textAlign: TextAlign.center,
          ),
        ],
      );
    } else {
      return const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.qr_code_scanner,
            color: AppColors.tribalGold,
            size: 32,
          ),
          SizedBox(height: 8),
          Text(
            'Point camera at QR code',
            style: TextStyle(
              color: AppColors.lightText,
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Text(
            'Use demo buttons for testing',
            style: TextStyle(
              color: AppColors.lightText,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      );
    }
  }

  void _simulateQRScan(String qrCode) {
    setState(() {
      barcodeResult = qrCode;
      isScanning = false;
      errorMessage = null;
    });
    _handleQRCodeDetection(qrCode);
  }

  void _handleQRCodeDetection(String qrData) {
    final content = QRContentService.getContentByQRCode(qrData);
    
    if (content != null) {
      _showContentPreview(content);
    } else {
      _showUnknownQRDialog(qrData);
    }
  }

  void _showContentPreview(QRContent content) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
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
          children: [
            // Handle bar
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 50,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.tribalGold.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            
            // Content preview
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Type badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.tribalGold.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.tribalGold.withOpacity(0.5),
                        ),
                      ),
                      child: Text(
                        '${content.tribe} • ${content.type.name.toUpperCase()}',
                        style: const TextStyle(
                          color: AppColors.tribalGold,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Title
                    Text(
                      content.title,
                      style: const TextStyle(
                        color: AppColors.whiteText,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    
                    const SizedBox(height: 12),
                    
                    // Description
                    Text(
                      content.description,
                      style: const TextStyle(
                        color: AppColors.lightText,
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),
                    
                    const SizedBox(height: 20),
                    
                    // Media count
                    if (content.media.isNotEmpty) ...[
                      Row(
                        children: [
                          const Icon(
                            Icons.photo_library,
                            color: AppColors.tribalGold,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${content.media.length} media items',
                            style: const TextStyle(
                              color: AppColors.lightText,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                    
                    const Spacer(),
                    
                    // Action buttons
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ContentDetailScreen(content: content),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.tribalGold,
                              foregroundColor: AppColors.deepForest,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'VIEW DETAILS',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                        ),
                        
                        const SizedBox(width: 12),
                        
                        ElevatedButton(
                          onPressed: () {
                            HapticFeedback.lightImpact();
                            Share.share(
                              'Check out this ${content.tribe} exhibit: ${content.title}\n\n${content.description}\n\nView more: ${content.shareUrl}',
                              subject: '${content.tribe} Cultural Exhibit',
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.forestGreen,
                            foregroundColor: AppColors.tribalGold,
                            padding: const EdgeInsets.all(16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: BorderSide(
                                color: AppColors.tribalGold.withOpacity(0.3),
                              ),
                            ),
                          ),
                          child: const Icon(Icons.share),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showUnknownQRDialog(String qrData) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.forestGreen,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'QR Code Detected',
            style: TextStyle(
              color: AppColors.tribalGold,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.qr_code,
                size: 64,
                color: AppColors.tribalGold,
              ),
              const SizedBox(height: 16),
              const Text(
                'This QR code is not recognized as a museum exhibit. It contains:',
                style: TextStyle(
                  color: AppColors.lightText,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.deepForest,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.tribalGold.withOpacity(0.3)),
                ),
                child: SelectableText(
                  qrData,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 12,
                    color: AppColors.whiteText,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _resetScanner();
              },
              child: const Text(
                'Scan Another',
                style: TextStyle(color: AppColors.tribalGold),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.tribalGold,
                foregroundColor: AppColors.deepForest,
              ),
              child: const Text('Done'),
            ),
          ],
        );
      },
    );
  }

  void _resetScanner() {
    setState(() {
      barcodeResult = null;
      isScanning = true;
      errorMessage = null;
    });
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }
}

// Custom overlay shape for QR scanner
class QrScannerOverlayShape extends ShapeBorder {
  const QrScannerOverlayShape({
    this.borderColor = Colors.red,
    this.borderWidth = 3.0,
    this.overlayColor = const Color.fromRGBO(0, 0, 0, 80),
    this.borderRadius = 0,
    this.borderLength = 40,
    this.cutOutSize = 250,
  });

  final Color borderColor;
  final double borderWidth;
  final Color overlayColor;
  final double borderRadius;
  final double borderLength;
  final double cutOutSize;

  @override
  EdgeInsetsGeometry get dimensions => const EdgeInsets.all(10);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return Path()
      ..fillType = PathFillType.evenOdd
      ..addPath(getOuterPath(rect), Offset.zero);
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    Path getLeftTopPath(Rect rect) {
      return Path()
        ..moveTo(rect.left, rect.bottom)
        ..lineTo(rect.left, rect.top + borderRadius)
        ..quadraticBezierTo(rect.left, rect.top, rect.left + borderRadius, rect.top)
        ..lineTo(rect.right, rect.top);
    }

    return getLeftTopPath(rect)
      ..lineTo(rect.right, rect.bottom)
      ..lineTo(rect.left, rect.bottom)
      ..lineTo(rect.left, rect.top);
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    final width = rect.width;
    final height = rect.height;
    final cutOutWidth = cutOutSize < width ? cutOutSize : width - borderWidth;
    final cutOutHeight = cutOutSize < height ? cutOutSize : height - borderWidth;

    final backgroundPath = Path()
      ..addRect(rect)
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: rect.center,
            width: cutOutWidth,
            height: cutOutHeight,
          ),
          Radius.circular(borderRadius),
        ),
      )
      ..fillType = PathFillType.evenOdd;
    
    final backgroundPaint = Paint()
      ..color = overlayColor
      ..style = PaintingStyle.fill;
    
    canvas.drawPath(backgroundPath, backgroundPaint);

    // Draw the corners
    final borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth;

    final path = Path()
      ..moveTo(rect.center.dx - cutOutWidth / 2, rect.center.dy - cutOutHeight / 2)
      ..lineTo(rect.center.dx - cutOutWidth / 2 + borderLength, rect.center.dy - cutOutHeight / 2)
      ..moveTo(rect.center.dx - cutOutWidth / 2, rect.center.dy - cutOutHeight / 2)
      ..lineTo(rect.center.dx - cutOutWidth / 2, rect.center.dy - cutOutHeight / 2 + borderLength)
      ..moveTo(rect.center.dx + cutOutWidth / 2, rect.center.dy - cutOutHeight / 2)
      ..lineTo(rect.center.dx + cutOutWidth / 2 - borderLength, rect.center.dy - cutOutHeight / 2)
      ..moveTo(rect.center.dx + cutOutWidth / 2, rect.center.dy - cutOutHeight / 2)
      ..lineTo(rect.center.dx + cutOutWidth / 2, rect.center.dy - cutOutHeight / 2 + borderLength)
      ..moveTo(rect.center.dx - cutOutWidth / 2, rect.center.dy + cutOutHeight / 2)
      ..lineTo(rect.center.dx - cutOutWidth / 2 + borderLength, rect.center.dy + cutOutHeight / 2)
      ..moveTo(rect.center.dx - cutOutWidth / 2, rect.center.dy + cutOutHeight / 2)
      ..lineTo(rect.center.dx - cutOutWidth / 2, rect.center.dy + cutOutHeight / 2 - borderLength)
      ..moveTo(rect.center.dx + cutOutWidth / 2, rect.center.dy + cutOutHeight / 2)
      ..lineTo(rect.center.dx + cutOutWidth / 2 - borderLength, rect.center.dy + cutOutHeight / 2)
      ..moveTo(rect.center.dx + cutOutWidth / 2, rect.center.dy + cutOutHeight / 2)
      ..lineTo(rect.center.dx + cutOutWidth / 2, rect.center.dy + cutOutHeight / 2 - borderLength);

    canvas.drawPath(path, borderPaint);
  }

  @override
  ShapeBorder scale(double t) {
    return QrScannerOverlayShape(
      borderColor: borderColor,
      borderWidth: borderWidth,
      overlayColor: overlayColor,
    );
  }
}