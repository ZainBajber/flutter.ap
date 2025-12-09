import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage>
    with TickerProviderStateMixin {
  TextEditingController _searchController = TextEditingController();

  // العناصر الأصلية
  final List<String> allItems = [
    "بحث عن المستخدمين",
    "بحث عن الإعدادات",
    "بحث عن الرسائل",
    "بحث عن الإشعارات",
    "بحث عن الملفات",
    "بحث عن التقارير",
    "بحث عن الدعم الفني",
  ];

  // العناصر المعروضة
  List<String> displayedItems = [];

  // قائمة تحوي AnimationControllers لكل عنصر (لتفادي مشاكل الانميشن عند فلترة)
  List<AnimationController> _controllers = [];

  @override
  void initState() {
    super.initState();
    displayedItems = List.from(allItems);
    _initAnimations();

    _searchController.addListener(() {
      filterItems();
    });
  }

  void _initAnimations() {
    _disposeControllers();
    _controllers = displayedItems.map((e) {
      final controller = AnimationController(
        vsync: this,
        duration: Duration(milliseconds: 600),
      );
      controller.forward();
      return controller;
    }).toList();
  }

  void _disposeControllers() {
    for (var c in _controllers) {
      c.dispose();
    }
    _controllers = [];
  }

  void filterItems() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      displayedItems = allItems
          .where((item) => item.toLowerCase().contains(query))
          .toList();
      _initAnimations(); // إعادة إنشاء الانميشنات للعناصر الجديدة
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _disposeControllers();
    super.dispose();
  }

  Widget buildAnimatedCard(String item, int index) {
    final controller = _controllers[index];

    final slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOut));

    final fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeIn));

    return FadeTransition(
      opacity: fadeAnimation,
      child: SlideTransition(
        position: slideAnimation,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 15),
          child: InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(12),
            child: Ink(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: ListTile(
                leading: Icon(Icons.search, color: Colors.blueGrey[700]),
                title: Text(
                  item,
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.blueGrey[800],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.blueGrey[400],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: "ابحث هنا...",
                  prefixIcon: Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding:
                  EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Expanded(
              child: displayedItems.isEmpty
                  ? Center(
                child: Text(
                  "لا توجد نتائج",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.blueGrey[400],
                  ),
                ),
              )
                  : ListView.builder(
                padding: EdgeInsets.only(top: 5, bottom: 15),
                itemCount: displayedItems.length,
                itemBuilder: (context, index) {
                  return buildAnimatedCard(displayedItems[index], index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
