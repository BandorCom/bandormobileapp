class ProfileModel {
  late String id;
  late String name;
  late String email;
  late String? emailVerifiedAt;
  late String role;
  late String avatar;
  late String? address;
  late String? phone;
  late String? gender;
  late String? bio;
  late String? dateOfBirth;
  late String? provinceCode;
  late String? cityCode;
  late String? districtCode;
  late String? villageCode;
  late String language;
  late bool private;
  late bool password;
  late String updatedAt;
  late String createdAt;

  ProfileModel.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    name = jsonMap['name'];
    email = jsonMap['email'];
    emailVerifiedAt = jsonMap['email_verified_at'];
    createdAt = jsonMap['created_at'];
    updatedAt = jsonMap['updated_at'];
    role = jsonMap['role'];
    gender = jsonMap['gender'];
    dateOfBirth = jsonMap['dateofbirth'];
    avatar = jsonMap['avatar'];
    address = jsonMap['address'];
    phone = jsonMap['no_handphone'];
    bio = jsonMap['bio'];
    provinceCode = jsonMap['province_code'];
    cityCode = jsonMap['city_code'];
    districtCode = jsonMap['district_code'];
    villageCode = jsonMap['village_code'];
    language = jsonMap['lang'];
    private = jsonMap['private'] == 'no' ? false : true;
    password = jsonMap['password'];
  }
}

class UserModel {
  late String id;
  late String name;
  late String email;
  late String? emailVerifiedAt;
  late String role;
  late String avatar;
  late String? address;
  late String? phone;
  late String? bio;
  late String? provinceCode;
  late String? cityCode;
  late String? districtCode;
  late String? villageCode;
  late String language;
  late bool private;
  late String token;
  late String updatedAt;
  late String createdAt;

  UserModel.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    name = jsonMap['name'];
    email = jsonMap['email'];
    emailVerifiedAt = jsonMap['email_verified_at'];
    createdAt = jsonMap['created_at'];
    updatedAt = jsonMap['updated_at'];
    role = jsonMap['role'];
    avatar = jsonMap['avatar'];
    address = jsonMap['address'];
    phone = jsonMap['no_handphone'];
    bio = jsonMap['bio'];
    provinceCode = jsonMap['province_code'];
    cityCode = jsonMap['city_code'];
    districtCode = jsonMap['district_code'];
    villageCode = jsonMap['village_code'];
    language = jsonMap['lang'];
    private = jsonMap['private'] == 'no' ? false : true;
    token = jsonMap['token'];
  }

  UserModel.fromJsonWithoutToken(
      Map<String, dynamic> jsonMap, String tokenParam) {
    id = jsonMap['id'];
    name = jsonMap['name'];
    email = jsonMap['email'];
    emailVerifiedAt = jsonMap['email_verified_at'];
    createdAt = jsonMap['created_at'];
    updatedAt = jsonMap['updated_at'];
    role = jsonMap['role'];
    avatar = jsonMap['avatar'];
    address = jsonMap['address'];
    phone = jsonMap['no_handphone'];
    bio = jsonMap['bio'];
    provinceCode = jsonMap['province_code'];
    cityCode = jsonMap['city_code'];
    districtCode = jsonMap['district_code'];
    villageCode = jsonMap['village_code'];
    language = jsonMap['lang'];
    private = jsonMap['private'] == 'no' ? false : true;
    token = tokenParam;
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'email_verified_at': emailVerifiedAt,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'role': role,
        'avatar': avatar,
        'address': address,
        'no_handphone': phone,
        'bio': bio,
        'province_code': provinceCode,
        'city_code': cityCode,
        'district_code': districtCode,
        'village_code': villageCode,
        'lang': language,
        'private': private ? 'yes' : 'no',
        'token': token
      };
}
