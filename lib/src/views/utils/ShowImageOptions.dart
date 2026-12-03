import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_app_uber/src/views/pages/profile/update/ProfileUpdateProvider.dart';
import 'package:flutter_app_uber/src/views/utils/ImagePickerUtil.dart';

void showImageOptions(
  BuildContext context,
  ProfileUpdateNotifier notifier
) {

  showModalBottomSheet(
    context: context, 
    builder: (_){
      return SafeArea(
        child: Wrap(
          children: [
            ListTile(
            leading: const Icon(Icons.photo_library),
            title: const Text("Seleccionar de galeria"),
            onTap: () async {
              final File? image = await ImagePickerUtil.pickFromGallery();
              if (image != null) {
                notifier.setImage(image);
              }
              Navigator.pop(context);
            },
            ),
            ListTile(
            leading: const Icon(Icons.camera_alt),
            title: const Text("Tomar foto"),
            onTap: () async {
              final File? image = await ImagePickerUtil.takePhoto();
              if (image != null) {
                notifier.setImage(image);
              }
              Navigator.pop(context);
            },
            )
          ],
        )
      );
    }
  );
}