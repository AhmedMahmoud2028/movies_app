import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'edit_profile_states.dart';

class EditProfileCubit extends Cubit<EditProfileStates> {
  EditProfileCubit() : super(EditProfileInitial());

  Future<void> updateUserData({required String name, required String phone}) async {
    emit(EditProfileLoading());

    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        await user.updateDisplayName(name);

         await FirebaseFirestore.instance.collection('users').doc(user.uid).update({
           'phone': phone,
           'name': name,
         });

        emit(UpdateProfileSuccess());
      } else {
        emit(EditProfileError("No user logged in!"));
      }
    } catch (e) {
      emit(EditProfileError(e.toString()));
    }
  }


  Future<void> deleteAccount() async {
    emit(EditProfileLoading());

    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        await user.delete();

        emit(DeleteAccountSuccess());
      } else {
        emit(EditProfileError("No user logged in!"));
      }
    } catch (e) {
      emit(EditProfileError(e.toString()));
    }
  }
}