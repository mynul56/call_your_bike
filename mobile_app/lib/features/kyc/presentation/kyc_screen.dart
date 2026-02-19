import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../kyc/bloc/kyc_cubit.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../injection_container.dart' as di;

class KycScreen extends StatelessWidget {
  const KycScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<KycCubit>(),
      child: Scaffold(
        appBar: AppBar(title: const Text('KYC Verification')),
        body: BlocConsumer<KycCubit, KycState>(
          listener: (context, state) {
            if (state is KycSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('KYC Submitted Successfully!')),
              );
              Navigator.pop(context);
            } else if (state is KycError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            File? idImage;
            File? selfieImage;
            bool isLoading = false;

            if (state is KycImagesSelected) {
              idImage = state.idImage;
              selfieImage = state.selfieImage;
            } else if (state is KycLoading) {
              isLoading = true;
            }

            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  const Text(
                    'Please upload your National ID and a Selfie to verify your identity.',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 32),
                  _ImagePickerBox(
                    label: 'National ID',
                    image: idImage,
                    onTap: () async {
                      final picker = ImagePicker();
                      final pickedFile = await picker.pickImage(
                        source: ImageSource.gallery,
                      );
                      if (context.mounted && pickedFile != null) {
                        context.read<KycCubit>().selectIdImage(
                          File(pickedFile.path),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 24),
                  _ImagePickerBox(
                    label: 'Selfie',
                    image: selfieImage,
                    onTap: () async {
                      final picker = ImagePicker();
                      final pickedFile = await picker.pickImage(
                        source: ImageSource.camera,
                      ); // Camera for selfie
                      if (context.mounted && pickedFile != null) {
                        context.read<KycCubit>().selectSelfieImage(
                          File(pickedFile.path),
                        );
                      }
                    },
                  ),
                  const Spacer(),
                  PrimaryButton(
                    text: 'Submit Verification',
                    isLoading: isLoading,
                    onPressed: () {
                      context.read<KycCubit>().submitKyc();
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ImagePickerBox extends StatelessWidget {
  final String label;
  final File? image;
  final VoidCallback onTap;

  const _ImagePickerBox({
    required this.label,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
              image: image != null
                  ? DecorationImage(image: FileImage(image!), fit: BoxFit.cover)
                  : null,
            ),
            child: image == null
                ? const Center(
                    child: Icon(
                      Icons.add_a_photo,
                      color: AppColors.textSecondary,
                      size: 40,
                    ),
                  )
                : null,
          ),
        ],
      ),
    );
  }
}
