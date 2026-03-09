import 'package:flutter/material.dart';
import 'package:testes_permissoes/viewModel/camera_viewModel.dart';

class CameraPreviewWidget extends StatelessWidget {
  final CameraViewModel cameraVM;
  const CameraPreviewWidget(this.cameraVM, {super.key});

  @override
  Widget build(BuildContext context) {
    if (cameraVM.isLoading) {
      return const CircularProgressIndicator();
    }
    if (cameraVM.imageFile != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.file(
          cameraVM.imageFile!,
          width: 300,
          height: 250,
          fit: BoxFit.cover,
        ),
      );
    }
    return Container(
      width: 300,
      height: 250,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(Icons.image, size: 64, color: Colors.grey),
    );
  }
}
