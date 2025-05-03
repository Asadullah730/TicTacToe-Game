import 'package:get/get.dart';

class TicTacToeController extends GetxController {
  RxList<String> board = List.generate(9, (index) => "").obs;
  RxString currentPlayer = "X".obs;
  RxString winner = "".obs;
  RxBool gameOver = false.obs;

  void resetGame() {
    board.value = List.generate(9, (index) => "");
    currentPlayer.value = "X";
    winner.value = "";
    gameOver.value = false;
  }

  void makeMove(int index) {
    if (board[index] == "" && !gameOver.value) {
      board[index] = currentPlayer.value;
      board.refresh();
      if (checkWinner()) {
        winner.value = "${currentPlayer.value} wins!";
        gameOver.value = true;
      } else if (!board.contains("")) {
        winner.value = "It's a Draw!";
        gameOver.value = true;
      } else {
        currentPlayer.value = currentPlayer.value == "X" ? "O" : "X";
      }
    }
  }

  bool checkWinner() {
    List<List<int>> winPositions = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8], // rows
      [0, 3, 6], [1, 4, 7], [2, 5, 8], // cols
      [0, 4, 8], [2, 4, 6], // diagonals
    ];

    for (var pos in winPositions) {
      if (board[pos[0]] != "" &&
          board[pos[0]] == board[pos[1]] &&
          board[pos[1]] == board[pos[2]]) {
        return true;
      }
    }
    return false;
  }
}
