// import 'package:flutter/material.dart';
// import '../../../data/models/ambience_model.dart';
// import '../../../data/repositories/ambience_repository.dart';
// import 'details_screen.dart';
// import '../journal/history_screen.dart';
// import '../../shared/widgets/mini_player.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   final AmbienceRepository repository = AmbienceRepository();

//   List<Ambience> ambiences = [];
//   List<Ambience> filtered = [];

//   String selectedTag = "All";
//   String searchQuery = "";

//   @override
//   void initState() {
//     super.initState();
//     loadData();
//   }

//   void loadData() async {
//     final data = await repository.loadAmbiences();
//     setState(() {
//       ambiences = data;
//       filtered = data;
//     });
//   }

//   void filterData() {
//     setState(() {
//       filtered = ambiences.where((a) {
//         final matchSearch = a.title.toLowerCase().contains(
//           searchQuery.toLowerCase(),
//         );

//         final matchTag = selectedTag == "All" || a.tag == selectedTag;

//         return matchSearch && matchTag;
//       }).toList();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Ambiences"),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.history),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => const HistoryScreen()),
//               );
//             },
//           ),
//         ],
//       ),
//     body: Stack(
//   children: [
//     Column(
//       children: [
//         // 🔍 Search Bar
//         Padding(
//           padding: const EdgeInsets.all(10),
//           child: TextField(
//             decoration: InputDecoration(
//               hintText: "Search ambience...",
//               prefixIcon: const Icon(Icons.search),
//             ),
//             onChanged: (value) {
//               searchQuery = value;
//               filterData();
//             },
//           ),
//         ),

//         // 🏷️ Filter Chips
//         SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: Row(
//             children: ["All", "Focus", "Calm", "Sleep", "Reset"]
//                 .map(
//                   (tag) => Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 5),
//                     child: ChoiceChip(
//                       label: Text(tag),
//                       selected: selectedTag == tag,
//                       selectedColor: Colors.green,
//                       backgroundColor: Colors.white,
//                       labelStyle: TextStyle(
//                         color: selectedTag == tag
//                             ? Colors.white
//                             : Colors.black,
//                       ),
//                       onSelected: (_) {
//                         selectedTag = tag;
//                         filterData();
//                       },
//                     ),
//                   ),
//                 )
//                 .toList(),
//           ),
//         ),

//         const SizedBox(height: 10),

//         // 📋 List
//         Expanded(
//           child: Padding(
//             padding: const EdgeInsets.only(bottom: 80), // 🔥 IMPORTANT
//             child: filtered.isEmpty
//                 ? const Center(child: Text("No ambiences found"))
//                 : ListView.builder(
//                     itemCount: filtered.length,
//                     itemBuilder: (context, index) {
//                       final item = filtered[index];

//                       return GestureDetector(
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) => DetailsScreen(ambience: item),
//                             ),
//                           );
//                         },
//                         child: Padding(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 12,
//                             vertical: 6,
//                           ),
//                           child: AnimatedContainer(
//                             duration: const Duration(milliseconds: 300),
//                             child: Container(
//                               padding: const EdgeInsets.all(16),
//                               decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 borderRadius: BorderRadius.circular(16),
//                               ),
//                               child: Text(item.title),
//                             ),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//           ),
//         ),
//       ],
//     ),


//     const Align(
//       alignment: Alignment.bottomCenter,
//       child: MiniPlayer(),
//     ),
//   ],
// ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import '../../../data/models/ambience_model.dart';
import '../../../data/repositories/ambience_repository.dart';
import 'details_screen.dart';
import '../journal/history_screen.dart';
import '../../shared/widgets/mini_player.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AmbienceRepository repository = AmbienceRepository();

  List<Ambience> ambiences = [];
  List<Ambience> filtered = [];

  String selectedTag = "All";
  String searchQuery = "";

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    final data = await repository.loadAmbiences();
    setState(() {
      ambiences = data;
      filtered = data;
    });
  }

  void filterData() {
    setState(() {
      filtered = ambiences.where((a) {
        final matchSearch = a.title.toLowerCase().contains(
          searchQuery.toLowerCase(),
        );

        final matchTag = selectedTag == "All" || a.tag == selectedTag;

        return matchSearch && matchTag;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ambiences"),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              );
            },
          ),
        ],
      ),

      // 🔥 STACK FOR MINI PLAYER
      body: Stack(
        children: [
          Column(
            children: [
              // 🔍 Search Bar
              Padding(
                padding: const EdgeInsets.all(10),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search ambience...",
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onChanged: (value) {
                    searchQuery = value;
                    filterData();
                  },
                ),
              ),

              // 🏷️ Filter Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: ["All", "Focus", "Calm", "Sleep", "Reset"]
                      .map(
                        (tag) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: ChoiceChip(
                            label: Text(tag),
                            selected: selectedTag == tag,
                            selectedColor: Colors.green,
                            backgroundColor: Colors.white,
                            labelStyle: TextStyle(
                              color: selectedTag == tag
                                  ? Colors.white
                                  : Colors.black,
                            ),
                            onSelected: (_) {
                              selectedTag = tag;
                              filterData();
                            },
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),

              const SizedBox(height: 10),

              // 📋 List
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(
                      bottom: 80), // 🔥 IMPORTANT for mini player
                  child: filtered.isEmpty
                      ? const Center(child: Text("No ambiences found"))
                      : ListView.builder(
                          itemCount: filtered.length,
                          itemBuilder: (context, index) {
                            final item = filtered[index];

                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        DetailsScreen(ambience: item),
                                  ),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                child: AnimatedContainer(
                                  duration:
                                      const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                  child: Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadius.circular(16),
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          height: 60,
                                          width: 60,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            color: Colors.green.shade100,
                                          ),
                                          child: const Icon(
                                            Icons.spa,
                                            color: Colors.green,
                                          ),
                                        ),

                                        const SizedBox(width: 15),

                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                item.title,
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight:
                                                      FontWeight.w600,
                                                ),
                                              ),
                                              const SizedBox(height: 5),
                                              Text(
                                                "${item.tag} • ${item.duration ~/ 60} min",
                                                style: TextStyle(
                                                  color: Colors.grey[600],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                        const Icon(Icons.arrow_forward_ios,
                                            size: 16),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ),
            ],
          ),

          // 🔥 MINI PLAYER (ONLY ADDITION)
          const Align(
            alignment: Alignment.bottomCenter,
            child: MiniPlayer(),
          ),
        ],
      ),
    );
  }
}