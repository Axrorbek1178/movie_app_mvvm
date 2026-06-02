import 'package:flutter/material.dart';
import 'package:movie_app/core/app_response.dart';
import 'package:movie_app/view/movie_detail_page.dart';
import 'package:movie_app/view_model/main_viewmodel.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    Provider.of<MainViewModel>(context, listen: false).fetchPopular();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Movie App')),
      body: Consumer<MainViewModel>(
        builder: (BuildContext context, data, child) {
          if (data.apiResponse.status == Status.LOADING) {
            return const CircularProgressIndicator.adaptive();
          }
          if (data.apiResponse.status == Status.COMPLETED) {
            return ListView.builder(
              itemCount: data.movies.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            MovieDetailPage(movie: data.movies[index]),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ListTile(
                      leading: Image.network(
                        'https://image.tmdb.org/t/p/w500${data.movies[index].posterPath!}',
                        width: 50,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                      title: Text(
                        data.movies[index].title!,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          }
          if (data.apiResponse.status == Status.ERROR) {
            return Center(
              child: Text(
                data.apiResponse.message!,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            );
          }
          if (data.apiResponse.status == Status.INITIAL) {
            return Center(child: const Text('Initial State'));
          }
          return Container();
        },
      ),
    );
  }
}
