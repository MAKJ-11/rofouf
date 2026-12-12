class AppUser {
  String name;
  String phone;
  String password;

  AppUser({
    required this.name,
    required this.phone,
    required this.password,
  });
  
}

final List<AppUser> appUsers = [
  AppUser(name: "obai", phone:"0999999999", password: "123456"),
  
  ];

  

AppUser? currentUser;