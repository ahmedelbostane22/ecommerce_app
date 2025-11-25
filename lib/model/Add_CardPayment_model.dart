class AddCardPaymentModel {
  final String id;

  final String cardNumber;
  final String expiryDate;
  final String password;
  final String cvv;
  final String cardHolderName;
  final bool? isSelected;

  AddCardPaymentModel({
    required this.cardHolderName,
    required this.password,
    required this.id,

    required this.cardNumber,
    required this.expiryDate,
    required this.cvv,
    this.isSelected = false,
  });

copyWith({
  String? id,
  String? cardNumber,
  String? expiryDate,
  String? password,
  String? cvv,
  String? cardHolderName,
  bool? isSelected,
}) {
  return AddCardPaymentModel(
    id: id ?? this.id,
    cardNumber: cardNumber ?? this.cardNumber,
    expiryDate: expiryDate ?? this.expiryDate,
    password: password ?? this.password,
    cvv: cvv ?? this.cvv,
    cardHolderName: cardHolderName ?? this.cardHolderName,
    isSelected: isSelected ?? this.isSelected,
  );
}
//to map
Map<String,dynamic> toMap(){
  final result=<String,dynamic>{};
  result.addAll({'id':id});
  result.addAll({'cardNumber':cardNumber});
  result.addAll({'expiryDate':expiryDate});
  result.addAll({'password':password});
  result.addAll({'cvv':cvv});
  result.addAll({'cardHolderName':cardHolderName});
  result.addAll({'isSelected':isSelected});
  return result;
}


//from map
factory AddCardPaymentModel.fromMap(Map<String,dynamic> map){
  return AddCardPaymentModel(
    id: map['id'],
    cardNumber: map['cardNumber'],
    expiryDate: map['expiryDate'],
    password: map['password'],
    cvv: map['cvv'],
    cardHolderName: map['cardHolderName'],
    isSelected: map['isSelected'],
  );



}
}

List<AddCardPaymentModel> cardPaymentList = [
  AddCardPaymentModel(
    id: "1",
    cardNumber: "1234 5678 9012 3456",
    expiryDate: "12/24",
    cvv: "123",
    cardHolderName: "John Doe",
    password: "1234",
  ),

  AddCardPaymentModel(
    id: "2",
    cardNumber: "1234 5678 9012 3456",
    expiryDate: "12/24",
    cvv: "123",
    cardHolderName: "John Doe",
    password: "1234",
  ),
];
