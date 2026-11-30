/*String greet (String name, int age){
  return 'Hi $name, age $age';
}*/

String greet({
  required String name, int age = 18,
  })=>'Hi $name, age $age';

void main(){
  //print(greet('PP', 21));
  //print(greet('Pote', 20));
  print(greet(age:21, name: 'PP'));
}