import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:tell_pra/signup_screen/signup.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dashboardstats_model.dart';
import 'data.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:http/http.dart' as http;
import 'getcomplaints_model.dart';
import 'local_model.dart' as local;
import 'login_model.dart';

class LoadingNotifier extends StateNotifier<bool> {
  LoadingNotifier() : super(false);  // Initially, the loading state is false.

  void startLoading() {
    state = true;  // Set the loading state to true.
  }

  void stopLoading() {
    state = false;  // Set the loading state to false.
  }
}

class SignupNotifier extends StateNotifier<AppState> {
  SignupNotifier() : super(AppState(loading: false));

  bool get loading => state.loading;

  Future<Response> signup(user us, WidgetRef ref) async {
    final url =
        'https://dev-poltrain.punjabpolice.gov.pk/TPRA/public/api/signup';

    state = state.copyWith(loading: false);

    final response = await http.post(
      Uri.parse(url),
      headers: {
        'HEADER-API-KEY': 'AewHnVKkfV2PKscUzaSVhqZIErXCag5c',
      },
      body: {
        'name': us.name,
        'cnic': us.cnic,
        'email': us.email,
        'phone': us.phone,
        'password': us.password,
        'gender': us.gender,
      },
    );
    print(response.body);

    await Future.delayed(const Duration(milliseconds: 1500));

    state = state.copyWith(loading: false);
    return response;
  }
}

class LoginNotifier extends StateNotifier<AppState> {
  LoginNotifier() : super(AppState(loading: false));

  bool get loading => state.loading;

  Future<LoginResponse> login(
      user us, WidgetRef ref, BuildContext context) async {
    final url =
        'https://dev-poltrain.punjabpolice.gov.pk/TPRA/public/api/login';

    state = state.copyWith(loading: true);

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'HEADER-API-KEY': 'AewHnVKkfV2PKscUzaSVhqZIErXCag5c',
        },
        body: {
          'email': us.email,
          'password': us.password,
        },
      );
      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        LoginResponse loginResponse = LoginResponse.fromJson(jsonResponse);
        print(response.body);
        await Future.delayed(const Duration(milliseconds: 1500));
        state = state.copyWith(loading: false);
        return loginResponse;
      } else {
        throw Exception(
            'Failed to load data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      state = state.copyWith(loading: false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Login Failed'),
          duration: Duration(seconds: 2),
        ),
      );
      throw Exception('Error in Request: $e');
    }
  }
}

class ForgotPinNotifier extends StateNotifier<AppState> {
  ForgotPinNotifier() : super(AppState(loading: false));

  bool get loading => state.loading;

  Future<Response> forgotpin(user us, WidgetRef ref) async {
    final url =
        'https://dev-poltrain.punjabpolice.gov.pk/TPRA/public/api/forgot_password';

    state = state.copyWith(loading: true);

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'HEADER-API-KEY': 'AewHnVKkfV2PKscUzaSVhqZIErXCag5c',
        },
        body: {
          'email': us.email,
        },
      );
      if (response.statusCode == 200) {
        print(response.body);
        await Future.delayed(const Duration(milliseconds: 1500));
        state = state.copyWith(loading: false);
        return response;
      } else {
        throw Exception(
            'Failed to load data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      state = state.copyWith(loading: false);
      throw Exception('Error in Request: $e');
    }
  }
}

class XDashboardNotifier extends StateNotifier<AppState> {
  XDashboardNotifier() : super(AppState(loading: false));

  bool get loading => state.loading;

  Future<StatsResponse> getstats() async {
    final url =
        'https://dev-poltrain.punjabpolice.gov.pk/TPRA/public/api/dashboard_stats?HEADER-API-KEY=AewHnVKkfV2PKscUzaSVhqZIErXCag5c';

    state = state.copyWith(loading: false);

    String? token = await getToken();

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer ${token}',
          'HEADER-API-KEY': 'AewHnVKkfV2PKscUzaSVhqZIErXCag5c',
        },
        body: {
          'date_range': '2024-08-01_2024-09-30',
        },
      );
      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        StatsResponse statsResponse = StatsResponse.fromJson(jsonResponse);
        print(response.body);
        await Future.delayed(const Duration(milliseconds: 1500));
        state = state.copyWith(loading: false);
        return statsResponse;
      } else {
        throw Exception(
            'Failed to load data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      state = state.copyWith(loading: false);
      throw Exception('Error in Request: $e');
    }
  }
}

class DashboardNotifier {
  Future<StatsResponse> getStats() async {
    final url =
        'https://dev-poltrain.punjabpolice.gov.pk/TPRA/public/api/dashboard_stats?HEADER-API-KEY=AewHnVKkfV2PKscUzaSVhqZIErXCag5c';

    String? token = await getToken();

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
          'HEADER-API-KEY': 'AewHnVKkfV2PKscUzaSVhqZIErXCag5c',
        },
        body: {
          'date_range': '2024-08-01_2024-09-30',
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        StatsResponse statsResponse = StatsResponse.fromJson(jsonResponse);
        return statsResponse;
      } else {
        throw Exception(
            'Failed to load data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error in Request: $e');
    }
  }
}

class LocalNotifier extends StateNotifier<AppState> {
  LocalNotifier() : super(AppState(loading: false));

  bool get loading => state.loading;

  Future<local.SyncResponse> getLocal() async {
    final url = 'https://dev-poltrain.punjabpolice.gov.pk/TPRA/public/api/sync';

    state = state.copyWith(loading: true);

    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'HEADER-API-KEY': 'AewHnVKkfV2PKscUzaSVhqZIErXCag5c',
        },
      );
      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        local.SyncResponse localResponse =
            local.SyncResponse.fromJson(jsonResponse);
        print(response.body);
        await Future.delayed(const Duration(milliseconds: 1500));
        state = state.copyWith(loading: false);
        return localResponse;
      } else {
        throw Exception(
            'Failed to load data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      state = state.copyWith(loading: false);
      throw Exception('Error in Request: $e');
    }
  }
}

class RegisterComplaintNotifier extends StateNotifier<AppState> {
  RegisterComplaintNotifier() : super(AppState(loading: false));

  bool get loading => state.loading;

  Future<void> registerComplaint(
      local.SubCategory subcat,
      String business,
      String pntn,
      local.District district,
      String address,
      String description,
      List<String?> filePaths,
      List<String?> fileNames) async {

    // state = state.copyWith(loading: true);
    AppState(loading: true);

    String? token = await getToken();

    var headers = {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
      'HEADER-API-KEY': 'AewHnVKkfV2PKscUzaSVhqZIErXCag5c',
      // 'Content-Type': 'multipart/form-data',
      'Cookie': 'PHPSESSID=hootd46uvko6qbsfrf057m70r1; laravel_session=eyJpdiI6Inc4YU8zVjhEQktSYWtNQzNRRWVVMWc9PSIsInZhbHVlIjoiL2ROZTUrcUdXYTVYWGkrNGVuK2Y1ZzllQzNKTzd0cW5PMm5sRUJKWkE1R09ad0RFSEdiczQrREo2S1FTbG04RGxwZFZIdmRUSUdxRTVBSkdsZHNkNDVxU21yWUFzUnJhaGROM0x5RUVGSEpXek5tbldRdXUvNzNtS3Byb0NqMksiLCJtYWMiOiIyNTU3YjNlY2VjMTllNjY0ZTBlMWE5OWYxNDI0M2VjZTgzYjBmNjYyMTgxNGIyZmVkZjMyNWVlZDQ5ZDgyNWY1IiwidGFnIjoiIn0%3D'
    };

    var request = http.MultipartRequest(
        'POST',
        Uri.parse(
            'https://dev-poltrain.punjabpolice.gov.pk/TPRA/public/api/register_complaint'));

    // Add fields
    request.fields.addAll({
      'sub_category_id': '${subcat.id}',
      'business_name': business,
      'pntn': pntn,
      'district_id': '${district.id}',
      'city_id': '${district.id}',
      'lat': '12.78768',
      'lng': '12.78768',
      'address': address,
      'description': description,
    });

    // Add files
    try {
      for (int i = 0; i < filePaths.length; i++) {
        request.files.add(await http.MultipartFile.fromPath(
            'attachments[]', '${filePaths[i]}'));
      }
    } catch (e) {
      print("Error adding files: $e");
    }

    // Add headers
    request.headers.addAll(headers);

    // Send the request and handle the response
    try {
      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        print(
            'Files uploaded successfully! Status code: ${response.statusCode}');
        await Future.delayed(const Duration(milliseconds: 1500));
        AppState(loading: true);
        // state = state.copyWith(loading: false);
      } else {
        AppState(loading: true);
        // state = state.copyWith(loading: false);
        throw Exception(
            'Failed to send data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      // state = state.copyWith(loading: false);
      AppState(loading: true);
      print("Request failed: $e");

    }
  }

  Future<void> registercomplaint(
      local.SubCategory subcat,
      String business,
      String pntn,
      local.District district,
      String address,
      String description,
      List<String?> filePaths,
      List<String?> fileNames) async {
    final url =
        'https://dev-poltrain.punjabpolice.gov.pk/TPRA/public/api/register_complaint';

    state = state.copyWith(loading: true);

    String? token = await getToken();

    try {
      print('sending request');
      var request = http.MultipartRequest('POST', Uri.parse(url));

      request.headers.addAll({
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
        'HEADER-API-KEY': 'AewHnVKkfV2PKscUzaSVhqZIErXCag5c',
        'Content-Type': 'multipart/form-data',
      });

      // Add form fields (e.g., other form data)
      request.fields['sub_category_id'] = '${subcat.id}';
      request.fields['business_name'] = business;
      request.fields['pntn'] = pntn;
      request.fields['district_id'] = '${district.id}';
      request.fields['city_id'] = '${district.id}';
      request.fields['lat'] = '12.78768';
      request.fields['lng'] = '12.78768';
      request.fields['address'] = address;
      request.fields['description'] = description;

      for (int i = 0; i < filePaths.length; i++) {
        String? filePath = filePaths[i];
        String? fileName = fileNames[i];

        if (filePath != null && fileName != null) {
          var file = File(filePath);
          var fileStream = http.ByteStream(file.openRead());
          var fileLength = await file.length();

          var multipartFile = http.MultipartFile(
            'attachments[]',
            fileStream,
            fileLength,
            filename: fileName,
          );

          request.files.add(multipartFile);
        }
      }

      var response = await request.send();
      print('request sent');

      if (response.statusCode == 200) {
        print(
            'Files uploaded successfully! Status code: ${response.statusCode}');
        await Future.delayed(const Duration(milliseconds: 1500));
        state = state.copyWith(loading: false);
      } else {
        throw Exception(
            'Failed to send data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      state = state.copyWith(loading: false);
      throw Exception('Error in request: $e');
    }
  }
}

// final  complaintResponce = StateProvider<ComplaintResponse>((ref)=>ComplaintResponse());
class GetComplaintsNotifier extends StateNotifier<AppState> {
  GetComplaintsNotifier() : super(AppState(loading: false));

  bool get loading => state.loading;

  Future<ComplaintResponse> getcomplaints() async {
    final url =
        'https://dev-poltrain.punjabpolice.gov.pk/TPRA/public/api/get_complaints';

    // Set loading state to true
    state = state.copyWith(loading: true);

    // Get the token and filter values
    String? token = await getToken();
    String? status;
    String? district;

    try {
      // Await the result of getstatusfilter() and cast it to String (or handle null)
      status = await getstatusfilter() as String?;

      // Await the result of getdistrictfilter() similarly
      district = await getdistrictfilter() as String?;

      print("Status from SharedPreferences: $status");
      print("District from SharedPreferences: $district");

      // Initialize body parameters
      Map<String, String> bodyParams = {};

      // Add district to body if it's not null or empty
      if (district != null && district.isNotEmpty) {
        bodyParams['district_id'] = '$district';
        print('Adding district to body: $district');
      }

      // Add status to body if it's not null or empty
      if (status != null && status.isNotEmpty) {
        bodyParams['status'] = '$status';
        print('Adding status to body: $status');
      }

      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
          'HEADER-API-KEY': 'AewHnVKkfV2PKscUzaSVhqZIErXCag5c',
        },
        body: bodyParams,
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        ComplaintResponse complaintResponse = ComplaintResponse.fromJson(jsonResponse);

        print("Response Body: ${response.body}");

        // Add a delay and set loading state to false
        await Future.delayed(const Duration(milliseconds: 1500));
        state = state.copyWith(loading: false);

        // ref.read(complaintResponce.notifier).state = complaintResponse;
        return complaintResponse;
      } else {
        throw Exception('Failed to load data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      state = state.copyWith(loading: false);
      throw Exception('Error in Request: $e');
    }
  }

}

final signupNotifierProvider =
    StateNotifierProvider<SignupNotifier, AppState>((ref) => SignupNotifier());
final signuploadingProvider = StateNotifierProvider<LoadingNotifier, bool>((ref) {
  return LoadingNotifier();
});

final loginNotifierProvider =
    StateNotifierProvider<LoginNotifier, AppState>((ref) => LoginNotifier());

final forgotpinNotifierProvider =
    StateNotifierProvider<ForgotPinNotifier, AppState>(
        (ref) => ForgotPinNotifier());

final dashboardStatsProvider = FutureProvider<StatsResponse>((ref) async {
  final dashboardNotifier = XDashboardNotifier();
  return await dashboardNotifier.getstats();
});
final dashloadingProvider = StateNotifierProvider<LoadingNotifier, bool>((ref) {
  return LoadingNotifier();
});


final localProvider = FutureProvider<local.SyncResponse>((ref) async {
  final localNotifier = LocalNotifier();
  return await localNotifier.getLocal();
});

final registercomplaintNotifierProvider =
    StateNotifierProvider<RegisterComplaintNotifier, AppState>(
        (ref) => RegisterComplaintNotifier());
final regComloadingProvider = StateNotifierProvider<LoadingNotifier, bool>((ref) {
  return LoadingNotifier();
});

final getcomplaintProvider = FutureProvider<ComplaintResponse>((ref) async {
  final getcomplaintNotifier = GetComplaintsNotifier();
  return await getcomplaintNotifier.getcomplaints();
});


@riverpod
class userNotifier extends Notifier<user> {
  @override
  user build() {
    return user('', '', '', '', '', '');
  }

  user setuser(user u) {
    state = u;
    return u;
  }
}

final userProvider = NotifierProvider<userNotifier, user>(() {
  return userNotifier();
});

class AppState {
  final bool loading;

  AppState({required this.loading});

  // Create a copyWith method to update the state
  AppState copyWith({bool? loading}) {
    return AppState(
      loading: loading ?? this.loading,
    );
  }
}

// Function to save data
Future<void> saveuserToken(String token) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('token', token);
}

Future<void> saveuserData(String name, String email, String password) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('name', name);
  await prefs.setString('email', email);
  await prefs.setString('password', password);
}

// Function to retrieve data
Future<String?> getusername() async {
  final prefs = await SharedPreferences.getInstance();
  String? name = prefs.getString('name'); // Get saved string
  print('name: $name');
  return name;
}

// Function to retrieve data
Future<String?> getemail() async {
  final prefs = await SharedPreferences.getInstance();
  String? email = prefs.getString('email'); // Get saved string
  print('email: $email');
  return email;
}

// Function to retrieve data
Future<String?> getpassword() async {
  final prefs = await SharedPreferences.getInstance();
  String? password = prefs.getString('password'); // Get saved string
  print('email: $password');
  return password;
}

// Function to retrieve data
Future<String?> getToken() async {
  final prefs = await SharedPreferences.getInstance();
  String? token = prefs.getString('token'); // Get saved string
  print('token: $token');
  return token;
}

Future<void> deleteuser() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('name');
  await prefs.remove('email');
  await prefs.remove('password');
  await prefs.remove('token');
}

Future<void> savestatusfilter(String status) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('status', status);
}

Future<String?> getstatusfilter() async {
  final prefs = await SharedPreferences.getInstance();
  String? status = prefs.getString('status'); // Get saved string
  print('status: $status');
  return status;
}

Future<void> deletestatusfilter() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('status');
}

Future<void> savedistrictfilter(String district) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('district', district);
}

Future<String?> getdistrictfilter() async {
  final prefs = await SharedPreferences.getInstance();
  String? district = prefs.getString('district'); // Get saved string
  print('district: $district');
  return district;
}

Future<void> deletedistrictfilter() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('district');
}
