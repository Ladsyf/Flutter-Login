class User {
  User({
    required this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
  });

  int id;
  String username;
  String firstName;
  String lastName;
  String email;

  User.fromJson(Map<String, dynamic> json)
    : username = json['username'],
      firstName = json['firstName'],
      lastName = json['lastName'],
      email = json['email'],
      id = json['id'];
}