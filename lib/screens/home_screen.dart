
import 'package:flutter/material.dart';

import '../property_store.dart';
import 'favorites_screen.dart';
import 'property_details_screen.dart';
import 'profile_screen.dart';
import 'publish_property_screen.dart';

class HomeScreen extends StatefulWidget {
  final String role;
  final String name;
  final String email;
  final String phone;

  const HomeScreen({
    super.key,
    this.role = 'client',
    this.name = 'Ilyass Arbahi',
    this.email = 'ilyass@example.com',
    this.phone = '+212 600 000 000',
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedCategory = 0;
  int selectedTab = 0;

  String selectedCity = 'All Cities';
  String selectedListingType = 'All';

  final TextEditingController searchController =
      TextEditingController();

  final Color primaryColor = const Color(0xFF2878F0);
  final Color darkColor = const Color(0xFF142B4A);
  final Color backgroundColor = const Color(0xFFF5F8FF);

  final List<Map<String, dynamic>> favorites = [];

  final List<String> cities = [
    'All Cities',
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

  final List<String> categories = [
    'All',
    'Apartment',
    'House',
    'Villa',
    'Studio',
  ];

  // Sample properties.
  final List<Map<String, dynamic>> properties = [
    {
      'name': 'Modern Apartment',
      'location': 'Nador',
      'price': 4500,
      'type': 'Rent',
      'category': 'Apartment',
      'beds': 3,
      'baths': 2,
      'area': 120,
      'image':
          'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=900',
    },
    {
      'name': 'Luxury Villa',
      'location': 'Al Hoceima',
      'price': 2500000,
      'type': 'Sale',
      'category': 'Villa',
      'beds': 4,
      'baths': 3,
      'area': 250,
      'image':
          'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=900',
    },
    {
      'name': 'Elegant Studio',
      'location': 'Selouane',
      'price': 2000,
      'type': 'Rent',
      'category': 'Studio',
      'beds': 1,
      'baths': 1,
      'area': 55,
      'image':
          'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=900',
    },
    {
      'name': 'Family House',
      'location': 'Nador',
      'price': 1200000,
      'type': 'Sale',
      'category': 'House',
      'beds': 4,
      'baths': 2,
      'area': 180,
      'image':
          'https://images.unsplash.com/photo-1600047509807-ba8f99d2cdde?w=900',
    },
    {
      'name': 'Modern Apartment',
      'location': 'Casablanca',
      'price': 6000,
      'type': 'Rent',
      'category': 'Apartment',
      'beds': 2,
      'baths': 1,
      'area': 95,
      'image':
          'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?w=900',
    },
    {
      'name': 'Luxury House',
      'location': 'Oujda',
      'price': 950000,
      'type': 'Sale',
      'category': 'House',
      'beds': 3,
      'baths': 2,
      'area': 160,
      'image':
          'https://images.unsplash.com/photo-1600566753086-00f18fb6b3ea?w=900',
    },
  ];

  bool get isOwner => widget.role.toLowerCase() == 'owner';

  // Convert published properties into the format used by HomeScreen.
  Map<String, dynamic> normalizeProperty(
    Map<String, dynamic> property,
  ) {
    return {
      ...property,
      'name': property['name'] ?? property['title'] ?? 'Property',
      'location': property['city'] ??
          property['location'] ??
          property['address'] ??
          '',
      'type': property['listingType'] ??
          property['type'] ??
          property['category'] ??
          'Rent',
      'category': property['propertyType'] ??
          property['category'] ??
          'Apartment',
      'beds': property['beds'] ?? property['bedrooms'] ?? 0,
      'baths': property['baths'] ?? property['bathrooms'] ?? 0,
      'area': property['area'] ?? 0,
      'image': property['image'] ?? '',
    };
  }

  // Combine sample properties with properties published by owners.
  List<Map<String, dynamic>> get allProperties {
    final publishedProperties = PropertyStore.properties.map(
      (property) => normalizeProperty(property),
    );

    return [
      ...properties,
      ...publishedProperties,
    ];
  }

  List<Map<String, dynamic>> get filteredProperties {
    return allProperties.where((property) {
      final matchesCity = selectedCity == 'All Cities' ||
          property['location'].toString().toLowerCase() ==
              selectedCity.toLowerCase();

      final matchesType = selectedListingType == 'All' ||
          property['type'].toString().toLowerCase() ==
              selectedListingType.toLowerCase();

      final matchesCategory = selectedCategory == 0 ||
          property['category'].toString().toLowerCase() ==
              categories[selectedCategory].toLowerCase();

      final search = searchController.text.toLowerCase().trim();

      final matchesSearch =
          property['name'].toString().toLowerCase().contains(search) ||
          property['location'].toString().toLowerCase().contains(search);

      return matchesCity &&
          matchesType &&
          matchesCategory &&
          matchesSearch;
    }).toList();
  }

  // Open publish screen - Owners only.
  Future<void> openPublishProperty() async {
    if (!isOwner) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Only owners can publish properties.'),
        ),
      );
      return;
    }

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PublishPropertyScreen(),
      ),
    );

    if (!mounted) return;

    if (result != null) {
      setState(() {});
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Property published successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  String formatPrice(dynamic price) {
    return price.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => ',',
    );
  }

  bool isFavorite(Map<String, dynamic> property) {
    return favorites.any((item) {
      if (property['id'] != null && item['id'] != null) {
        return item['id'] == property['id'];
      }

      return item['name'] == property['name'] &&
          item['location'] == property['location'];
    });
  }

  void toggleFavorite(Map<String, dynamic> property) {
    setState(() {
      if (isFavorite(property)) {
        favorites.removeWhere((item) {
          if (property['id'] != null && item['id'] != null) {
            return item['id'] == property['id'];
          }

          return item['name'] == property['name'] &&
              item['location'] == property['location'];
        });
      } else {
        favorites.add(property);
      }
    });
  }

  void openProperty(Map<String, dynamic> property) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PropertyDetailsScreen(
          property: property,
          isFavorite: isFavorite(property),
          onToggleFavorite: () {
            toggleFavorite(property);
          },
        ),
      ),
    ).then((_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  Widget sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.bold,
        color: darkColor,
      ),
    );
  }

  Widget listingTypeButton(String type) {
    final selected = selectedListingType == type;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedListingType = type;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? primaryColor : Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              type,
              style: TextStyle(
                color: selected ? Colors.white : darkColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget propertyCard(Map<String, dynamic> property) {
    return GestureDetector(
      onTap: () => openProperty(property),
      child: Container(
        width: 255,
        margin: const EdgeInsets.only(right: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: Image.network(
                    property['image'].toString(),
                    width: double.infinity,
                    height: 155,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 155,
                        color: Colors.grey.shade200,
                        child: const Icon(Icons.home, size: 50),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: property['type'] == 'Rent'
                          ? primaryColor
                          : Colors.orange,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      property['type'].toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      onPressed: () => toggleFavorite(property),
                      icon: Icon(
                        isFavorite(property)
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    property['name'].toString(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: darkColor,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: primaryColor,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        property['location'].toString(),
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Text(
                        '${formatPrice(property['price'])} MAD',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: primaryColor,
                        ),
                      ),
                      const Spacer(),
                      if (property['type'] == 'Rent')
                        Text(
                          '/ month',
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 11,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget recentProperty(Map<String, dynamic> property) {
    return GestureDetector(
      onTap: () => openProperty(property),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(13),
              child: Image.network(
                property['image'].toString(),
                width: 105,
                height: 100,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 105,
                    height: 100,
                    color: Colors.grey.shade200,
                    child: const Icon(Icons.home, size: 35),
                  );
                },
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    property['name'].toString(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: darkColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    property['location'].toString(),
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${formatPrice(property['price'])} MAD',
                    style: TextStyle(
                      color: primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${property['beds']} Beds • ${property['baths']} Baths • ${property['area']} m²',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 15,
              color: Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }

  Widget emptyResults() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Icon(
            Icons.search_off,
            size: 45,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 12),
          Text(
            'No properties found',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: darkColor,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Try changing your search filters.',
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  Widget publishPropertyBanner() {
    return GestureDetector(
      onTap: openPublishProperty,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFF2878F0),
              Color(0xFF142B4A),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: primaryColor.withValues(alpha: 0.20),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(
                Icons.add_home_work_outlined,
                color: Colors.white,
                size: 32,
              ),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'List Your Property',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Publish your house, apartment or villa',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
              size: 17,
            ),
          ],
        ),
      ),
    );
  }

  Widget homeContent() {
    final results = filteredProperties;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 15, 20, 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'RENTAL PRO',
                      style: TextStyle(
                        color: primaryColor,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Find your dream home',
                      style: TextStyle(
                        color: darkColor,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(
                    Icons.notifications_none,
                    color: darkColor,
                    size: 25,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 22),

            if (isOwner) ...[
              publishPropertyBanner(),
              const SizedBox(height: 22),
            ],

            Text(
              'Choose your city',
              style: TextStyle(
                color: darkColor,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedCity,
                  isExpanded: true,
                  items: cities.map((city) {
                    return DropdownMenuItem(
                      value: city,
                      child: Text(city),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedCity = value;
                      });
                    }
                  },
                ),
              ),
            ),

            const SizedBox(height: 18),

            Row(
              children: [
                listingTypeButton('All'),
                const SizedBox(width: 10),
                listingTypeButton('Rent'),
                const SizedBox(width: 10),
                listingTypeButton('Sale'),
              ],
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: TextField(
                controller: searchController,
                onChanged: (value) => setState(() {}),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Search properties...',
                  icon: Icon(Icons.search, color: primaryColor),
                  suffixIcon: IconButton(
                    onPressed: () {
                      searchController.clear();
                      setState(() {});
                    },
                    icon: const Icon(Icons.close),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            sectionTitle('Property Type'),
            const SizedBox(height: 13),

            SizedBox(
              height: 42,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final selected = selectedCategory == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = index;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 9),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 17,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: selected ? primaryColor : Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Text(
                        categories[index],
                        style: TextStyle(
                          color: selected ? Colors.white : darkColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 27),

            sectionTitle('Featured Properties'),
            const SizedBox(height: 15),

            if (results.isEmpty)
              emptyResults()
            else
              SizedBox(
                height: 285,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: results.length,
                  itemBuilder: (context, index) {
                    return propertyCard(results[index]);
                  },
                ),
              ),

            const SizedBox(height: 28),

            sectionTitle('Recent Listings'),
            const SizedBox(height: 15),

            if (results.isEmpty)
              emptyResults()
            else
              ...results.map((property) => recentProperty(property)),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: selectedTab == 2
          ? FavoritesScreen(
              favorites: favorites,
              onRemove: toggleFavorite,
              onOpen: openProperty,
            )
          : selectedTab == 3
              ? ProfileScreen(
                  name: widget.name,
                  email: widget.email,
                  phone: widget.phone,
                  role: widget.role,
                  onLogout: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/',
                      (route) => false,
                    );
                  },
                )
              : homeContent(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedTab,
        onTap: (index) {
          setState(() {
            selectedTab = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
