import 'package:flutter/material.dart';
import '../../services/provider_service.dart';
import '../../models/provider_model.dart';
import '../../widgets/provider_card.dart';
import 'provider_detail_screen.dart';

class CategoriesScreen extends StatefulWidget {
  static const routeName = '/categories';

  final String category;

  const CategoriesScreen({super.key, required this.category});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final ProviderService _service = ProviderService();

  List<ProviderModel> providers = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  // 🔥 FIXED LOADING LOGIC
  void loadData() async {
    List<ProviderModel> data;

    if (widget.category == "All") {
      data = await _service.loadAllProviders(); // ✅ FIX
    } else {
      data = await _service.loadByCategory(widget.category);
    }

    if (!mounted) return;

    setState(() {
      providers = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F5F2),

      appBar: AppBar(title: Text(widget.category), centerTitle: true),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : providers.isEmpty
          ? const Center(
              child: Text(
                "No providers found 😔",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: providers.length,
              itemBuilder: (context, index) {
                final provider = providers[index];

                return ProviderCard(
                  provider: provider,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProviderDetailScreen(
                          providerId: provider.id, // ✅ MUST ADD THIS
                          name: provider.fullName,
                          category: provider.serviceCategory,
                          price: provider.priceRange,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
