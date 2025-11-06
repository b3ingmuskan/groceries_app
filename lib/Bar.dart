import 'package:flutter/material.dart';

class SearchButtonPage extends StatefulWidget {
  @override
  _SearchButtonPageState createState() => _SearchButtonPageState();
}

class _SearchButtonPageState extends State<SearchButtonPage> {
  bool _showSearchBar = false;
  TextEditingController _searchController = TextEditingController();
  FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _showSearchBar
          ? AppBar(
              backgroundColor: Colors.teal,
              titleSpacing: 0,
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  setState(() {
                    _showSearchBar = false;
                    _searchController.clear();
                    _focusNode.unfocus();
                  });
                },
              ),
              title: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: _focusNode.hasFocus
                          ? Colors.blue
                          : Colors.transparent,
                      width: 3.3,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: TextField(
                    controller: _searchController,
                    focusNode: _focusNode,
                    cursorColor: Colors.purple,
                    decoration: InputDecoration(
                      hintText: "Search",
                      border: InputBorder.none,
                      prefixIcon: Icon(Icons.search, color: Colors.black),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.clear, color: Colors.black),
                        onPressed: () {
                          _searchController.clear();
                        },
                      ),
                      contentPadding: EdgeInsets.symmetric(vertical: 8),
                    ),
                    style: TextStyle(
                      color: Colors.black, // text ka color
                      fontSize: 20, // text ka size
                      fontWeight: FontWeight.bold, // bold text
                      fontStyle: FontStyle.italic, // italic text (optional)
                    ),
                  ),
                ),
              ),
            )
          : null,
      body: Center(
        child: !_showSearchBar
            ? ElevatedButton(
                onPressed: () {
                  setState(() {
                    _showSearchBar = true;
                  });
                },
                child: Text("Search"),
              )
            : Text('WELCOME HERE', style: TextStyle(color: Colors.pink)),
      ),
    );
  }
}
