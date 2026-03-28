import 'package:healthy_app/Features/auth/data/auth_data_source_contract/auth_local_data_source_contract.dart';
import 'package:healthy_app/Features/auth/data/auth_data_source_contract/auth_remote_data_source_contract.dart';
import 'package:healthy_app/Features/auth/data/mappers/login_mapper/login_mapper.dart';
import 'package:healthy_app/Features/auth/data/models/login_models/login_request.dart';
import 'package:healthy_app/Features/auth/data/models/login_models/login_response.dart';
import 'package:healthy_app/Features/auth/domain/auth_repo_contract/auth_repo_contract.dart';
import 'package:healthy_app/Features/auth/domain/entities/login_entity/login_entity.dart';
import 'package:healthy_app/core/base_response/base_response.dart';
import 'package:healthy_app/core/helpers/api_execution_mixin.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AuthRepoContract)
class AuthRepoImpl with ApiExecutionMixin implements AuthRepoContract {
  final AuthRemoteDataSourceContract _remoteDataSource;
  final AuthLocalDataSourceContract _localDataSource;

  AuthRepoImpl(this._remoteDataSource, this._localDataSource);


  /// --- Login ---
  @override
  Future<BaseResponse<LoginEntity>> login(
    LoginRequest request,
    bool isRememberMe,
  ) async {
    final result = await execute<LoginResponse, LoginEntity>(
      action: () async => await _remoteDataSource.login(request),
      mapper: (response) => response.toEntity(),
    );

    if (result is SuccessResponse<LoginEntity>) {
      final token = result.data.token;
      if (token != null && token.isNotEmpty) {
        await _localDataSource.saveToken(token);
        await _localDataSource.saveRememberMe(isRememberMe);
      }
    }
    return result;
  }

  @override
  Future<bool> isLoggedIn() async {
    final token = await _localDataSource.getToken();
    final isRememberMe = await _localDataSource.getRememberMe();

    return (token != null && token.isNotEmpty) && isRememberMe;
  }


}
