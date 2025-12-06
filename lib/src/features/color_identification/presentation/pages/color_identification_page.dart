import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';

/// Modèle pour les informations de couleur
class ColorInfo {
  final String name;
  final Color normalColor;
  final Color protanopiaColor;
  final Color deuteranopiaColor;
  final Color tritanopiaColor;
  final String rgb;

  ColorInfo({
    required this.name,
    required this.normalColor,
    required this.protanopiaColor,
    required this.deuteranopiaColor,
    required this.tritanopiaColor,
    required this.rgb,
  });
}

/// Page d'identification des couleurs avec comparaison vision normale vs daltonienne
class ColorIdentificationPage extends StatefulWidget {
  const ColorIdentificationPage({super.key});

  @override
  State<ColorIdentificationPage> createState() => _ColorIdentificationPageState();
}

class _ColorIdentificationPageState extends State<ColorIdentificationPage> {
  final TextEditingController _searchController = TextEditingController();
  List<ColorInfo> _filteredColors = [];
  List<ColorInfo> _allColors = [];
  String _colorblindnessType = 'Protanopie'; // À récupérer depuis les préférences

  @override
  void initState() {
    super.initState();
    _initializeColors();
    _filteredColors = _allColors;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _initializeColors() {
    _allColors = [
      ColorInfo(
        name: 'Rouge',
        normalColor: const Color(0xFFFF0000),
        protanopiaColor: const Color(0xFF9E9E00),
        deuteranopiaColor: const Color(0xFF9E9E00),
        tritanopiaColor: const Color(0xFFFF0054),
        rgb: 'RGB(255, 0, 0)',
      ),
      ColorInfo(
        name: 'Vert',
        normalColor: const Color(0xFF00FF00),
        protanopiaColor: const Color(0xFFE6E600),
        deuteranopiaColor: const Color(0xFFE6B800),
        tritanopiaColor: const Color(0xFF00FFCC),
        rgb: 'RGB(0, 255, 0)',
      ),
      ColorInfo(
        name: 'Bleu',
        normalColor: const Color(0xFF0000FF),
        protanopiaColor: const Color(0xFF0066FF),
        deuteranopiaColor: const Color(0xFF0052CC),
        tritanopiaColor: const Color(0xFF00FFCC),
        rgb: 'RGB(0, 0, 255)',
      ),
      ColorInfo(
        name: 'Jaune',
        normalColor: const Color(0xFFFFFF00),
        protanopiaColor: const Color(0xFFFFE600),
        deuteranopiaColor: const Color(0xFFFFDB00),
        tritanopiaColor: const Color(0xFFFFB3CC),
        rgb: 'RGB(255, 255, 0)',
      ),
      ColorInfo(
        name: 'Orange',
        normalColor: const Color(0xFFFF8800),
        protanopiaColor: const Color(0xFFE6B800),
        deuteranopiaColor: const Color(0xFFE6A300),
        tritanopiaColor: const Color(0xFFFF99B3),
        rgb: 'RGB(255, 136, 0)',
      ),
      ColorInfo(
        name: 'Violet',
        normalColor: const Color(0xFF9900FF),
        protanopiaColor: const Color(0xFF5C66FF),
        deuteranopiaColor: const Color(0xFF4D52CC),
        tritanopiaColor: const Color(0xFFFF0099),
        rgb: 'RGB(153, 0, 255)',
      ),
      ColorInfo(
        name: 'Rose',
        normalColor: const Color(0xFFFF66B3),
        protanopiaColor: const Color(0xFFC299B3),
        deuteranopiaColor: const Color(0xFFB38FA3),
        tritanopiaColor: const Color(0xFFFF99CC),
        rgb: 'RGB(255, 102, 179)',
      ),
      ColorInfo(
        name: 'Marron',
        normalColor: const Color(0xFF663300),
        protanopiaColor: const Color(0xFF4D4D00),
        deuteranopiaColor: const Color(0xFF4D4700),
        tritanopiaColor: const Color(0xFF664D5C),
        rgb: 'RGB(102, 51, 0)',
      ),
      ColorInfo(
        name: 'Cyan',
        normalColor: const Color(0xFF00FFFF),
        protanopiaColor: const Color(0xFF99FFFF),
        deuteranopiaColor: const Color(0xFF99F5FF),
        tritanopiaColor: const Color(0xFF99FFCC),
        rgb: 'RGB(0, 255, 255)',
      ),
      ColorInfo(
        name: 'Magenta',
        normalColor: const Color(0xFFFF00FF),
        protanopiaColor: const Color(0xFF9966FF),
        deuteranopiaColor: const Color(0xFF8552CC),
        tritanopiaColor: const Color(0xFFFF0099),
        rgb: 'RGB(255, 0, 255)',
      ),
    ];
  }

  void _searchColor(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredColors = _allColors;
      } else {
        _filteredColors = _allColors
            .where((color) =>
                color.name.toLowerCase().contains(query.toLowerCase()) ||
                color.rgb.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  Color _getColorblindColor(ColorInfo colorInfo) {
    switch (_colorblindnessType) {
      case 'Protanopie':
        return colorInfo.protanopiaColor;
      case 'Deutéranopie':
        return colorInfo.deuteranopiaColor;
      case 'Tritanopie':
        return colorInfo.tritanopiaColor;
      default:
        return colorInfo.normalColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Identifier les couleurs',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          // Zone de recherche
          Container(
            padding: const EdgeInsets.all(16),
            color: AppColors.primaryDark,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Type de daltonisme : $_colorblindnessType',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _searchController,
                  onChanged: _searchColor,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Rechercher une couleur ou RGB...',
                    hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                    prefixIcon: Icon(Icons.search, color: Colors.white.withOpacity(0.7)),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: Icon(Icons.clear, color: Colors.white.withOpacity(0.7)),
                            onPressed: () {
                              _searchController.clear();
                              _searchColor('');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: AppColors.secondaryBlue.withOpacity(0.3),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  ),
                ),
              ],
            ),
          ),

          // En-têtes de colonnes
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: AppColors.secondaryBlue.withOpacity(0.2),
            child: Row(
              children: [
                const Expanded(
                  flex: 2,
                  child: Text(
                    'Couleur',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'Vision\nnormale',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'Vision\ndaltonienne',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Liste des couleurs
          Expanded(
            child: _filteredColors.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: Colors.white.withOpacity(0.3),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Aucune couleur trouvée',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredColors.length,
                    itemBuilder: (context, index) {
                      final colorInfo = _filteredColors[index];
                      final colorblindColor = _getColorblindColor(colorInfo);

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            // Nom et RGB
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    colorInfo.name,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primaryDark,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    colorInfo.rgb,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Vision normale
                            Expanded(
                              flex: 1,
                              child: Center(
                                child: Container(
                                  width: 50,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: colorInfo.normalColor,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.grey[300]!,
                                      width: 2,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // Vision daltonienne
                            Expanded(
                              flex: 1,
                              child: Center(
                                child: Container(
                                  width: 50,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    color: colorblindColor,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.grey[300]!,
                                      width: 2,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
