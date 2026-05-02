import 'question.dart';

class QuizBrain {
  final List<Question> _questions = const [
    Question('Loai chim canh cut khong the bay nhung co the boi rat nhanh.', true),
    Question('Mat troi la mot hanh tinh trong he mat troi.', false),
    Question('Con nguoi co 206 xuong khi truong thanh.', true),
    Question('Nuoc soi o 100 do C trong dieu kien ap suat tieu chuan.', true),
    Question('Ca heo la mot loai ca.', false),
    Question('Flutter duoc dung de xay dung ung dung da nen tang.', true),
    Question('Trai dat co hai mat trang tu nhien.', false),
  ];

  int _questionIndex = 0;

  String get questionText => _questions[_questionIndex].text;

  bool get questionAnswer => _questions[_questionIndex].answer;

  int get questionNumber => _questionIndex + 1;

  int get questionCount => _questions.length;

  bool get isFinished => _questionIndex >= _questions.length - 1;

  void nextQuestion() {
    if (!isFinished) {
      _questionIndex++;
    }
  }

  void reset() {
    _questionIndex = 0;
  }
}
