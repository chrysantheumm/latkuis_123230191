import 'package:flutter/material.dart';
import 'package:latkuis_123230191/models/movie_model.dart';
import 'package:latkuis_123230191/screen/login.dart';
import 'package:latkuis_123230191/screen/movie_detail.dart';

class MovieListPage extends StatefulWidget {

  final String username;

  const MovieListPage({super.key, required this.username});

  @override
  State<MovieListPage> createState() => _MovieListState();
}

class _MovieListState extends State<MovieListPage> {
   
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, 

        leading: IconButton(
                icon: const Icon(Icons.logout),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Loginpage(),
                    ),
                  );
                },
                
        ),
        title: Text("Welcome, ${widget.username}!"),
      ),

      body: ListView.builder(
        itemCount: movieList.length,
        itemBuilder: (context, index) {

          final moviemodel = movieList[index];

          return Card(
            margin: const EdgeInsets.all(10),

            child: InkWell(
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MovieDetail(movieModel: moviemodel),
                  ),
                );
              },

              child: Padding(
                padding: const EdgeInsets.all(10),

                child: Row(
                  children: [

                    /// Poster
                    Image.network(
                      moviemodel.imgUrl,
                      width: 80,
                      height: 100,
                      fit: BoxFit.cover,
                    ),

                    const SizedBox(width: 12),

                    /// Info Film
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            "${moviemodel.title} (${moviemodel.year})",
                            style: const TextStyle(
                                fontWeight: FontWeight.bold
                            ),
                          ),

                          Text("Genre: ${moviemodel.genre} ",

                            style: const TextStyle(
                              fontWeight: FontWeight.bold
                              ),
                          ),

                          Text("${moviemodel.synopsis} ",

                            style: const TextStyle(
                              ),
                          ),

                          Text("⭐  ${moviemodel.rating}"),

                          const SizedBox(height: 5),

                          Row(
                            children: [
                              const SizedBox(width: 4),
                               ElevatedButton(onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => MovieDetail(movieModel: moviemodel),
                                  ),
                                );
                              }, child: Text("Lihat"))
                            ],
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }



  Widget buttonLike() {
    return Column(
      children: [ElevatedButton(
        
        onPressed: () {
          setState(() {
            
          });
        },
        child: const Text("Liked"),
      )],
    );
  }
}