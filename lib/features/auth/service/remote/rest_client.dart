import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/constants/app_constants.dart' show AppConstants;
import '../../../../core/models/api_response.dart' show ApiResponse;
import '../../models/auth_api.dart';

part 'rest_client.g.dart';

@RestApi()
abstract class RestClient {
  factory RestClient(Dio dio, {String? baseUrl}) = _RestClient;

  @POST(AppConstants.loginUrl)
  Future<ApiResponse<AuthResponse>> login(@Body() LoginRequest request);

  @GET(AppConstants.meUrl)
  Future<ApiResponse<UserDto>> getMe({
    @Header('Authorization') required String token,
  });

  @POST(AppConstants.logoutUrl)
  Future<void> logout({@Header('Authorization') required String token});
}
