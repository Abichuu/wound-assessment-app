import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:http/http.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'nurse.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  String? selectedCulture = "";
  String? selectedOdour = "";
  final FocusNode _focusNode1 = FocusNode();
  final FocusNode _focusNode2 = FocusNode();
  TextEditingController _tropicaldressingcontroller = TextEditingController();
  TextEditingController _medicalsurgicalcontroller = TextEditingController();
  TextEditingController _controllerwidth = TextEditingController();
  TextEditingController _controllerlength = TextEditingController();
  TextEditingController _controllerdepth = TextEditingController();
  String? selectedCause;
  String? selectedmargin;
  String? selectedSite;
  String? selectedExuteDateview;
  String? selectedmarginTYPE;
  String? selectedPainview;
  String? selectedGradeview;
  bool isLoading = true;
  bool isLoadingCause = true;
  bool isLoadingMargin = true;
  bool isLoadingSite = true;
  bool isLoadingExuteDateview = true;
  bool isLoadingMarginTYPE = true;
  bool isLoadingPainview = true;
  bool isLoadingGradeview = true;
  List<String> SiteviewOptions = [];
  late String siteDetails;
  late String causesDetails;
  Future<void> fetchCauseOfWound() async {
    final response = await http
        .get(Uri.parse('https://himsapi.sriher.com/CourseofWoundview'));

    if (response.statusCode == 200) {
      final decodedResponse = json.decode(response.body);

      if (decodedResponse['status'] == 'Success' &&
          decodedResponse['data'] is List) {
        final List data = decodedResponse['data'];

        setState(() {
          causeOptions = data
              .map(
                  (item) => {'id': item['id'], 'name': item['name'].toString()})
              .toList();
          selectedCause = null;
          isLoading = false;
        });
      } else {
        print("Unexpected response structure: \$decodedResponse");
      }
    } else {
      setState(() => isLoading = false);
      print("Failed to fetch data: Status code \${response.statusCode}");
    }
  }

  Future<void> fetchSiteView() async {
    final response =
        await http.get(Uri.parse('https://himsapi.sriher.com/Siteview'));

    if (response.statusCode == 200) {
      final decodedResponse = json.decode(response.body);
      if (decodedResponse['status'] == 'Success' &&
          decodedResponse['data'] is List) {
        final List data = decodedResponse['data'];
        setState(() {
          SiteviewOptions =
              data.map((item) => item['name'].toString()).toList();
          SiteviewOptions.add('Others'); // Add 'Others' option
          selectedSite = null;
          isLoadingSite = false;
        });
      }
    } else {
      setState(() => isLoadingSite = false);
      print("Failed to fetch site data.");
    }
  }

  List<String> woundMarginOptions = [];
  Future<void> fetchWoundMargin() async {
    final response =
        await http.get(Uri.parse('https://himsapi.sriher.com/WoundMarginview'));

    if (response.statusCode == 200) {
      final decodedResponse = json.decode(response.body);
      if (decodedResponse['status'] == 'Success' &&
          decodedResponse['data'] is List) {
        final List data = decodedResponse['data'];
        setState(() {
          woundMarginOptions =
              data.map((item) => item['name'].toString()).toList();
          selectedmargin = null;
          isLoadingMargin = false;
        });
      }
    } else {
      setState(() => isLoadingMargin = false);
      print("Failed to fetch wound margin data.");
    }
  }

  List<String> ExuteDateviewOptions = [];
  Future<void> fetchExuteDateview() async {
    final response =
        await http.get(Uri.parse('https://himsapi.sriher.com/ExuteDateview'));
    if (response.statusCode == 200) {
      final decodedResponse = json.decode(response.body);
      if (decodedResponse['status'] == 'Success' &&
          decodedResponse['data'] is List) {
        final List data = decodedResponse['data'];
        setState(() {
          ExuteDateviewOptions =
              data.map((item) => item['name'].toString()).toList();
          selectedExuteDateview = null;
          isLoadingExuteDateview = false;
        });
      }
    } else {
      setState(() => isLoadingExuteDateview = false);
      print("Failed to fetch wound margin data.");
    }
  }

  List<String> woundTYPEOptions = [];

  Future<void> fetchWoundTYPE() async {
    final response =
        await http.get(Uri.parse('https://himsapi.sriher.com/WoundTypeview'));

    if (response.statusCode == 200) {
      final decodedResponse = json.decode(response.body);
      if (decodedResponse['status'] == 'Success' &&
          decodedResponse['data'] is List) {
        final List data = decodedResponse['data'];
        setState(() {
          woundTYPEOptions =
              data.map((item) => item['name'].toString()).toList();
          selectedmarginTYPE = null;
          isLoadingMarginTYPE = false;
        });
      }
    } else {
      setState(() => isLoadingMarginTYPE = false);
      print("Failed to fetch wound margin data.");
    }
  }

  List<String> PainViewOptions = [];

  Future<void> fetchPainView() async {
    final response =
        await http.get(Uri.parse('https://himsapi.sriher.com/Painview'));

    if (response.statusCode == 200) {
      final decodedResponse = json.decode(response.body);
      if (decodedResponse['status'] == 'Success' &&
          decodedResponse['data'] is List) {
        final List data = decodedResponse['data'];
        setState(() {
          PainViewOptions =
              data.map((item) => item['name'].toString()).toList();
          selectedPainview = null;
          isLoadingPainview = false;
        });
      }
    } else {
      setState(() => isLoadingPainview = false);
      print("Failed to fetch wound margin data.");
    }
  }

  List<String> GradeviewOptions = [];

  List<Map<String, dynamic>> causeOptions = [];

  Future<void> fetchGradeview() async {
    final response =
        await http.get(Uri.parse('https://himsapi.sriher.com/Gradeview'));

    if (response.statusCode == 200) {
      final decodedResponse = json.decode(response.body);
      if (decodedResponse['status'] == 'Success' &&
          decodedResponse['data'] is List) {
        final List data = decodedResponse['data'];
        setState(() {
          GradeviewOptions =
              data.map((item) => item['name'].toString()).toList();
          selectedGradeview = null;
          isLoadingGradeview = false;
        });
      }
    } else {
      setState(() => isLoadingGradeview = false);
      print("Failed to fetch wound margin data.");
    }
  }

  @override
  void initState() {
    super.initState();
    fetchCauseOfWound();
    fetchSiteView();
    fetchWoundMargin();
    fetchExuteDateview();
    fetchWoundTYPE();
    fetchPainView();
    fetchGradeview();

    _controllerwidth.text = "0.0";
    _controllerlength.text = "0.0";
    _controllerdepth.text = "0.0";
  }

  @override
  void dispose() {
    _focusNode1.dispose();
    _focusNode2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'WOUND ASSESSMENT',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Navigator.pop(context);
          },
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'WOUND ASSESSMENT CHART',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(
                height: 5,
              ),
              Row(
                children: [
                  Expanded(
                    flex: 10,
                    child: Row(
                      children: [
                        // 'Cause of wound' label in Expanded with flex 3
                        const Expanded(
                          flex:
                              3, // Cause of wound label takes up 3 parts of the space
                          child: Row(
                            children: [
                              Text(
                                'Cause of wound:',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          flex:
                              7, // Wound dropdown takes up 3 parts of the space
                          child: Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: Column(
                              children: [
                                isLoading
                                    ? const CircularProgressIndicator()
                                    : DropdownButtonFormField<String>(
                                        icon: const Icon(
                                          Icons.arrow_drop_down,
                                          size: 18,
                                          color: Colors.deepPurple,
                                        ),
                                        decoration: const InputDecoration(
                                          labelText: 'Wound',
                                          hintText: ' Cause of Wound',
                                          border: OutlineInputBorder(),
                                          hintStyle: TextStyle(fontSize: 12),
                                          labelStyle: TextStyle(
                                              fontSize:
                                                  12), // Set hint text size
                                          prefixIcon: Icon(
                                            Icons.local_hospital,
                                            size: 12,
                                            color: Colors.deepPurple,
                                          ),
                                          contentPadding: EdgeInsets.symmetric(
                                            vertical: 10,
                                            horizontal: 10,
                                          ),
                                        ),
                                        value: selectedCause,
                                        onChanged: (String? newValue) {
                                          setState(() {
                                            selectedCause = newValue;
                                          });
                                        },
                                        items: causeOptions
                                            .map<DropdownMenuItem<String>>(
                                          (option) {
                                            return DropdownMenuItem<String>(
                                              value: option['name'],
                                              child: Text(
                                                option['name'],
                                                style: const TextStyle(
                                                    fontSize:
                                                        12), // Set font size for dropdown items
                                              ),
                                            );
                                          },
                                        ).toList(),
                                      ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          flex:
                              7, // Select grade dropdown takes up 4 parts of the space
                          child: Column(
                            children: [
                              // Display the 'Select Grade' dropdown only for certain causes
                              if (selectedCause != null &&
                                  causeOptions.firstWhere((item) =>
                                          item['name'] ==
                                          selectedCause)['id'] ==
                                      1)
                                Row(
                                  children: [
                                    Expanded(
                                      child: isLoadingGradeview
                                          ? const CircularProgressIndicator()
                                          : DropdownButtonFormField<String>(
                                              icon: const Icon(
                                                Icons.arrow_drop_down,
                                                size: 18,
                                                color: Colors.deepPurple,
                                              ),
                                              decoration: const InputDecoration(
                                                labelText: "Select Grade",
                                                hintText: "Select Grade",
                                                border: OutlineInputBorder(),
                                                prefixIcon: Icon(
                                                  Icons
                                                      .personal_injury_outlined,
                                                  size: 13,
                                                  color: Colors.deepPurple,
                                                ),
                                                contentPadding:
                                                    EdgeInsets.symmetric(
                                                  vertical: 10,
                                                  horizontal: 10,
                                                ),
                                                hintStyle:
                                                    TextStyle(fontSize: 12),
                                                labelStyle: TextStyle(
                                                    fontSize:
                                                        12), // Set hint text size
                                              ),
                                              value: selectedGradeview,
                                              onChanged: (String? newValue) {
                                                setState(() {
                                                  selectedGradeview = newValue;
                                                });
                                              },
                                              items: GradeviewOptions.map<
                                                  DropdownMenuItem<String>>(
                                                (String value) {
                                                  return DropdownMenuItem<
                                                      String>(
                                                    value: value,
                                                    child: Text(
                                                      value,
                                                      style: const TextStyle(
                                                          fontSize:
                                                              11), // Set font size for dropdown items
                                                    ),
                                                  );
                                                },
                                              ).toList(),
                                            ),
                                    ),
                                  ],
                                ),

                              // 'Enter Details' TextField for specific cause (id == 4)
                              if (selectedCause != null &&
                                  causeOptions.firstWhere((item) =>
                                          item['name'] ==
                                          selectedCause)['id'] ==
                                      4)
                                TextFormField(
                                  decoration: InputDecoration(
                                    labelText: 'Enter causes Details',
                                    hintText: 'Enter details for causes',
                                    border: OutlineInputBorder(),
                                    hintStyle: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                    labelStyle: TextStyle(
                                      fontSize: 12,
                                      color: Colors.black,
                                    ),
                                    prefixIcon: Icon(
                                      Icons.edit,
                                      size: 12,
                                      color: Colors.deepPurple,
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: 10,
                                      horizontal: 10,
                                    ),
                                  ),
                                  onChanged: (value) {
                                    setState(() {
                                      causesDetails =
                                          value; // Store the entered details
                                    });
                                  },
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    flex: 10,
                    child: Row(
                      children: [
                        // 'Cause of wound' label in Expanded with flex 3
                        const Expanded(
                          flex:
                              3, // Cause of wound label takes up 3 parts of the space
                          child: Row(
                            children: [
                              Text(
                                'Site:',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Add a small space between element

                        // 'Wound' dropdown in Expanded with flex 3
                        Expanded(
                          flex:
                              7, // Wound dropdown takes up 3 parts of the space
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Column(
                              children: [
                                isLoading
                                    ? const CircularProgressIndicator()
                                    : DropdownButtonFormField<String>(
                                        icon: const Icon(
                                          Icons.arrow_drop_down,
                                          size: 18,
                                          color: Colors.deepPurple,
                                        ),
                                        decoration: const InputDecoration(
                                          labelText: 'Site',
                                          hintText: 'Select site',
                                          border: OutlineInputBorder(),
                                          hintStyle: TextStyle(fontSize: 12),
                                          labelStyle: TextStyle(fontSize: 12),
                                          prefixIcon: Icon(
                                            Icons.home_work_rounded,
                                            size: 13,
                                            color: Colors.deepPurple,
                                          ),
                                          contentPadding: EdgeInsets.symmetric(
                                            vertical: 10,
                                            horizontal: 10,
                                          ),
                                        ),
                                        value: selectedSite,
                                        onChanged: (String? newValue) {
                                          setState(() {
                                            selectedSite = newValue;
                                          });
                                        },
                                        items: SiteviewOptions.map<
                                            DropdownMenuItem<String>>(
                                          (String value) {
                                            return DropdownMenuItem<String>(
                                              value: value,
                                              child: Text(
                                                value,
                                                style: const TextStyle(
                                                    fontSize: 11),
                                              ),
                                            );
                                          },
                                        ).toList(),
                                      ),
                              ],
                            ),
                          ),
                        ),

                        // 'Select Grade' dropdown in Expanded with flex 4 (shown based on selectedCause)
                        Expanded(
                          flex:
                              7, // Select grade dropdown takes up 4 parts of the space
                          child: Column(children: [
                            if (selectedSite == 'Others') ...[
                              Row(children: [
                                Expanded(
                                  child: TextFormField(
                                    decoration: const InputDecoration(
                                      labelText: 'Enter Site Details',
                                      hintText: 'Enter details for site',
                                      border: OutlineInputBorder(),
                                      hintStyle: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                      labelStyle: TextStyle(
                                        fontSize: 12,
                                        color: Colors.black,
                                      ),
                                      prefixIcon: Icon(
                                        Icons.edit,
                                        size: 12,
                                        color: Colors.deepPurple,
                                      ),
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 10,
                                        horizontal: 10,
                                      ),
                                    ),
                                    onChanged: (value) {
                                      setState(() {
                                        siteDetails =
                                            value; // Store the entered details
                                      });
                                    },
                                  ),
                                ),
                              ]),
                            ]
                          ]),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 4,
              ),
              Row(
                children: [
                  // Wound Type Dropdown
                  Expanded(
                    flex: 10,
                    child: Row(
                      children: [
                        Expanded(
                          flex: 7,
                          child: Row(
                            children: [
                              const Expanded(
                                flex: 3,
                                child: Text(
                                  'Wound Type:',
                                  style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.red),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                flex: 15,
                                child: DropdownButtonFormField<String>(
                                  icon: const Icon(
                                    Icons.arrow_drop_down,
                                    size: 18,
                                    color: Colors.deepPurple,
                                  ),
                                  decoration: const InputDecoration(
                                    labelText: 'Wound Type',
                                    hintText: 'Select Wound Type',
                                    border: OutlineInputBorder(),
                                    hintStyle: TextStyle(
                                        fontSize: 11, color: Colors.grey),
                                    labelStyle: TextStyle(
                                        fontSize: 11, color: Colors.black),
                                    prefixIcon: Icon(
                                      Icons.healing,
                                      size: 13,
                                      color: Colors.deepPurple,
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: 10,
                                      horizontal: 10,
                                    ),
                                  ),
                                  value: selectedmarginTYPE,
                                  onChanged: (String? newValue) {
                                    setState(() {
                                      selectedmarginTYPE = newValue;
                                    });
                                  },
                                  items: woundTYPEOptions
                                      .map<DropdownMenuItem<String>>(
                                    (String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value,
                                            style:
                                                const TextStyle(fontSize: 11)),
                                      );
                                    },
                                  ).toList(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  // Dimensions Size label (left side)
                  Expanded(
                    flex: 4,
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Text(
                        'Dimensions Size',
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.red),
                      ),
                    ),
                  ),

                  // Right side for Width, Length, Depth inputs
                  Expanded(
                    flex:
                        18, // Ensures the text fields span the same space as Wound Type and Exudate
                    child: Row(
                      children: [
                        // Width TextFormField (Center-left aligned)
                        Expanded(
                          flex: 6,
                          child: Container(
                            padding: const EdgeInsets.only(
                                right: 10), // 10px gap between fields
                            child: TextFormField(
                              textAlign: TextAlign.center,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5.0),
                                ),
                                labelText: 'Width',
                                labelStyle: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400),
                                floatingLabelBehavior:
                                    FloatingLabelBehavior.auto,
                                contentPadding: const EdgeInsets.all(10.0),
                                suffixText: ' CM',
                                hintStyle: const TextStyle(fontSize: 11),
                              ),
                              controller: _controllerwidth,
                            ),
                          ),
                        ),

                        // Length TextFormField (Centered)
                        Expanded(
                          flex: 6,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10), // 10px gap between fields
                            child: TextFormField(
                              textAlign: TextAlign.center,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5.0),
                                ),
                                labelText: 'Length',
                                labelStyle: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400),
                                floatingLabelBehavior:
                                    FloatingLabelBehavior.auto,
                                contentPadding: const EdgeInsets.all(10.0),
                                suffixText: ' CM',
                                hintStyle: const TextStyle(fontSize: 11),
                              ),
                              controller: _controllerlength,
                            ),
                          ),
                        ),

                        // Depth TextFormField (Right-aligned)
                        Expanded(
                          flex: 6,
                          child: Container(
                            padding: const EdgeInsets.only(
                                left: 10), // 10px gap between fields
                            child: TextFormField(
                              textAlign: TextAlign.center,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5.0),
                                ),
                                labelText: 'Depth',
                                labelStyle: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400),
                                floatingLabelBehavior:
                                    FloatingLabelBehavior.auto,
                                contentPadding: const EdgeInsets.all(10.0),
                                suffixText: ' CM',
                                hintStyle: const TextStyle(fontSize: 11),
                              ),
                              controller: _controllerdepth,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  // Exudate Dropdown
                  Expanded(
                    flex: 10,
                    child: Row(
                      children: [
                        Expanded(
                          flex: 7,
                          child: Row(
                            children: [
                              const Expanded(
                                flex: 3,
                                child: Text(
                                  'Exudate:',
                                  style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.red),
                                ),
                              ),
                              SizedBox(
                                width: 3,
                              ),
                              Expanded(
                                flex: 14,
                                child: DropdownButtonFormField<String>(
                                  icon: const Icon(
                                    Icons.arrow_drop_down,
                                    size: 18,
                                    color: Colors.deepPurple,
                                  ),
                                  decoration: const InputDecoration(
                                    labelText: 'Exudate',
                                    hintText: 'Select Exudate',
                                    border: OutlineInputBorder(),
                                    hintStyle: TextStyle(
                                        fontSize: 11, color: Colors.grey),
                                    labelStyle: TextStyle(
                                        fontSize: 11, color: Colors.black),
                                    prefixIcon: Icon(
                                      Icons.bloodtype,
                                      size: 13,
                                      color: Colors.deepPurple,
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: 10,
                                      horizontal: 10,
                                    ),
                                  ),
                                  value: selectedExuteDateview,
                                  onChanged: (String? newValue) {
                                    setState(() {
                                      selectedExuteDateview = newValue;
                                    });
                                  },
                                  items: ExuteDateviewOptions.map<
                                      DropdownMenuItem<String>>(
                                    (String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value,
                                            style:
                                                const TextStyle(fontSize: 11)),
                                      );
                                    },
                                  ).toList(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 8,
              ),
              Row(
                children: [
                  Expanded(
                    flex: 10,
                    child: Row(
                      children: [
                        Expanded(
                          flex: 7,
                          child: Container(
                            child: Row(
                              children: [
                                const Expanded(
                                  flex: 3,
                                  child: Text(
                                    'Wound Margin:',
                                    style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.red),
                                  ),
                                ),
                                const SizedBox(
                                  width: 3,
                                ),
                                Expanded(
                                  flex: 14,
                                  child: DropdownButtonFormField(
                                    icon: const Icon(
                                      Icons.arrow_drop_down,
                                      size: 18,
                                      color: Colors.deepPurple,
                                    ),
                                    decoration: const InputDecoration(
                                      labelText: 'Wound Margin',
                                      hintText: 'Select Wound Margin',
                                      border: OutlineInputBorder(),
                                      hintStyle: TextStyle(
                                        fontSize:
                                            11, // Set the font size for the hint text
                                        color: Colors
                                            .grey, // Optional: Set the color for the hint text
                                      ),
                                      labelStyle: TextStyle(
                                        fontSize:
                                            11, // Set the font size for the hint text
                                        color: Colors
                                            .black, // Optional: Set the color for the hint text
                                      ),
                                      prefixIcon: Icon(
                                        Icons.local_hospital_outlined,
                                        size: 13,
                                        color: Colors.deepPurple,
                                      ),
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 10,
                                        horizontal: 10,
                                      ),
                                    ),
                                    value: selectedmargin,
                                    onChanged: (String? newValue) {
                                      setState(() {
                                        selectedmargin = newValue;
                                      });
                                    },
                                    items: woundMarginOptions
                                        .map<DropdownMenuItem<String>>(
                                            (String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value,
                                            style:
                                                const TextStyle(fontSize: 11)),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 3,
              ),
              Row(
                children: [
                  // First Expanded for 'Odour:' label
                  Expanded(
                    flex: 2,
                    child: Row(
                      children: [
                        Text('Odour:',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Colors.red,
                            )),
                      ],
                    ),
                  ),

                  // Second Expanded for 'Yes' and 'No' radio buttons
                  Expanded(
                    flex: 5, // Radio buttons take up 5 parts of the space
                    child: Row(
                      children: [
                        Radio(
                          value: 'YES',
                          groupValue: selectedOdour,
                          onChanged: (value) {
                            setState(() {
                              selectedOdour = value as String;
                            });
                          },
                        ),
                        Text(
                          'Yes',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.blue[900],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Radio(
                          value: 'NO',
                          groupValue: selectedOdour,
                          onChanged: (value) {
                            setState(() {
                              selectedOdour = value as String;
                            });
                          },
                        ),
                        Text(
                          'No',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.blue[900],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Expanded for TextFormField or placeholder
                  Expanded(
                    flex: 5, // Takes up the remaining space for the text field
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(0, 5, 0, 5),
                      child: selectedOdour == 'YES'
                          ? TextFormField(
                              decoration: const InputDecoration(
                                labelText: 'Others',
                                hintText: 'If any',
                                border: OutlineInputBorder(),
                                hintStyle: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                                labelStyle: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black,
                                ),
                                prefixIcon: Icon(
                                  Icons.barcode_reader,
                                  size: 13,
                                  color: Colors.deepPurple,
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 10,
                                  horizontal: 10,
                                ),
                              ),
                              style: const TextStyle(fontSize: 11),
                            )
                          : const SizedBox(), // Invisible placeholder when TextFormField is hidden
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 4,
              ),
              Row(
                children: [
                  Expanded(
                    flex: 10,
                    child: Row(
                      children: [
                        Expanded(
                          flex: 7,
                          child: Container(
                            child: Row(
                              children: [
                                const Expanded(
                                  flex: 3,
                                  child: Text(
                                    'Pain:',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 3,
                                ),
                                Expanded(
                                  flex: 14,
                                  child: DropdownButtonFormField(
                                    icon: const Icon(
                                      Icons.arrow_drop_down,
                                      size: 18,
                                      color: Colors.deepPurple,
                                    ),
                                    decoration: const InputDecoration(
                                      labelText: 'Select Pain',
                                      hintText: 'Select Pain',
                                      border: OutlineInputBorder(),
                                      hintStyle: TextStyle(
                                        fontSize:
                                            11, // Set the font size for the hint text
                                        color: Colors
                                            .grey, // Optional: Set the color for the hint text
                                      ),
                                      labelStyle: TextStyle(
                                        fontSize:
                                            12, // Set the font size for the hint text
                                        color: Colors
                                            .black, // Optional: Set the color for the hint text
                                      ),
                                      prefixIcon: Icon(
                                        Icons.personal_injury_sharp,
                                        size: 13,
                                        color: Colors.deepPurple,
                                      ),
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 10,
                                        horizontal: 10,
                                      ),
                                    ),
                                    value: selectedPainview,
                                    onChanged: (String? newValue) {
                                      setState(() {
                                        selectedPainview = newValue;
                                      });
                                    },
                                    items: PainViewOptions.map<
                                            DropdownMenuItem<String>>(
                                        (String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value,
                                            style:
                                                const TextStyle(fontSize: 11)),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                children: [
                  // First Expanded for 'Odour:' label
                  Expanded(
                    flex: 2,
                    child: Row(
                      children: [
                        Text('Culture sent:',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Colors.red,
                            )),
                      ],
                    ),
                  ),

                  // Second Expanded for 'Yes' and 'No' radio buttons
                  Expanded(
                    flex: 5, // Radio buttons take up 5 parts of the space
                    child: Row(
                      children: [
                        Radio(
                          value: 'YES',
                          groupValue: selectedCulture,
                          onChanged: (value) {
                            setState(() {
                              selectedCulture = value as String;
                            });
                          },
                        ),
                        Text(
                          'Yes',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.blue[900],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Radio(
                          value: 'NO',
                          groupValue: selectedCulture,
                          onChanged: (value) {
                            setState(() {
                              selectedCulture = value as String;
                            });
                          },
                        ),
                        Text(
                          'No',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.blue[900],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Expanded for TextFormField or placeholder
                  Expanded(
                    flex: 5, // Takes up the remaining space for the text field
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(0, 5, 0, 5),
                      child: selectedCulture == 'YES'
                          ? TextFormField(
                              decoration: const InputDecoration(
                                labelText: 'Others',
                                hintText: 'If any',
                                border: OutlineInputBorder(),
                                hintStyle: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                                labelStyle: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black,
                                ),
                                prefixIcon: Icon(
                                  Icons.barcode_reader,
                                  size: 13,
                                  color: Colors.deepPurple,
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 10,
                                  horizontal: 10,
                                ),
                              ),
                              style: const TextStyle(fontSize: 11),
                            )
                          : const SizedBox(), // Invisible placeholder when TextFormField is hidden
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                children: [
                  Expanded(
                    flex: 10,
                    child: Row(
                      children: [
                        Expanded(
                          flex: 7,
                          child: Container(
                            child: Row(
                              children: [
                                const Expanded(
                                  flex: 3,
                                  child: Text(
                                    'Topical dressing:',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 3,
                                ),
                                Expanded(
                                  flex: 14,
                                  child: TextFormField(
                                    controller: _tropicaldressingcontroller,
                                    onTap: () async {
                                      // await _openDatePicker(); // Open the calendar dialog
                                    },
                                    decoration: const InputDecoration(
                                      labelText: 'Topical dressing',
                                      hintText: 'Enter Topical dressing',
                                      border: OutlineInputBorder(),
                                      hintStyle: TextStyle(
                                        fontSize:
                                            11, // Set the font size for the hint text
                                        color: Colors
                                            .grey, // Optional: Set the color for the hint text
                                      ),
                                      labelStyle: TextStyle(
                                        fontSize:
                                            12, // Set the font size for the hint text
                                        color: Colors
                                            .black, // Optional: Set the color for the hint text
                                      ),
                                      prefixIcon: Icon(
                                        Icons.medication_liquid,
                                        size: 13,
                                        color: Colors.deepPurple,
                                      ),
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 10,
                                        horizontal: 10,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 5,
              ),
              Row(
                children: [
                  Expanded(
                    flex: 10,
                    child: Row(
                      children: [
                        Expanded(
                          flex: 7,
                          child: Container(
                            child: Row(
                              children: [
                                const Expanded(
                                  flex: 3,
                                  child: Text(
                                    'Medical Management/ \n Surgical Management:',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 3,
                                ),
                                Expanded(
                                  flex: 14,
                                  child: TextFormField(
                                    controller: _medicalsurgicalcontroller,
                                    onTap: () async {
                                      // await _openDatePicker(); // Open the calendar dialog
                                    },
                                    decoration: const InputDecoration(
                                      labelText: 'Medical Management',
                                      hintText:
                                          'Enter Medical Management/ \n Surgical Management',
                                      border: OutlineInputBorder(),
                                      hintStyle: TextStyle(
                                        fontSize:
                                            12, // Set the font size for the hint text
                                        color: Colors
                                            .grey, // Optional: Set the color for the hint text
                                      ),
                                      labelStyle: TextStyle(
                                        fontSize:
                                            12, // Set the font size for the hint text
                                        color: Colors
                                            .black, // Optional: Set the color for the hint text
                                      ),
                                      prefixIcon: Icon(
                                        Icons.medical_information,
                                        size: 13,
                                        color: Colors.deepPurple,
                                      ),
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 10,
                                        horizontal: 10,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.subject),
                    label: const Text('Submit'),
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.blue,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
