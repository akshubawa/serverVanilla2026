import 'package:intl/intl.dart';

Map<String, dynamic> getPlanetaryDetails(
    Map<String, dynamic> planets, DateTime birthDate) {
  const exaltation = {
    'Sun': 'Ari',
    'Moon': 'Tau',
    'Mercury': 'Vir',
    'Venus': 'Pis',
    'Mars': 'Cap',
    'Jupiter': 'Can',
    'Saturn': 'Lib'
  };

  const debilitation = {
    'Sun': 'Lib',
    'Moon': 'Sco',
    'Mercury': 'Pis',
    'Venus': 'Vir',
    'Mars': 'Can',
    'Jupiter': 'Cap',
    'Saturn': 'Ari'
  };

  const mooltrikona = {
    'Sun': {'sign': 'Leo', 'start': 0, 'end': 20},
    'Moon': {'sign': 'Tau', 'start': 4, 'end': 30},
    'Mercury': {'sign': 'Vir', 'start': 16, 'end': 20},
    'Venus': {'sign': 'Lib', 'start': 0, 'end': 15},
    'Mars': {'sign': 'Ari', 'start': 0, 'end': 12},
    'Jupiter': {'sign': 'Sag', 'start': 0, 'end': 10},
    'Saturn': {'sign': 'Aqu', 'start': 0, 'end': 20}
  };

  final allowedPlanets = {
    "Sun",
    "Moon",
    "Mercury",
    "Venus",
    "Mars",
    "Jupiter",
    "Saturn",
    "Uranus",
    "Neptune",
    "Pluto",
    "Mean_Node",
    "True_Node",
    "Mean_South_Node",
    "True_South_Node",
    "Ascendant",
  };

  final Map<String, String> fullSignNames = {
    "Ari": "Aries",
    "Tau": "Taurus",
    "Gem": "Gemini",
    "Can": "Cancer",
    "Leo": "Leo",
    "Vir": "Virgo",
    "Lib": "Libra",
    "Sco": "Scorpio",
    "Sag": "Sagittarius",
    "Cap": "Capricorn",
    "Aqu": "Aquarius",
    "Pis": "Pisces"
  };

  Map<String, dynamic> planetaryDetails = {"sign": {}, "planets": {}};
  List<Map<String, dynamic>> dashaPeriods = calculateDasha(planets, birthDate);
  planets.forEach((key, planet) {
    final name = planet['name'];
    final sign = planet['sign'];
    final degree = planet['position'];
    final house = planet['house'] ?? "-";
    final retrograde = planet['retrograde'] ? "Yes" : "No";

    if (!allowedPlanets.contains(name)) return;

    var nakshatraData = getNakshatra(sign, degree);

    if (dashaPeriods.isNotEmpty) {
      var planetDasha = dashaPeriods.where((dasha) => dasha["lord"] == name);
      if (planetDasha.isNotEmpty) {
        planetaryDetails["planets"][name] = {
          "nakshatra": nakshatraData["name"],
          "dasha": {
            "start": planetDasha.first["start"],
            "end": planetDasha.last["end"]
          },
        };
      }
    }
    for (var dasha in dashaPeriods) {
      String dashaLord = dasha["lord"];
      planetaryDetails["planets"].putIfAbsent(
          dashaLord,
          () => {
                "nakshatra": {},
                "dasha": {"start": dasha["start"], "end": dasha["end"]},
              });
    }

    String dignity = "-";
    if (exaltation[name] == sign) {
      dignity = "Exalted";
    } else if (debilitation[name] == sign) {
      dignity = "Debilitated";
    } else if (mooltrikona.containsKey(name) &&
        mooltrikona[name]!['sign'] == sign) {
      dignity = "Mooltrikona";
    }

    if (!planetaryDetails.containsKey("sign")) {
      planetaryDetails["sign"] = {};
    }

    // Use full sign names instead of short codes
    String fullSignName = fullSignNames[sign] ?? sign;

    if (!planetaryDetails["sign"].containsKey(fullSignName)) {
      planetaryDetails["sign"][fullSignName] = [];
    }

    planetaryDetails["sign"][fullSignName].add({
      "planet": name,
      "house": house,
      "retrograde": retrograde,
      "dignity": dignity,
      "aspects": _calculateAspectsBySign(planets, sign),
    });
  });

  Map<String, dynamic> sortedPlanetaryDetails = {"sign": {}, "planets": {}};

  for (var sign in fullSignNames.values) {
    if (planetaryDetails["sign"].containsKey(sign)) {
      sortedPlanetaryDetails["sign"][sign] = planetaryDetails["sign"][sign];
    }
  }
  sortedPlanetaryDetails["planets"] = planetaryDetails["planets"];

  // if (!sortedPlanetaryDetails["planets"].containsKey(fullSignName)) {
  //   sortedPlanetaryDetails["sign"][fullSignName] = [];
  // }

  return sortedPlanetaryDetails;
}

List<String> _calculateAspectsBySign(
    Map<String, dynamic> planets, String natalAbbr) {
  List<String> zodiacAbbr = const [
    "Ari",
    "Tau",
    "Gem",
    "Can",
    "Leo",
    "Vir",
    "Lib",
    "Sco",
    "Sag",
    "Cap",
    "Aqu",
    "Pis",
  ];
  final Set<String> allowedPlanetsForAspects = {
    "Sun",
    "Moon",
    "Mercury",
    "Venus",
    "Mars",
    "Jupiter",
    "Saturn",
    "Uranus",
    "Neptune",
    "Pluto"
  };

  List<int> aspectOffsets = const [3, 4, 5, 7, 8, 9, 10];

  List<String> aspectLines = [];
  int natalIndex = zodiacAbbr.indexOf(natalAbbr);
  if (natalIndex == -1) return aspectLines;

  for (int offset in aspectOffsets) {
    int aspectedIndex = ((natalIndex + offset - 1) % 12);
    String aspectedAbbr = zodiacAbbr[aspectedIndex];

    List<String> foundPlanets = [];
    List<String> foundHouses = [];

    planets.forEach((key, data) {
      String pname = data['name'];
      if (allowedPlanetsForAspects.contains(pname) &&
          data['sign'] == aspectedAbbr) {
        foundPlanets.add(pname);
        foundHouses.add(data['house'] ?? "-");
      }
    });

    if (foundPlanets.isNotEmpty) {
      aspectLines.add(
          "$aspectedAbbr $offset ${offset == 3 ? "rd" : "th"} Aspect - ${foundPlanets.join(", ")}(${foundHouses.join(", ")})");
    }
  }
  return aspectLines;
}

Map<String, dynamic> getNakshatra(String sign, double degree) {
  List<Map<String, String>> nakshatraData = [
    {"name": "Ashwini", "ruler": "Ketu"},
    {"name": "Bharani", "ruler": "Venus"},
    {"name": "Krittika", "ruler": "Sun"},
    {"name": "Rohini", "ruler": "Moon"},
    {"name": "Mrigashira", "ruler": "Mars"},
    {"name": "Ardra", "ruler": "Rahu"},
    {"name": "Punarvasu", "ruler": "Jupiter"},
    {"name": "Pushya", "ruler": "Saturn"},
    {"name": "Ashlesha", "ruler": "Mercury"},
    {"name": "Magha", "ruler": "Ketu"},
    {"name": "Purva Phalguni", "ruler": "Venus"},
    {"name": "Uttara Phalguni", "ruler": "Sun"},
    {"name": "Hasta", "ruler": "Moon"},
    {"name": "Chitra", "ruler": "Mars"},
    {"name": "Swati", "ruler": "Rahu"},
    {"name": "Vishakha", "ruler": "Jupiter"},
    {"name": "Anuradha", "ruler": "Saturn"},
    {"name": "Jyeshtha", "ruler": "Mercury"},
    {"name": "Mula", "ruler": "Ketu"},
    {"name": "Purva Ashadha", "ruler": "Venus"},
    {"name": "Uttara Ashadha", "ruler": "Sun"},
    {"name": "Shravana", "ruler": "Moon"},
    {"name": "Dhanishta", "ruler": "Mars"},
    {"name": "Shatabhisha", "ruler": "Rahu"},
    {"name": "Purva Bhadrapada", "ruler": "Jupiter"},
    {"name": "Uttara Bhadrapada", "ruler": "Saturn"},
    {"name": "Revati", "ruler": "Mercury"}
  ];

  Map<String, int> signDegrees = {
    "Ari": 0,
    "Tau": 30,
    "Gem": 60,
    "Can": 90,
    "Leo": 120,
    "Vir": 150,
    "Lib": 180,
    "Sco": 210,
    "Sag": 240,
    "Cap": 270,
    "Aqu": 300,
    "Pis": 330
  };

  if (!signDegrees.containsKey(sign)) {
    return {"name": "Unknown", "ruler": "Unknown"};
  }

  double totalDegrees = signDegrees[sign]! + degree;
  int nakshatraIndex = (totalDegrees ~/ 13.3333333) % 27;
  int pada = ((totalDegrees % 13.3333333) ~/ 3.3333333) + 1;

  return {
    "name": "${nakshatraData[nakshatraIndex]["name"]} (Pada $pada)",
    "ruler": nakshatraData[nakshatraIndex]["ruler"]
  };
}

List<Map<String, dynamic>> calculateDasha(
    Map<String, dynamic> planets, DateTime birthDate) {
  const dashaYears = {
    "Ketu": 7,
    "Venus": 20,
    "Sun": 6,
    "Moon": 10,
    "Mars": 7,
    "Rahu": 18,
    "Jupiter": 16,
    "Saturn": 19,
    "Mercury": 17
  };

  print("This is planets $planets");

  if (!planets.containsKey("moon")) {
    return [];
  }

  Map<String, dynamic> moon = planets["moon"];
  Map<String, dynamic> moonNakshatra =
      getNakshatra(moon["sign"], moon["position"]);
  String moonNakshatraRuler = moonNakshatra["ruler"]!;

  double moonAbsArcMinutes = moon["position"] * 60;
  double nakshatraStartArcMinutes = (moonAbsArcMinutes ~/ 800) * 800;
  double remainingNakshatraArcMinutes =
      nakshatraStartArcMinutes + 800 - moonAbsArcMinutes;
  double totalNakshatraArcMinutes = 800;
  double remainingFraction =
      remainingNakshatraArcMinutes / totalNakshatraArcMinutes;

  int firstDashaMinutes =
      ((dashaYears[moonNakshatraRuler]! * 525600) * remainingFraction).floor();
  if (firstDashaMinutes == 0) firstDashaMinutes = 1; // Ensure at least 1 minute

  List<String> dashaSequence = [
    "Ketu",
    "Venus",
    "Sun",
    "Moon",
    "Mars",
    "Rahu",
    "Jupiter",
    "Saturn",
    "Mercury"
  ];
  int startIndex = dashaSequence.indexOf(moonNakshatraRuler);
  List<Map<String, dynamic>> dashas = [];

  DateTime startDate = birthDate;

  for (int i = 0; i < dashaSequence.length; i++) {
    String dashaLord = dashaSequence[(startIndex + i) % dashaSequence.length];
    int dashaMinutes = (i == 0)
        ? firstDashaMinutes
        : (dashaYears[dashaLord]! * 525600) +
            ((dashaYears[dashaLord]! ~/ 4) * 1440);

    DateTime endDate = startDate.add(Duration(minutes: dashaMinutes));

    dashas.add({
      "lord": dashaLord,
      "start": DateFormat("yyyy-MM-dd HH:mm").format(startDate),
      "end": DateFormat("yyyy-MM-dd HH:mm").format(endDate),
      "durationYears": dashaYears[dashaLord]
    });

    startDate = endDate;
  }

  return dashas;
}
