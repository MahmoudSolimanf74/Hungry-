import 'package:dio/dio.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/core/network/api_exceptions.dart';
import 'package:hungry/core/network/api_service.dart';
import 'package:hungry/core/utils/pref_helpers.dart';
import 'package:hungry/features/auth/data/user_modle.dart';

class AuthRepo {
  ApiService apiService = ApiService();
  bool isGuest = true;
  UserModle? _currentUser;

  /// login
  Future<UserModle?> login(String email, String password) async {
    try {
      final response = await apiService.post("/login", {
        "email": email,
        "password": password,
      });

      if (response is ApiError) {
        throw response;
      }
      if (response is Map<String, dynamic>) {
        final msg = response['massage'];
        final code = response['code'];
        final data = response['data'];

        if (code != 200 || data == null) {
          throw ApiError(message: msg);
        }

        final user = UserModle.fromJson(response["data"]);
        if (user.token != null) {
          await PrefHelpers.savetoken(user.token!);
          isGuest = false;
          _currentUser = user;
        }
        return user;
      } else {
        throw ApiError(message: "unexpected error from server ");
      }
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  //signup
  Future<UserModle?> signup(String name, String email, String password) async {
    try {
      final response = await apiService.post("/register", {
        "name": name,
        "email": email,
        "password": password,
      });

      if (response is ApiError) {
        throw response;
      }

      if (response is Map<String, dynamic>) {
        final msg = response['message'];
        final code = response['code'];
        final coder = int.tryParse(code);
        // ignore: unused_local_variable
        final data = response['data'];

        if (coder != 200 && coder != 201) {
          throw ApiError(message: msg ?? "unknown");
        }
        final user = UserModle.fromJson(response["data"]);
        if (user.token != null) {
          await PrefHelpers.savetoken(user.token!);
          isGuest = false;
          _currentUser = user;
        }
        return user;
      } else {
        throw ApiError(message: "unexpected error from server ");
      }
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  //Get profile data
  Future<UserModle?> getProfileData() async {
    try {
      final token = await PrefHelpers.gettoken();
      if (token == null || token == "guest") return null;

      final response = await apiService.get("/profile");

      if (response is ApiError) {
        throw response;
      }

      if (response is Map<String, dynamic>) {
        final code = response["code"];
        final coder = code is int ? code : int.tryParse(code.toString()) ?? 0;

        if (coder != 200 && coder != 201) {
          throw ApiError(message: response["message"] ?? "Unknown error");
        }

        final user = UserModle.fromJson(response["data"]);

        if (user.token != null) {
          await PrefHelpers.savetoken(user.token!);
          _currentUser = user;
        }

        return user;
      } else {
        throw ApiError(message: "Unexpected error from server");
      }
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  //update profile data
  Future<UserModle?> updateprofiledata({
    required String name,
    required String email,
    required String address,
    String? Visa,
    String? image,
  }) async {
    try {
      final formdata = FormData.fromMap({
        "name": name,
        "email": email,
        "address": address,
        if (Visa != null && Visa.isNotEmpty) "Visa": Visa,
        if (image != null && image.isNotEmpty)
          "image": await MultipartFile.fromFile(image),
      });
      final response = await apiService.post('/update-profile', formdata);

      if (response is Map<String, dynamic>) {
        final msg = response['message'];
        final code = response['code'];
        final coder = code is int ? code : int.tryParse(code.toString());
        // ignore: unused_local_variable
        final data = response['data'];

        if (coder != 200 && coder != 201) {
          throw ApiError(message: msg ?? "unknown");
        }
        final user = UserModle.fromJson(response["data"]);
        if (user.token != null) {
          await PrefHelpers.savetoken(user.token!);
        }
        _currentUser = user;
        return user;
      } else {
        throw ApiError(message: "unexpected error from server ");
      }
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  //logout
  Future<void> logOut() async {
    try {
      // محاولة عمل logout على السيرفر، لو فشل هنكمل
      await apiService.post("/logout", {});
    } catch (e) { // ممكن تعمل logging
    
    }

    // تنظيف البيانات محليًا
    await PrefHelpers.cleartoken();
    _currentUser = null;
    isGuest = true;
  }

  //auto login
  Future<UserModle?> autoLogin() async {
    final token = await PrefHelpers.gettoken();
    if (token == null || token == 'guest') {
      isGuest = true;
      _currentUser = null;
      return null;
    }
    isGuest = false;
    try {
      final user = await getProfileData();
      _currentUser = user;
      return user;
    } catch (e) {
      await PrefHelpers.cleartoken();
      isGuest = false;
      _currentUser = null;
      return null;
    }
  }

  //continue as a guest
  Future<void> continueAsguest() async {
    isGuest = true;
    _currentUser = null;
    await PrefHelpers.savetoken("guest");
  }

  UserModle? get currentUser => _currentUser;

  bool get isLogedIn => isGuest && _currentUser != null;
}
