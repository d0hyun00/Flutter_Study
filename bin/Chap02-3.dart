// import 'dart:convert';
//
// void main() {
//   var jsonString = '''
//     [
//       {"score": 40},
//       {"score": 80}
//     ]
//   ''';
//
//   var scores = jsonDecode(jsonString);  // jsonDecode() 함수는 서버에서 가져온 JSON 데이터 사용 가능
//   print(scores is List);
//   var firstScore = scores[0];
//   print(firstScore is Map);
//   print(firstScore['score'] == 40);
//
// }

// import 'dart:convert';
//
// var scores = [
//   {'score': 40},
//   {'score': 40},
//   {'score': 40, 'overtime': true, 'special_guest': null}
// ];
//
// void main(){
//   var jsonText = jsonEncode(scores);
//
//   print(jsonText);
// }

import 'dart:async';

Future<int> sumStream(Stream<int> stream) async {
  var sum = 0;

  await for (var value in stream) {
    print('sumStream: $value');
    sum += value;
  }

  return sum;
}

Stream<int> countStream(int to) async* {
  for(int i = 1; i <= to; i++){
    print('countStream : $i');

    yield i;
  }
}

main() async {
  var stream = countStream(10);
  var sum = await sumStream(stream);

  print(sum);
}
