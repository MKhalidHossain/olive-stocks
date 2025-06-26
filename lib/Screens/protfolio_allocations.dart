import 'package:flutter/material.dart';

class ProtfolioAllocations extends StatefulWidget {
  const ProtfolioAllocations({super.key});

  @override
  State<ProtfolioAllocations> createState() => _ProtfolioAllocationsState();
}

class _ProtfolioAllocationsState extends State<ProtfolioAllocations>
    with SingleTickerProviderStateMixin {
  @override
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
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(24)),
            border: Border.all(color: Colors.grey, width: 0.5),
          ),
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
                    color: Colors.transparent, // No default indicator overlay
                  ),
                  labelPadding: const EdgeInsets.symmetric(horizontal: 8),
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
                            color: Colors.white, // White border like your chips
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
                height: 400,
                child: TabBarView(
                  controller: _tabController,
                  children: [CompanyTab(), Text('Sector'), Text('MarketCap')],
                ),
              ),

              Container(
                width: double.infinity,
                margin: const EdgeInsets.all(10),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Color(0xffF9FAFB),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Text(
                      "See your portfolio's Health Index, based on a weighted average of the performance metrics of each of your holdings.",
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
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
    final double fontSize = widget.size * 0.30; //0.25 defalult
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
    );
  }
}
