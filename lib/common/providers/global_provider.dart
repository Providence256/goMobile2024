import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'global_provider.g.dart';

final authNotifierProvider = Provider((ref) => FirebaseAuth.instance);

@riverpod
class HidePassword extends _$HidePassword {
  @override
  bool build() {
    return true;
  }

  void showPassword(bool value) {
    state = value;
  }
}

@riverpod
class NewPassWord extends _$NewPassWord {
  @override
  bool build() {
    return true;
  }

  void showNewPassword(bool value) {
    state = value;
  }
}

@riverpod
class ConfirmPassword extends _$ConfirmPassword {
  @override
  bool build() {
    return true;
  }

  void showConfirmPass(bool value) {
    state = value;
  }
}

@riverpod
class ImageUpload extends _$ImageUpload {
  final ImagePicker _picker = ImagePicker();

  @override
  XFile? build() {
    return null;
  }

  Future<void> selectPhoto() async {
    final pickedImage = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (pickedImage != null) {
      state = pickedImage;
    }
  }

  void clearPhoto() {
    state = null;
  }

  bool isValid() {
    return state != null;
  }
}

@riverpod
class MultipleImageUpload extends _$MultipleImageUpload {
  final ImagePicker _picker = ImagePicker();
  @override
  List<XFile?> build() {
    return [];
  }

  Future<void> selectPhotos() async {
    final pickedImages = await _picker.pickMultiImage(imageQuality: 50);

    if (pickedImages.isNotEmpty) {
      state = [...state, ...pickedImages];
    }
  }

  void removePhoto(int index) {
    state = List.from(state)..removeAt(index);
  }

  bool isValid() {
    return state.isNotEmpty;
  }

  void clearState() {
    state = [];
  }

  void setPhotos(List<String?> images) {
    final imagesFiles = images.map((imageUrl) => XFile(imageUrl!)).toList();

    state = [...imagesFiles];
  }
}
