/*import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class AddAddressPage extends StatefulWidget {
  final Map<String, String>? existingAddress;

  const AddAddressPage({super.key, this.existingAddress});

  @override
  State<AddAddressPage> createState() => _AddAddressPageState();
}

class _AddAddressPageState extends State<AddAddressPage> {
  String selectedType = "Home";

  final houseController = TextEditingController();
  final landmarkController = TextEditingController();
  final areaController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final pincodeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final a = widget.existingAddress;
    if (a != null) {
      selectedType = a["type"] ?? "Home";
      houseController.text = a["house"] ?? "";
      landmarkController.text = a["landmark"] ?? "";
      areaController.text = a["area"] ?? "";
      cityController.text = a["city"] ?? "";
      stateController.text = a["state"] ?? "";
      pincodeController.text = a["pincode"] ?? "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.existingAddress == null ? "Add Address" : "Edit Address",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // 📍 USE CURRENT LOCATION (REAL)
            OutlinedButton.icon(
              onPressed: _useCurrentLocation,
              icon: const Icon(Icons.my_location),
              label: const Text("Use current location"),
            ),
            const SizedBox(height: 12),

            const SizedBox(height: 6),
            _field("Flat / House No / Block / Street", houseController),
            _field("Landmark", landmarkController),
            _field("Area", areaController),
            _field("City", cityController),
            _field("State", stateController),
            _field("Pincode", pincodeController),

            const SizedBox(height: 24),

            // 🔽 ADDRESS TYPE
            const Text(
              "Address Type",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Row(
              children: [
                _typeChip("Home"),
                const SizedBox(width: 10),
                _typeChip("Office"),
                const SizedBox(width: 10),
                _typeChip("Other"),
              ],
            ),

            const SizedBox(height: 30),

            // 🟢 SAVE BUTTON (LIGHT VALIDATION)
            SizedBox(
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00A884),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: _saveAddress,
                child: const Text(
                  "Save Address",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ LIGHT VALIDATION
  void _saveAddress() {
    if (houseController.text.trim().isEmpty ||
        areaController.text.trim().isEmpty ||
        cityController.text.trim().isEmpty ||
        pincodeController.text.trim().isEmpty) {
      _showMsg("Please fill required address details");
      return;
    }

    if (pincodeController.text.length != 6) {
      _showMsg("Enter a valid 6 digit pincode");
      return;
    }

    Navigator.pop(context, {
      "type": selectedType,
      "house": houseController.text,
      "landmark": landmarkController.text,
      "area": areaController.text,
      "city": cityController.text,
      "state": stateController.text,
      "pincode": pincodeController.text,
    });
  }

  // 📍 REAL CURRENT LOCATION FUNCTION
  Future<void> _useCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _showMsg("Please enable location services");
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _showMsg("Location permission denied");
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _showMsg("Location permission permanently denied");
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    List<Placemark> placemarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    Placemark place = placemarks.first;

    setState(() {
      areaController.text = place.subLocality ?? place.locality ?? "";
      cityController.text = place.locality ?? "";
      stateController.text = place.administrativeArea ?? "";
      pincodeController.text = place.postalCode ?? "";
    });

    _showMsg("Current location added");
  }

  void _showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  // 🔹 Address type chip
  Widget _typeChip(String type) {
    final isSelected = selectedType == type;
    return ChoiceChip(
      label: Text(type),
      selected: isSelected,
      selectedColor: const Color(0xFF00A884),
      labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
      onSelected: (_) {
        setState(() => selectedType = type);
      },
    );
  }

  // 🔹 ORIGINAL LOOK TEXTFIELD
  Widget _field(String label, TextEditingController c) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: c,
        decoration: InputDecoration(
          labelText: label,
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 16,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.black87, width: 1.3),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.blue, width: 2),
          ),
        ),
      ),
    );
  }
}*/

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class AddAddressPage extends StatefulWidget {
  final Map<String, String>? existingAddress;

  const AddAddressPage({super.key, this.existingAddress});

  @override
  State<AddAddressPage> createState() => _AddAddressPageState();
}

class _AddAddressPageState extends State<AddAddressPage> {
  String selectedType = "Home";

  final houseController = TextEditingController();
  final landmarkController = TextEditingController();
  final areaController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final pincodeController = TextEditingController();

  bool showErrors = false;

  @override
  void initState() {
    super.initState();
    final a = widget.existingAddress;
    if (a != null) {
      selectedType = a["type"] ?? "Home";
      houseController.text = a["house"] ?? "";
      landmarkController.text = a["landmark"] ?? "";
      areaController.text = a["area"] ?? "";
      cityController.text = a["city"] ?? "";
      stateController.text = a["state"] ?? "";
      pincodeController.text = a["pincode"] ?? "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.existingAddress == null ? "Add Address" : "Edit Address",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // 📍 USE CURRENT LOCATION
            OutlinedButton.icon(
              onPressed: _useCurrentLocation,
              icon: const Icon(Icons.my_location),
              label: const Text("Use current location"),
            ),
            const SizedBox(height: 12),

            const SizedBox(height: 6),
            _field(
              "Flat / House No / Block / Street",
              houseController,
              required: true,
            ),
            _field("Landmark", landmarkController),
            _field("Area", areaController, required: true),
            _field("City", cityController, required: true),
            _field("State", stateController),
            _field("Pincode", pincodeController, required: true),

            const SizedBox(height: 20),

            // 🔽 ADDRESS TYPE
            const Text(
              "Address Type",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 14),

            Row(
              children: [
                _typeChip("Home"),
                const SizedBox(width: 17),
                _typeChip("Office"),
                const SizedBox(width: 17),
                _typeChip("Other"),
              ],
            ),

            const SizedBox(height: 24),

            // 🟢 SAVE BUTTON
            SizedBox(
              height: 65,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00A884),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: _saveAddress,
                child: const Text(
                  "Save Address",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ SAVE WITH LIGHT VALIDATION
  void _saveAddress() {
    setState(() => showErrors = true);

    if (houseController.text.trim().isEmpty ||
        areaController.text.trim().isEmpty ||
        cityController.text.trim().isEmpty ||
        pincodeController.text.trim().isEmpty) {
      return;
    }

    if (pincodeController.text.length != 6) {
      _showMsg("Enter valid 6 digit pincode");
      return;
    }

    Navigator.pop(context, {
      "type": selectedType,
      "house": houseController.text,
      "landmark": landmarkController.text,
      "area": areaController.text,
      "city": cityController.text,
      "state": stateController.text,
      "pincode": pincodeController.text,
    });
  }

  // 📍 REAL CURRENT LOCATION
  Future<void> _useCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _showMsg("Enable location services");
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _showMsg("Location permission denied");
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _showMsg("Location permission permanently denied");
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    List<Placemark> placemarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    Placemark place = placemarks.first;

    setState(() {
      areaController.text = place.subLocality ?? place.locality ?? "";
      cityController.text = place.locality ?? "";
      stateController.text = place.administrativeArea ?? "";
      pincodeController.text = place.postalCode ?? "";
    });

    _showMsg("Current location added");
  }

  void _showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  // 🔹 Address type chip
  Widget _typeChip(String type) {
    final isSelected = selectedType == type;
    return ChoiceChip(
      label: Text(type),
      selected: isSelected,
      selectedColor: const Color(0xFF00A884),
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : Colors.black,
        fontWeight: FontWeight.w500,
      ),
      onSelected: (_) {
        setState(() => selectedType = type);
      },
    );
  }

  // 🔹 TEXTFIELD (DARK BORDER + DARK TEXT)
  Widget _field(
    String label,
    TextEditingController c, {
    bool required = false,
  }) {
    final showRed = showErrors && required && c.text.trim().isEmpty;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: c,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 16,
          ),

          // NORMAL (DARK) BORDER
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: showRed ? Colors.red : Colors.black,
              width: showRed ? 1.8 : 1.5,
            ),
          ),

          // FOCUS BORDER
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: showRed ? Colors.red : Colors.blue,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}
