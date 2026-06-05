import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context)  {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        leading: DrawerButton(
          color: Colors.black,
          onPressed: () {
            _scaffoldKey.currentState?.openDrawer();
          },
        ),
        centerTitle: true,
        title: Text("Task 7 "),
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: Column(
          children: [

            Container(
              width: double.maxFinite,
              padding: EdgeInsetsGeometry.symmetric(
                  vertical: 32, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.grey,
              ),
              child:
              Text('Hassan Farooq Siddiqi', style: TextStyle(
                color: Colors.black,
                fontSize: 24,
              ),
                maxLines: 1,
              ),
            ),


            MenuItemButton(
              onPressed: () {
                Navigator.popAndPushNamed(context, '/setting');
                // Navigator.pop(context);
              },
              child: Text('Setting'),
              leadingIcon: Icon(Icons.settings_outlined),
              style: ButtonStyle(),
            ),
            MenuItemButton(
              onPressed: () {
                Navigator.popAndPushNamed(context, '/help');
                // Navigator.pop(context);
              },
              child: Text('Help'),
              leadingIcon: Icon(Icons.help),
              style: ButtonStyle(),
            ),
            MenuItemButton(
              onPressed: () {
                Navigator.popAndPushNamed(context, '/setting');
                // Navigator.pop(context);
              },
              child: Text('Share'),
              leadingIcon: Icon(Icons.share),
              style: ButtonStyle(),
            ),

            MenuItemButton(
              onPressed: () {
                Navigator.popAndPushNamed(context, '/about');
                // Navigator.pop(context);
              },
              child: Text('About Us'),
              leadingIcon: Icon(Icons.info_outline),
              style: ButtonStyle(),
            ),
          ],
        ),
      ),
      body: Column(
        mainAxisSize: MainAxisSize.max,
        spacing: 0,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [

          Center(
            child:
            ElevatedButton(

              onPressed: () {
                _scaffoldKey.currentState?.openDrawer();
              },
              child: Text('Open Drawer'),


            ),

          ),
          Center(
            child:
            ElevatedButton(

              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  isDismissible: true,
                  enableDrag: true,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(25),
                    ),
                  ),
                  builder: (context) {
                    return FiltersSheet();
                  },
                );
              },
              child: Text('Open Bottom Sheet'),


            ),

          ),
        ],
      ),
    );
  }
}




class FiltersSheet extends StatefulWidget {
  const FiltersSheet({super.key});

  @override
  State<FiltersSheet> createState() => _FiltersSheetState();
}

class _FiltersSheetState extends State<FiltersSheet> {
  static const _pink = Color(0xFFDD88CB);

  // State
  String _interestedIn = 'Girls';
  String _location = 'Chicago, USA';
  double _distance = 40;
  RangeValues _ageRange = const RangeValues(20, 28);

  void _clear() {
    setState(() {
      _interestedIn = 'Girls';
      _location = 'Chicago, USA';
      _distance = 40;
      _ageRange = const RangeValues(20, 28);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Swallow taps inside the sheet so they don't close it
      onTap: () {},
      child: DraggableScrollableSheet(
        initialChildSize: 0.75,
        minChildSize: 0.4,
        maxChildSize: 0.9,
        expand: false,
        builder: (_, scrollController) {
          return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Column(
              children: [
                // ── Drag handle ──
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    controller: scrollController,
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── Header ──
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Filters',
                                style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold)),
                            TextButton(
                              onPressed: _clear,
                              child: const Text('Clear',
                                  style: TextStyle(
                                      color: _pink,
                                      fontWeight: FontWeight.w500)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // ── Interested In ──
                        const Text('Interested in',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 15)),
                        const SizedBox(height: 12),
                        _InterestedInToggle(
                          selected: _interestedIn,
                          onChanged: (v) => setState(() => _interestedIn = v),
                        ),
                        const SizedBox(height: 20),

                        // ── Location ──
                        _LocationField(
                          location: _location,
                          onTap: () {
                            // TODO: open location picker
                          },
                        ),
                        const SizedBox(height: 28),

                        // ── Distance ──
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Distance',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15)),
                            Text('${_distance.round()}km',
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 14)),
                          ],
                        ),
                        SliderTheme(
                          data: _sliderTheme(context),
                          child: Slider(
                            value: _distance,
                            min: 1,
                            max: 200,
                            onChanged: (v) =>
                                setState(() => _distance = v),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // ── Age ──
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Age',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15)),
                            Text(
                                '${_ageRange.start.round()}-${_ageRange.end.round()}',
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 14)),
                          ],
                        ),
                        SliderTheme(
                          data: _sliderTheme(context),
                          child: RangeSlider(
                            values: _ageRange,
                            min: 18,
                            max: 60,
                            onChanged: (v) =>
                                setState(() => _ageRange = v),
                          ),
                        ),
                        const SizedBox(height: 32),

                        // ── Continue ──
                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _pink,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(30)),
                              elevation: 0,
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Continue',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  SliderThemeData _sliderTheme(BuildContext context) {
    return SliderTheme.of(context).copyWith(
      activeTrackColor: _pink,
      inactiveTrackColor: Colors.grey.shade200,
      thumbColor: _pink,
      overlayColor: _pink.withOpacity(0.15),
      trackHeight: 4,
      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
    );
  }
}


class _InterestedInToggle extends StatelessWidget {
  const _InterestedInToggle({
    required this.selected,
    required this.onChanged,
  });

  final String selected;
  final ValueChanged<String> onChanged;

  static const _options = ['Girls', 'Boys', 'Both'];
  static const _pink = Color(0xFFDD88CB);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: _options.map((opt) {
          final isSelected = opt == selected;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(opt),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? _pink : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  opt,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.grey.shade600,
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.normal,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}


class _LocationField extends StatelessWidget {
  const _LocationField({
    required this.location,
    required this.onTap,
  });

  final String location;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Location',
                      style: TextStyle(
                          fontSize: 11, color: Colors.grey.shade500)),
                  const SizedBox(height: 2),
                  Text(location,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w400)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

