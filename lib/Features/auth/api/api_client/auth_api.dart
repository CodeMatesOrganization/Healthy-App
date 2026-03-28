
import 'package:dio/dio.dart';
import 'package:healthy_app/Features/auth/data/models/login_models/login_request.dart';
import 'package:healthy_app/Features/auth/data/models/login_models/login_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import 'package:healthy_app/core/constants/api_constants.dart';
// coverage:ignore-file

part 'auth_api.g.dart';

@lazySingleton
@RestApi()
@injectable
abstract class AuthApi {
  @factoryMethod
  factory AuthApi(@Named("authDio") Dio dio) = _AuthApi;

  /// === Login Endpoint ===
  @POST(ApiConstants.login)
  Future<LoginResponse> login(@Body() LoginRequest request);


}
