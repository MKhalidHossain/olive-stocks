import 'dart:math';

import 'package:flutter/material.dart';

class ProtfolioAllocations extends StatefulWidget {
  const ProtfolioAllocations({super.key});

  @override
  State<ProtfolioAllocations> createState() => _ProtfolioAllocationsState();
}

class _ProtfolioAllocationsState extends State<ProtfolioAllocations>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  int selectedChipIndex = 0;
  List<String> tabs = ["company", "Sector", "MarkerCap"];
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: const BackButton(color: Colors.black),
        title: const Text('Protfolio Allocations'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(24)),
                  border: Border.all(color: Colors.grey, width: 0.5),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Portfolio Distribution Analysis',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Comparing New Portfolio (March 2025) with Average Portfolio Allocation ',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 16),

                      Container(
                        height: 40,
                        width: double.infinity,
                        child: TabBar(
                          controller: _tabController,
                          isScrollable: true,
                          indicator: const BoxDecoration(
                            color:
                                Colors
                                    .transparent, // No default indicator overlay
                          ),
                          labelPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                          ),
                          tabs: List.generate(
                            tabs.length,
                            (index) => GestureDetector(
                              onTap: () {
                                _tabController.animateTo(index);
                                setState(() {
                                  selectedChipIndex =
                                      index; // Keep in sync if you're using this variable
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color:
                                      _tabController.index == index
                                          ? const Color(
                                            0xff28A745,
                                          ) // Selected tab - green
                                          : const Color(
                                            0xffEAF6EC,
                                          ), // Unselected tab - light green
                                  border: Border.all(
                                    color:
                                        Colors
                                            .white, // White border like your chips
                                    width: 1,
                                  ),
                                ),
                                child: Text(
                                  tabs[index],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color:
                                        _tabController.index == index
                                            ? Colors
                                                .white // Selected tab text - white
                                            : Colors
                                                .black, // Unselected tab text - green
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        height: 400,
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            CompanyTab(),
                            Text('Sector'),
                            Text('MarketCap'),
                          ],
                        ),
                      ),

                      Container(
                        width: double.infinity,
                        height: 600,
                        margin: const EdgeInsets.all(10),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Color(0xffF9FAFB),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          children: [
                            Text(
                              "Average Portfolio",
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 36),

                            AverageProtfolioWidget(
                              // give the value as double...
                              textQNTM: 10.95,
                              textORBT: 7.96,
                              textTERA: 6.75,
                              textSTLR: 6.00,
                              textVRTX: 5.35,
                              textOTHERS: 62.99,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NewProtfolioWidget extends StatefulWidget {
  final double percent; // 0–100
  final double size; // The total size of the circular widget
  final Color fontColor;
  final bool isPartner;
  final String? title;
  const NewProtfolioWidget({
    super.key,
    required this.percent,
    this.size = 30,
    this.fontColor = Colors.black,
    this.isPartner = false,
    required this.title,
  });

  @override
  State<NewProtfolioWidget> createState() => _NewProtfolioWidgetState();
}

class _NewProtfolioWidgetState extends State<NewProtfolioWidget> {
  @override
  Widget build(BuildContext context) {
    final double clampedPercent = widget.percent.clamp(0, 100).toDouble();
    final double progressValue = (clampedPercent / 100.0);
    final double strokeWidth = widget.size * 0.08;
    //final double fontSize = widget.size * 0.30; //0.25 defalult
    return Column(
      children: [
        SizedBox(
          width: widget.size,
          height: widget.size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: widget.size,
                height: widget.size,
                child: CircularProgressIndicator(
                  strokeCap: StrokeCap.round,
                  value: progressValue,
                  strokeWidth: strokeWidth,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    _getProgressColor(clampedPercent, widget.isPartner),
                  ),
                  backgroundColor: Color(0xffD9D9D9), // Light gray background
                ),
              ),
              // Text(
              //   '${clampedPercent.toInt()}',
              //   style: TextStyle(
              //     fontWeight: FontWeight.w400,
              //     fontSize: fontSize,
              //     color: widget.fontColor,
              //   ),
              // ),
            ],
          ),
        ),
        const SizedBox(height: 36),
        Container(
          width: 220,
          height: 30,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                widget.title!,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: widget.fontColor,
                ),
              ),
              Text(
                (widget.percent.toDouble()).toStringAsFixed(2) + '%',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: widget.fontColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Color _getProgressColor(double percent, bool isPartner) {
    if (isPartner == false)
      return Colors.green;
    else
      return Colors.green;

    // if (percent >= 75) return Color(0xff4B91C9);
    // if (percent >= 50) return Color(0xff4B91C9);
    //;return Color(0xff4B91C9);
  }
}

class CompanyTab extends StatelessWidget {
  const CompanyTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Color(0xffF9FAFB),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            const SizedBox(height: 36),
            Text(
              'New Portfolio Mar 2025',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 18,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 36),

            NewProtfolioWidget(title: 'STLR', percent: 84, size: 160),
          ],
        ),
      ),
    );
  }
}

class MultiColorCircleIndicator extends StatelessWidget {
  final double size;
  final Map<String, double> segments;

  const MultiColorCircleIndicator({
    super.key,
    required this.size,
    required this.segments,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _MultiColorCirclePainter(segments)),
    );
  }
}

class _MultiColorCirclePainter extends CustomPainter {
  final Map<String, double> segments;
  final List<Color> colors = const [
    Color(0xff28A745), // QNTM
    Color(0xff34C759), // ORBT
    Color(0xff40D86C), // TERA
    Color(0xff4CE87F), // STLR
    Color(0xff58F792), // VRTX
    Color(0xffE2E8F0), // OTHERS
  ];

  _MultiColorCirclePainter(this.segments);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;
    final strokeWidth = size.width * 0.08;

    final bgPaint =
        Paint()
          ..color = const Color(0xffD9D9D9) // grey background & gap color
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round;

    final arcPaint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round;

    // Draw full background grey ring
    canvas.drawCircle(center, radius - strokeWidth / 2, bgPaint);

    // Total available angle
    const gapPercent = 4.0; // gap size (percent of 100)
    final gapRadians = 2 * pi * (gapPercent / 100);

    final anglePerPercent = 2 * pi / 100;
    double startAngle = -pi / 2;

    int colorIndex = 0;

    segments.forEach((label, percent) {
      final sweepAngle = anglePerPercent * percent - gapRadians;
      if (sweepAngle <= 0) return; // skip if not enough space

      arcPaint.color = colors[colorIndex % colors.length];

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
        startAngle,
        sweepAngle,
        false,
        arcPaint,
      );

      startAngle += anglePerPercent * percent;
      colorIndex++;
    });
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class AverageProtfolioWidget extends StatefulWidget {
  // final double percent; // 0–100
  final double size; // The total size of the circular widget
  final Color fontColor;
  final bool isPartner;
  final double? textQNTM;
  final double? textORBT;
  final double? textTERA;
  final double? textSTLR;
  final double? textVRTX;
  final double? textOTHERS;

  const AverageProtfolioWidget({
    super.key,
    //  required this.percent,
    this.size = 160,
    this.fontColor = Colors.black,
    this.isPartner = false,

    required this.textQNTM,
    required this.textORBT,
    required this.textTERA,
    required this.textSTLR,
    required this.textVRTX,
    required this.textOTHERS,
  });

  // const AverageProtfolioWidget({
  //   super.key,
  //   required this.percent,
  //   this.size = 160,
  //   this.fontColor = Colors.black,
  //   this.isPartner = false,
  //   required this.title,
  // });

  @override
  State<AverageProtfolioWidget> createState() => _AverageProtfolioWidgetState();
}

class _AverageProtfolioWidgetState extends State<AverageProtfolioWidget> {
  Widget build(BuildContext context) {
    return Column(
      children: [
        MultiColorCircleIndicator(
          size: widget.size,
          segments: {
            'QNTM': widget.textQNTM!,
            'ORBT': widget.textORBT!,
            'TERA': widget.textTERA!,
            'STLR': widget.textSTLR!,
            'VRTX': widget.textVRTX!,
            'OTHERS': widget.textOTHERS!,
          },
        ),

        const SizedBox(height: 36),
        Column(
          children: [
            Container(
              width: 220,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            height: 15,
                            width: 15,
                            decoration: BoxDecoration(
                              color: Color(0xff28A745),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 1),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'QNTM',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: widget.fontColor,
                            ),
                          ),
                        ],
                      ),

                      Text(
                        (widget.textQNTM!.toDouble()).toStringAsFixed(2) + '%',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: widget.fontColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: 220,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            height: 15,
                            width: 15,
                            decoration: BoxDecoration(
                              color: Color(0xff34C759),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 1),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'ORBT',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: widget.fontColor,
                            ),
                          ),
                        ],
                      ),

                      Text(
                        (widget.textORBT!.toDouble()).toStringAsFixed(2) + '%',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: widget.fontColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: 220,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            height: 15,
                            width: 15,
                            decoration: BoxDecoration(
                              color: Color(0xff40D86C),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 1),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'TERA',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: widget.fontColor,
                            ),
                          ),
                        ],
                      ),

                      Text(
                        (widget.textTERA!.toDouble()).toStringAsFixed(2) + '%',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: widget.fontColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: 220,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            height: 15,
                            width: 15,
                            decoration: BoxDecoration(
                              color: Color(0xff4CE87F),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 1),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'STLR',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: widget.fontColor,
                            ),
                          ),
                        ],
                      ),

                      Text(
                        (widget.textSTLR!.toDouble()).toStringAsFixed(2) + '%',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: widget.fontColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: 220,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            height: 15,
                            width: 15,
                            decoration: BoxDecoration(
                              color: Color(0xff58F792),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 1),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'VRTX',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: widget.fontColor,
                            ),
                          ),
                        ],
                      ),

                      Text(
                        (widget.textVRTX!.toDouble()).toStringAsFixed(2) + '%',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: widget.fontColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: 220,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            height: 15,
                            width: 15,
                            decoration: BoxDecoration(
                              color: Color(0xffE2E8F0),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 1),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'OTHER',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: widget.fontColor,
                            ),
                          ),
                        ],
                      ),

                      Text(
                        (widget.textOTHERS!.toDouble()).toStringAsFixed(2) +
                            '%',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: widget.fontColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
