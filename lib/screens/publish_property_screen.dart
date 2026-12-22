
import 'package:flutter/material.dart';
import '../property_store.dart';

class PublishPropertyScreen extends StatefulWidget {
  const PublishPropertyScreen({super.key});

  @override
  State<PublishPropertyScreen> createState() =>
      _PublishPropertyScreenState();
}

class _PublishPropertyScreenState extends State<PublishPropertyScreen> {
  final _formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  final bedroomsController = TextEditingController();
  final bathroomsController = TextEditingController();
  final areaController = TextEditingController();
  final addressController = TextEditingController();

  String selectedCity = 'Nador';
  String selectedPropertyType = 'Apartment';
  String selectedListingType = 'Rent';

  final Color navy = const Color(0xFF17336D);
  final Color blue = const Color(0xFF2563EB);
  final Color background = const Color(0xFFF3F6FC);

  final List<String> cities = [
    'Nador',
    'Selouane',
    'Al Hoceima',
    'Oujda',
    'Casablanca',
    'Rabat',
    'Tangier',
    'Fes',
    'Marrakech',
  ];

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    priceController.dispose();
    bedroomsController.dispose();
    bathroomsController.dispose();
    areaController.dispose();
    addressController.dispose();
    super.dispose();
  }

  void publishProperty() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final property = <String, dynamic>{
      'id': DateTime.now().millisecondsSinceEpoch,
      'title': titleController.text.trim(),
      'description': descriptionController.text.trim(),
      'price': double.parse(priceController.text.trim()),
      'city': selectedCity,
      'location': addressController.text.trim(),
      'address': addressController.text.trim(),
      'propertyType': selectedPropertyType,
      'listingType': selectedListingType,
      'category': selectedListingType,
      'bedrooms': int.parse(bedroomsController.text.trim()),
      'bathrooms': int.parse(bathroomsController.text.trim()),
      'beds': int.parse(bedroomsController.text.trim()),
      'baths': int.parse(bathroomsController.text.trim()),
      'area': double.parse(areaController.text.trim()),
      'image': '',
      'isFavorite': false,
    };

    // Save the property in the shared temporary store.
    PropertyStore.properties.insert(0, property);

    // Return to the previous screen.
    Navigator.pop(context, property);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Property published successfully!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget sectionTitle(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w900,
            color: navy,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF8491A5),
          ),
        ),
      ],
    );
  }

  Widget textField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    bool isNumber = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF263750),
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 9),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'This field is required';
            }

            if (isNumber) {
              final number = double.tryParse(value.trim());

              if (number == null || number <= 0) {
                return 'Enter a valid number greater than 0';
              }
            }

            return null;
          },
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: blue),
            filled: true,
            fillColor: const Color(0xFFF7F9FD),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 17,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: Color(0xFFE2E8F0),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: blue,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget dropdownField({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF263750),
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 9),
        DropdownButtonFormField<String>(
          initialValue: value,
          isExpanded: true,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: blue),
            filled: true,
            fillColor: const Color(0xFFF7F9FD),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 15,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: Color(0xFFE2E8F0),
              ),
            ),
          ),
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget uploadImageBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 27,
        horizontal: 15,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FD),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFB8CCF5),
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color(0xFFE5EDFF),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(
              Icons.cloud_upload_outlined,
              size: 32,
              color: blue,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Upload Property Photos',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF263750),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Add attractive photos of your property',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF8491A5),
            ),
          ),
          const SizedBox(height: 13),
          OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Image selection will be enabled soon.',
                  ),
                ),
              );
            },
            icon: const Icon(Icons.add_photo_alternate_outlined),
            label: const Text('Choose Photos'),
            style: OutlinedButton.styleFrom(
              foregroundColor: blue,
              side: BorderSide(color: blue),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget numberField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
  }) {
    return Expanded(
      child: textField(
        label: label,
        hint: hint,
        icon: icon,
        controller: controller,
        keyboardType: TextInputType.number,
        isNumber: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: Text(
          'Publish Property',
          style: TextStyle(
            color: navy,
            fontWeight: FontWeight.w900,
            fontSize: 20,
          ),
        ),
        iconTheme: IconThemeData(color: navy),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(19),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF2563EB),
                      Color(0xFF17336D),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.home_work_outlined,
                      color: Colors.white,
                      size: 32,
                    ),
                    SizedBox(height: 13),
                    Text(
                      'List Your Property',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Reach people looking for their next home.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 27),

              sectionTitle(
                'Basic Information',
                'Tell us about your property.',
              ),

              const SizedBox(height: 18),

              textField(
                label: 'Property Title',
                hint: 'e.g. Modern Apartment in Nador',
                icon: Icons.home_outlined,
                controller: titleController,
              ),

              const SizedBox(height: 17),

              textField(
                label: 'Description',
                hint: 'Describe your property...',
                icon: Icons.description_outlined,
                controller: descriptionController,
                maxLines: 4,
              ),

              const SizedBox(height: 27),

              sectionTitle(
                'Property Location',
                'Where is your property located?',
              ),

              const SizedBox(height: 18),

              dropdownField(
                label: 'City',
                value: selectedCity,
                items: cities,
                icon: Icons.location_city,
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedCity = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 17),

              textField(
                label: 'Address',
                hint: 'Street, neighborhood...',
                icon: Icons.location_on_outlined,
                controller: addressController,
              ),

              const SizedBox(height: 27),

              sectionTitle(
                'Property Details',
                'Choose the property category and listing type.',
              ),

              const SizedBox(height: 18),

              dropdownField(
                label: 'Property Type',
                value: selectedPropertyType,
                items: [
                  'Apartment',
                  'House',
                  'Villa',
                  'Studio',
                  'Land',
                  'Commercial',
                ],
                icon: Icons.apartment,
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedPropertyType = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 17),

              dropdownField(
                label: 'Listing Type',
                value: selectedListingType,
                items: ['Rent', 'Sale'],
                icon: Icons.sell_outlined,
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedListingType = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 17),

              textField(
                label: 'Price (MAD)',
                hint: 'Enter property price',
                icon: Icons.payments_outlined,
                controller: priceController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                isNumber: true,
              ),

              const SizedBox(height: 27),

              sectionTitle(
                'Property Features',
                'Add useful details for potential clients.',
              ),

              const SizedBox(height: 18),

              Row(
                children: [
                  numberField(
                    label: 'Bedrooms',
                    hint: 'e.g. 3',
                    icon: Icons.bed_outlined,
                    controller: bedroomsController,
                  ),
                  const SizedBox(width: 13),
                  numberField(
                    label: 'Bathrooms',
                    hint: 'e.g. 2',
                    icon: Icons.bathtub_outlined,
                    controller: bathroomsController,
                  ),
                ],
              ),

              const SizedBox(height: 17),

              textField(
                label: 'Area (m²)',
                hint: 'e.g. 120',
                icon: Icons.square_foot,
                controller: areaController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                isNumber: true,
              ),

              const SizedBox(height: 27),

              sectionTitle(
                'Property Photos',
                'Photos help your property stand out.',
              ),

              const SizedBox(height: 17),

              uploadImageBox(),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 57,
                child: ElevatedButton(
                  onPressed: publishProperty,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: blue,
                    foregroundColor: Colors.white,
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.publish),
                      SizedBox(width: 10),
                      Text(
                        'Publish Property',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
