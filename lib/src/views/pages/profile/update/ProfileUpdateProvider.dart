import 'dart:ffi';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_app_uber/src/data/models/ApiError.dart';
import 'package:flutter_app_uber/src/data/models/AuthResponse.dart';
import 'package:flutter_app_uber/src/data/models/User.dart';
import 'package:flutter_app_uber/src/data/providers/LocalStorageProvider.dart';
import 'package:flutter_app_uber/src/data/providers/UserRepositoryProvider.dart';
import 'package:flutter_app_uber/src/data/repositories/UserRepository.dart';
import 'package:flutter_app_uber/src/data/storage/StorageKeys.dart';
import 'package:flutter_app_uber/src/views/providers/AuthSessionProvider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class ProfileUpdateState{

  final int? id;
  final String name;
  final String lastname;
  final String phone;
  final String? errorMessage;
  final File? image;
  final bool success;

  ProfileUpdateState({
    this.id,
    this.name = '',
    this.lastname = '',
    this.phone = '',
    this.errorMessage,
    this.image,
    this.success = false
  });

  ProfileUpdateState copyWith({
    int?  id,
    String? name,
    String? lastname,
    String? phone,
    String? errorMessage,
    File? image,
    bool? success
  }) {
    return ProfileUpdateState(
      id: id ?? this.id,
      name: name ?? this.name,
      lastname: lastname ?? this.lastname,
      phone: phone ?? this.phone,
      image: image ?? this.image,
      success: success ?? this.success
    );
  }
}

class ProfileUpdateNotifier extends StateNotifier<ProfileUpdateState> {

  final UserRepository respository;
  final Ref ref;

  ProfileUpdateNotifier(this.respository, this.ref) : super(ProfileUpdateState());

  void initFromUser(User user) {
    state = state.copyWith(
      id: user.id,
      name: user.name,
      lastname : user.lastname,
      phone: user.phone,
    );    
  }

  void onNameChanged(String value) => state = state.copyWith(name: value);
  void onLastNameChanged(String value) => state = state.copyWith(lastname: value);
  void onPhoneChanged(String value) => state = state.copyWith(phone: value);
  void setImage(File image) => state = state.copyWith(image: image);

  Future<void> update() async{
    try{

      final response = await respository.update(
        id: state.id!, 
        name: state.name, 
        lastname: state.lastname, 
        phone: state.phone,
        image: state.image
      );
      print("Usuario actualizado: ${response.toJson()}");

      final currentSession = ref.read(authSessionProvider);
      if(currentSession == null) return;

      final newSession = AuthResponse(
        token: currentSession.token, 
        user: response
      );

      ref.read(authSessionProvider.notifier).state = newSession;
      final storage = ref.read(localStorageProvider);
      await storage.save(
        key: StorageKeys.auth, 
        value: newSession.toJson()
        );
        state = state.copyWith(success: true, errorMessage: null);
    }
    on DioException catch(e){
      final error = e.error as ApiError;
      state = state.copyWith(errorMessage: error.message, success: false);
    }
  }
}

final profileUpdateProvider = StateNotifierProvider<ProfileUpdateNotifier, ProfileUpdateState>((ref){
  final respository = ref.read(userRepositoryProvider);
  return ProfileUpdateNotifier(respository, ref);
});