import 'package:flutter/material.dart';
import 'log.dart';

class SelectLocationPage extends StatefulWidget {
  const SelectLocationPage({super.key});

  @override
  State<SelectLocationPage> createState() => _SelectLocationPageState();
}

class _SelectLocationPageState extends State<SelectLocationPage> {
  String selectedZone = "";
  String selectedArea = "";

  bool showError = false;
  bool zoneOpen = false;
  bool areaOpen = false;

  final FocusNode _fakeFocusNode = FocusNode(canRequestFocus: false);

  final List<String> zones = [
    "Banasree",
    "Raipur",
    "Mumbai",
    "Delhi",
    "Pune",
    "Lucknow",
  ];

  final List<String> areas = [
    "Area 1",
    "Area 2",
    "Area 3",
    "Area 4",
    "Area 5",
    "Area 6",
  ];

  void submitLocation() {
    if (selectedZone.isEmpty || selectedArea.isEmpty) {
      setState(() => showError = true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select zone and area")),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  void dispose() {
    _fakeFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 10,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // BACK
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Image.asset(
                          "assets/images/frame.png",
                          width: 30,
                        ),
                      ),

                      const SizedBox(height: 30),

                      // IMAGE
                      Center(
                        child: Image.asset(
                          "assets/images/illustration.png",
                          width: 230,
                        ),
                      ),

                      const SizedBox(height: 30),

                      const Center(
                        child: Text(
                          "Select Your Location",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),

                      // -------- ZONE --------
                      const Text(
                        "Your Zone",
                        style: TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 12),

                      dropdownTextField(
                        text: selectedZone.isEmpty
                            ? "Select your zone"
                            : selectedZone,
                        isError: showError && selectedZone.isEmpty,
                        isOpen: zoneOpen,
                        onArrowTap: () async {
                          setState(() => zoneOpen = true);
                          await showModalBottomSheet(
                            context: context,
                            builder: (_) => ListView(
                              children: zones.map((z) {
                                return ListTile(
                                  title: Text(z),
                                  trailing: z == selectedZone
                                      ? const Icon(
                                          Icons.check,
                                          color: Colors.green,
                                        )
                                      : null,
                                  onTap: () {
                                    setState(() {
                                      selectedZone = z;
                                      showError = false;
                                    });
                                    Navigator.pop(context);
                                  },
                                );
                              }).toList(),
                            ),
                          );
                          setState(() => zoneOpen = false);
                        },
                      ),

                      const SizedBox(height: 30),

                      // -------- AREA --------
                      const Text(
                        "Your Area",
                        style: TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 12),

                      dropdownTextField(
                        text: selectedArea.isEmpty
                            ? "Select your area"
                            : selectedArea,
                        isError: showError && selectedArea.isEmpty,
                        isOpen: areaOpen,
                        onArrowTap: () async {
                          setState(() => areaOpen = true);
                          await showModalBottomSheet(
                            context: context,
                            builder: (_) => ListView(
                              children: areas.map((a) {
                                return ListTile(
                                  title: Text(a),
                                  trailing: a == selectedArea
                                      ? const Icon(
                                          Icons.check,
                                          color: Colors.green,
                                        )
                                      : null,
                                  onTap: () {
                                    setState(() {
                                      selectedArea = a;
                                      showError = false;
                                    });
                                    Navigator.pop(context);
                                  },
                                );
                              }).toList(),
                            ),
                          );
                          setState(() => areaOpen = false);
                        },
                      ),

                      const SizedBox(height: 40),

                      // -------- SUBMIT --------
                      GestureDetector(
                        onTap: submitLocation,
                        child: Image.asset(
                          "assets/images/buttong.png",
                          width: double.infinity,
                          height: 65,
                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // -------- FAKE WORKING TEXTFIELD (ARROW ONLY) --------
  Widget dropdownTextField({
    required String text,
    required bool isError,
    required bool isOpen,
    required VoidCallback onArrowTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isError ? Colors.red : Colors.grey.shade400,
          width: 1.3,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              focusNode: _fakeFocusNode,
              readOnly: true,
              showCursor: true,
              enableInteractiveSelection: false,
              decoration: InputDecoration(
                hintText: text,
                hintStyle: TextStyle(
                  color: text.startsWith("Select") ? Colors.grey : Colors.black,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
          GestureDetector(
            onTap: onArrowTap,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: AnimatedRotation(
                turns: isOpen ? 0.5 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: const Icon(Icons.keyboard_arrow_down, size: 26),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
