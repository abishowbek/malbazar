import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/providers.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/sign_in_sheet.dart';
import '../data/listing_model.dart';
import '../data/listings_repository.dart';

class AddListingScreen extends ConsumerStatefulWidget {
  const AddListingScreen({super.key});

  @override
  ConsumerState<AddListingScreen> createState() => _AddListingScreenState();
}

class _AddListingScreenState extends ConsumerState<AddListingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _animalTypeController = TextEditingController();
  final _breedController = TextEditingController();
  final _genderController = TextEditingController();
  final _ageController = TextEditingController();
  final _weightController = TextEditingController();
  final _priceController = TextEditingController();
  final _regionController = TextEditingController();
  final _settlementController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _sellerNameController = TextEditingController();
  final _sellerPhoneController = TextEditingController();
  final _sellerWhatsappController = TextEditingController();
  final _picker = ImagePicker();
  final List<XFile> _photos = [];
  bool _saving = false;

  @override
  void dispose() {
    _animalTypeController.dispose();
    _breedController.dispose();
    _genderController.dispose();
    _ageController.dispose();
    _weightController.dispose();
    _priceController.dispose();
    _regionController.dispose();
    _settlementController.dispose();
    _descriptionController.dispose();
    _sellerNameController.dispose();
    _sellerPhoneController.dispose();
    _sellerWhatsappController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final file = await _picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      setState(() => _photos.add(file));
    }
  }

  Future<void> _submit() async {
    final strings = AppLocalizations.of(context);
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(strings.validationRequired)),
      );
      return;
    }
    final user = ref.read(firebaseAuthProvider).currentUser;
    if (user == null) {
      await showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        builder: (context) => const SignInSheet(),
      );
      return;
    }
    setState(() => _saving = true);
    // TODO: загрузить фото в Firebase Storage и сохранить ссылки в Listing.
    final listing = Listing(
      id: '',
      animalType: _animalTypeController.text,
      breed: _breedController.text,
      gender: _genderController.text,
      age: _ageController.text,
      weight: _weightController.text.isEmpty ? null : _weightController.text,
      priceKgs: int.tryParse(_priceController.text) ?? 0,
      region: _regionController.text,
      settlement: _settlementController.text,
      description: _descriptionController.text,
      photos: const [],
      sellerId: user.uid,
      sellerName: _sellerNameController.text,
      sellerPhone: _sellerPhoneController.text,
      sellerWhatsApp: _sellerWhatsappController.text.isEmpty
          ? _sellerPhoneController.text
          : _sellerWhatsappController.text,
      createdAt: DateTime.now(),
      viewsCount: 0,
    );
    await ref.read(listingsRepositoryProvider).addListing(listing);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return AppScaffold(
      title: strings.addListing,
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(strings.addPhotos, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              children: [
                ..._photos.map(
                  (photo) => ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.file(
                      File(photo.path),
                      width: 96,
                      height: 96,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                InkWell(
                  onTap: _pickPhoto,
                  child: Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.add_a_photo),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _animalTypeController,
              validator: Validators.requiredField,
              decoration: InputDecoration(hintText: strings.animalType),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _breedController,
              validator: Validators.requiredField,
              decoration: InputDecoration(hintText: strings.breed),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _genderController,
              validator: Validators.requiredField,
              decoration: InputDecoration(hintText: strings.gender),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _ageController,
              validator: Validators.requiredField,
              decoration: InputDecoration(hintText: strings.age),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _weightController,
              decoration: InputDecoration(hintText: strings.weight),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _priceController,
              validator: Validators.requiredField,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(hintText: strings.price),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _regionController,
              validator: Validators.requiredField,
              decoration: InputDecoration(hintText: strings.region),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _settlementController,
              validator: Validators.requiredField,
              decoration: InputDecoration(hintText: strings.settlement),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _descriptionController,
              maxLines: 4,
              validator: Validators.requiredField,
              decoration: InputDecoration(hintText: strings.description),
            ),
            const SizedBox(height: 16),
            Text(strings.phone, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            TextFormField(
              controller: _sellerNameController,
              validator: Validators.requiredField,
              decoration: InputDecoration(hintText: strings.name),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _sellerPhoneController,
              validator: Validators.requiredField,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(hintText: strings.phone),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _sellerWhatsappController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(hintText: strings.whatsAppNumber),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: strings.save,
              icon: Icons.save,
              onPressed: _saving ? null : _submit,
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
