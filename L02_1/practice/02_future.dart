Future<List<String>> fetchNames() async{
  
  await Future.delayed(const Duration(seconds: 2));
  return ['mouse', 'Laptop', 'Keyboard'];

}

Future<String> safeFetch({required bool shouldFail}) async{
  try{
    if(shouldFail){ //if(shouldFail == true)
      throw Exception('เครื่องขัดข้อง');
      
    }
    final items = await fetchNames();
    return 'โหลดสำเร็จ ${items.length} รายการ';
  }  catch (e) {
    return 'โหลดไม่สำเร็จ: $e';
  }

}

void main() async{
  print('Loading....');
  final names = await fetchNames();
  print(names);
  print('Loading....');

  print(await safeFetch(shouldFail: false));
  print(await safeFetch(shouldFail: true));
}