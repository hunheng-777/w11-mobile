import 'package:flutter/material.dart';
 
import '../data/repositories/scores_repository.dart';
import '../data/services/auth_service.dart';
import '../model/score.dart';

class ScoresScreen extends StatefulWidget {
  const ScoresScreen({super.key, required this.onLogout});
  final VoidCallback onLogout;
  @override
  State<ScoresScreen> createState() => _ScoresScreenState();
}

class _ScoresScreenState extends State<ScoresScreen> {
  List<Score>? scores;
  String? error;

  @override
  void initState() {
    super.initState();
 
    fetchSCores();
  }

  void fetchSCores() async {
 try {
    // Ask the ScoresRepository instance to fetch the scores 
    final result = await ScoresRepository.instance.getScores();

    setState(() {
      scores = result;
      error = null;
    });

  } catch (e) {

    // Failure: update error and refresh UI
    setState(() {
      error = e.toString();
      scores = null;
    });

  }
}
  

  String? get userName {
   
    // Ask the AuthenticationService instance the current user nale (if any)
    return AuthenticationService.instance.session?.user.name;

    
  }

  Widget get content {

    // If scores list => dispaly the list using the ScoreTile
    if (scores != null) {
      return ListView.builder(
        itemCount: scores!.length,

        itemBuilder: (context, index) {
          return ScoreTile(score: scores![index]);
        },
      );
    }
    // if error, dispaly the erro in red, centered
    if (error != null) {
      return Center(
        child: Text(
          error!,

          style: const TextStyle(color: Colors.red, fontSize: 18),
        ),
      );
    }
    // otherwise, we disaply the  CircularProgressIndicator 
    return CircularProgressIndicator();
  }

  String get welcomeLabel => "Welcome ${userName != null ? userName! : ""} !";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(welcomeLabel)),
      body: Center(
        child: Padding(padding: const EdgeInsets.all(20.0), child: IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              widget.onLogout();
            },
          ),
        ),
      ),
    );
  }
}

class ScoreTile extends StatelessWidget {
  const ScoreTile({super.key, required this.score});

  final Score score;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(title: Text(score.title)),
    );
  }
}
