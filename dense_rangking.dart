const List<int> input_scores = [100, 100, 50, 40, 40, 20, 10];
const List<int> gits_games = [5, 25, 50, 120];

List<int> denseRanking(List<int> scores, List<int> alice) {
  List<int> uniqueScores = scores.toSet().toList()
    ..sort((a, b) => b.compareTo(a));
  List<int> results = [];

  for (int score in alice) {
    int rank = 1;
    for (int uniqueScore in uniqueScores) {
      if (score < uniqueScore) {
        rank++;
      } else {
        break;
      }
    }
    results.add(rank);
  }

  return results;
}

void main() {
  print(denseRanking(input_scores, gits_games));
}
