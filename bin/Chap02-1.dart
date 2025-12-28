
// ex 1


// printInteger(int aNumber){
//   print('The number is $aNumber.');
// }
//
// main(){
//   var number = 42;
//   printInteger(number);
// }

int? couldReturnNullButDoesnt() => -3;

void main() {
  int? couldBeNullButIsnt = -1;
  // List<int>? listThatCouldHoldNulls = [2, null, 4];   // List의 int에 null 포함 기능
  List<int?> listThatCouldHoldNulls = [2, null, 4];   // List의 int에 null 포함 기능
  List<int>? nullsList;                                 // List 자체가 null일 수 있음.
  int a = couldBeNullButIsnt;                           // null을 넣으면 오류
  // int b = listThatCouldHoldNulls.first;              // int b는 ?가 없으므로 오류
  int b = listThatCouldHoldNulls[1]!;                // null이 아님을 직접 표시
  // int c = couldReturnNullButDoesnt().abs();          // null일 수도 있으므로 abs()에서 오류
  int c = couldReturnNullButDoesnt()!.abs();            // null이 아님을 직접 표시

  print('a is $a.');
  print('b is $b.');
  print('c is $c.');

}