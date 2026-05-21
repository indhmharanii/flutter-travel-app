import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TravelApp(),
    );
  }
}

class TravelApp extends StatelessWidget {

  final List tempat = [
    "Pantai Bira",
    "Gunung Bawakaraeng",
    "Air Terjun Takapala",
    "Pulau Samalona",
    "Pantai Akarena",
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: Text("Travel App"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),

      body: SingleChildScrollView(

        child: Padding(
          padding: EdgeInsets.all(16),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              // Banner
              Container(
                height: 200,
                width: double.infinity,

                decoration: BoxDecoration(

                  borderRadius:
                  BorderRadius.circular(20),

                  image: DecorationImage(

                    image: NetworkImage(
                      "https://images.unsplash.com/photo-1507525428034-b723cf961d3e",
                    ),

                    fit: BoxFit.cover,
                  ),
                ),

                child: Padding(
                  padding: EdgeInsets.all(20),

                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.end,

                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Text(
                        "Explore Nature",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      Text(
                        "Temukan tempat wisata favorit",

                        style:
                        TextStyle(
                          color: Colors.white,
                        ),
                      ),

                    ],
                  ),
                ),
              ),

              SizedBox(height:20),

              // Kategori
              Row(

                mainAxisAlignment:
                MainAxisAlignment.spaceAround,

                children: [

                  Chip(
                    label:
                    Text("Pantai"),
                  ),

                  Chip(
                    label:
                    Text("Gunung"),
                  ),

                  Chip(
                    label:
                    Text("Pulau"),
                  ),

                ],
              ),

              SizedBox(height:25),

              Text(
                "Rekomendasi Tempat",

                style: TextStyle(
                  fontSize:22,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              SizedBox(height:10),

              // ListView
              ListView.builder(

                shrinkWrap: true,

                physics:
                NeverScrollableScrollPhysics(),

                itemCount:
                tempat.length,

                itemBuilder:
                    (context,index){

                  return Card(

                    shape:
                    RoundedRectangleBorder(

                      borderRadius:
                      BorderRadius.circular(15),

                    ),

                    child: ListTile(

                      leading:

                      Icon(
                        Icons.location_on,
                        color:
                        Colors.teal,
                      ),

                      title:
                      Text(
                        tempat[index],
                      ),

                      subtitle:
                      Text(
                        "Destinasi wisata populer",
                      ),

                      trailing:
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 18,
                      ),

                    ),
                  );

                },
              ),

            ],
          ),
        ),
      ),

    );
  }
}