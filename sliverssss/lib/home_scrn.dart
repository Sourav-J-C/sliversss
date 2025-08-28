import 'package:flutter/material.dart';

class HomeScrn extends StatelessWidget {
  const HomeScrn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            // floating: true,
            title: Text("My Slivers"),
            titleTextStyle: TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: 30,
            ),
            expandedHeight: 200,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                fit: BoxFit.cover,
                "https://cdn.pixabay.com/photo/2015/04/23/22/00/new-year-background-736885_1280.jpg",
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(height: 500, color: Colors.yellow),
          ),
          SliverToBoxAdapter(child: Container(height: 500, color: Colors.red)),
          SliverAppBar(
            primary: false,
            pinned: true,
            title: Text("My Slivers"),
            titleTextStyle: TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: 30,
            ),
          ),
          SliverToBoxAdapter(
            child: Container(height: 500, color: Colors.yellow),
          ),
          SliverList.builder(
            itemCount: 20,
            itemBuilder: (context, index) =>
                ListTile(title: Text(index.toString())),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 100,
              child: CustomScrollView(
                scrollDirection: Axis.horizontal,
                slivers: [
                  SliverList.separated(
                    itemCount: 10,
                    itemBuilder: (context, index) => Container(
                      height: 100,
                      width: 100,
                      color: Colors.green,
                    ),
                    separatorBuilder: (context, index) => SizedBox(width: 10),
                  ),
                  SliverGrid.builder(
                    itemCount: 10,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      crossAxisCount: 2,
                    ),
                    itemBuilder: (context, index) =>
                        Container(color: Colors.red),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(child: Text("Sliver Grid")),
          SliverGrid.builder(
            itemCount: 10,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              crossAxisCount: 2,
            ),
            itemBuilder: (context, index) => Container(color: Colors.red),
          ),
        ],
      ),
    );
  }
}
