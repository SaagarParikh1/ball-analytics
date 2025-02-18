/*
// offensive_data.dart (FOLDER LOCATION)
// Offensive Models: START

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 1. IMPORT SERVICES =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=
import '/SERVICES/offensive_services.dart';
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++


//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 2. DEFINE CLASS OF DATA AND MAPPING FROM AND TO JSON (GET SUPABASE NAMES CORRECT) =-=-=-=-=-=-
class OffensiveData {
  // 2.1 DEFINE CLASS OF DATA THAT REPRESENTS DATA TABLES IN SUPABASE
  final int? id;              // ALWAYS INCLUDE THIS
  final DateTime? createdAt;  //ALWAYS INCLUDE THIS
  // final String name;       // EXAMPLE
  // final String location;   //EXAMPLE

  OffensiveData({
    this.id,                  // ALWAYS INCLUDE THIS
    this.createdAt,           // ALWAYS INCLUDE THIS
    // required this.name,       // REQUIRED EXAMPLE
    // this.location,            // UNREQUIRED EXAMPLE
  });
  // 2.2 MAPPING DATA FROM JSON TO JSON SO DATA IS READABLE BY SUPABASE
    factory OffensiveData.fromJson(Map<String, dynamic> json) {
    return OffensiveData(
      id: json['id'] as int?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      // name: json['name'] as String,
      // location: json['location'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      //'name': name,
      //'location': location,
    };
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// ----------------------------------------------------------------------------------------------
// 3. CREATING MODEL FOR VIEW (RUNS BACKGROUND OPERATIONS OF VIEW) =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
class OffensiveViewModel {
  final OffensiveDataService _offensiveDataService = OffensiveDataService();

// EXAMPLES BELOW

  Future<OffensiveData?> getOffensive() async {
    final offensive = await _offensiveDataService.getOffensiveData();
    if (offensive.isNotEmpty) {
      return offensive.first;
    }
    return null;
  }

  Future<OffensiveData> createTeam({
    //required String name,
    //required String location,
  }) async {
    final offensiveData = OffensiveData(name: name, location: location, logo: logo, year: year);
    return await _offensiveDataService.createPlay(offensiveData);
  }

  Future<OffensiveData> updatePlay(OffensiveData offensiveData) async {
    return await _offensiveDataService.updatePlay(offensiveData);
  }
}
/// ---------------------------------------------------------------------------------------------
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

// +FILE+ Models: END
*/