
main() {
  print("Hello Dart");

  var name = '철수';
  print(name);
  print(name.runtimeType);

  var age = 20;
  print(age);
  print(age.runtimeType);

  print("="* 20);

  String address = '우리집';
  print(address);

  address = '모두의 집';
  print(address);

  String? email;
  print(email);

  email = "a@a.com";
  print(email);

  email  = null;
  print(email);


  //final 재할당 불가
  final String phone = "010-2269";
  print(phone);
  // phone = "010";
}