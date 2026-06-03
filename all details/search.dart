import 'package:flutter/material.dart';
import 'package:foodies/controller/buttons.dart';



  final List<String> anchorItems = [
    'KFC',
    'Ammikkal',
    'Anjappar Chetinadu',
    'Real Arabian',
    'Zaitoon'
  ];

  List<String> filteredItems = [];
  TextEditingController searchController = TextEditingController();


class search extends StatefulWidget {
  const search({super.key});
  

  @override
  State<search> createState() => _searchState();

}


class _searchState extends State<search> {

 void _search(String query) {
    setState(() {
      filteredItems = anchorItems
          .where((item) => item.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  void initState() {
    super.initState();
    filteredItems = anchorItems;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(204, 193, 192, 100),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
               Row(
                  children: [
                   back('/start'),
                   SizedBox(width:100,),
                   Text("Search",style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),), 
                  ],
                  ),
                  SizedBox(height: 50,),
               TextField(
                controller: searchController,
                onChanged: _search,
                decoration: InputDecoration(
                  hintText: 'Enter the Hotel Name...',
                  prefixIcon: const Icon(Icons.search,size:28 ,fontWeight: FontWeight.bold,color: Colors.black,),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: filteredItems.length,
                  itemBuilder: (context, index) {
                    final item = filteredItems[index];
                    return ListTile(
                      title: Text(item,style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Selected: $item')),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  }

