class Assignment1 {
  static void reverseString(String text) {
    String reversed = '';
    for (int i = text.length - 1; i >= 0; i--) {
      reversed += text[i];
    }
    print(reversed);
  }

  static void rockPaperScissors(String player1, String player2) {
    if (player1 == player2) {
      print('It\'s a tie!');
    } else if ((player1 == 'rock' && player2 == 'scissors') ||
        (player1 == 'scissors' && player2 == 'paper') ||
        (player1 == 'paper' && player2 == 'rock')) {
      print('Player 1 wins!');
    } else {
      print('Player 2 wins!');
    }
  }
}
