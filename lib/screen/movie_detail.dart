import 'package:flutter/material.dart';
import 'package:latkuis_123230191/models/movie_model.dart';
import 'package:url_launcher/url_launcher.dart';


class MovieDetail extends StatefulWidget {
  final MovieModel movieModel;
  

  const MovieDetail({super.key, required this.movieModel});

  @override
  State<MovieDetail> createState() => _MovieDetailState();
}

class _MovieDetailState extends State<MovieDetail> {
  bool isAdded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Movie Details")),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              widget.movieModel.imgUrl,
              width: double.infinity,
              height: 450,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Title
                  Text(
                    "${widget.movieModel.title} (${widget.movieModel.year})",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                  Text("⭐  ${widget.movieModel.rating}"),

                          const SizedBox(height: 5),

                  Text("Genre: ${widget.movieModel.genre} ",

                    style: const TextStyle(
                      fontWeight: FontWeight.bold
                    ),
                  ),

                  Text("${widget.movieModel.synopsis} ",

                    style: const TextStyle(
                      ),
                  ),

                  InkWell(
                    onTap: () => launchUrl(Uri.parse(widget.movieModel.movieUrl)),
                    child: Text(
                      widget.movieModel.movieUrl,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          isAdded = !isAdded;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isAdded ? Colors.blue : Colors.white,
                        foregroundColor: isAdded ? Colors.white : Colors.black,
                        elevation: 0,
                        side: BorderSide(
                          color: isAdded ? Colors.blue : Colors.grey,
                          width: 1.5,
                        ),
                      ),
                      child: Text(
                        isAdded ? 'Ditambahkan ke Daftar' : 'Tambahkan ke Daftar',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

          

