

sealed class EditProfileStates {}

class EditProfileInitial extends EditProfileStates {}
class EditProfileLoading extends EditProfileStates {}
class EditProfileError extends EditProfileStates {
  final String message ;
  EditProfileError(this.message);
}
class UpdateProfileSuccess extends EditProfileStates {}
class DeleteAccountSuccess extends EditProfileStates {}
