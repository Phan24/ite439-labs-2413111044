void main(){
  final item = [
    {'name': 'Mouse','price':500},
    {'name': 'keyboard','price':2490},
    {'name': 'Monitor','price':6900},
  ];

  print(item[1]['name']);

  final names = item
  .where((it)=>(it['price'] as int) >= 1000)
  .map((it) => ['name'])
  .toList();

  print(names);

}