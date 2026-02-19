import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/bikes_cubit.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/bike_card.dart';
import '../../../injection_container.dart' as di;
import 'bike_details_screen.dart';
import '../../bookings/presentation/my_bookings_screen.dart';
import '../../profile/presentation/profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<BikesCubit>()..loadBikes(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> {
  final _searchController = TextEditingController();
  final List<String> _brands = ['Yamaha', 'Suzuki', 'Honda'];
  String? _selectedBrand;

  void _onBrandSelected(String brand, bool selected) {
    setState(() {
      _selectedBrand = selected ? brand : null;
    });
    _loadBikes();
  }

  void _loadBikes() {
    context.read<BikesCubit>().loadBikes(
      search: _searchController.text,
      brand: _selectedBrand,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Location',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
            Row(
              children: [
                Text(
                  'Cox\'s Bazar',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.list_alt, color: AppColors.textPrimary),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const MyBookingsScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(
              Icons.person_outline,
              color: AppColors.textPrimary,
            ),
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const ProfileScreen()));
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search bikes...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  onSubmitted: (_) => _loadBikes(),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _brands.map((brand) {
                      final isSelected = _selectedBrand == brand;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: FilterChip(
                          label: Text(brand),
                          selected: isSelected,
                          onSelected: (selected) =>
                              _onBrandSelected(brand, selected),
                          backgroundColor: Colors.white,
                          selectedColor: AppColors.primary.withOpacity(0.2),
                          checkmarkColor: AppColors.primary,
                          labelStyle: TextStyle(
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.textPrimary,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color: isSelected
                                  ? AppColors.primary
                                  : Colors.grey.shade300,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: BlocBuilder<BikesCubit, BikesState>(
              builder: (context, state) {
                if (state is BikesLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is BikesError) {
                  return Center(child: Text(state.message));
                } else if (state is BikesLoaded) {
                  if (state.bikes.isEmpty) {
                    return const Center(child: Text('No bikes found'));
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: state.bikes.length,
                    itemBuilder: (context, index) {
                      final bike = state.bikes[index];
                      return BikeCard(
                        imageUrl: bike.imageUrl,
                        name: '${bike.brand} ${bike.model}',
                        price: bike.pricePerDay.toStringAsFixed(0),
                        location: bike.location,
                        isAvailable: bike.isAvailable,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => BikeDetailsScreen(bike: bike),
                            ),
                          );
                        },
                      );
                    },
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }
}
