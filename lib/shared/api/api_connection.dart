String baseApiUrl = 'https://api.bandarmotor.com/api';
String baseUrlWebsite = 'https://api.bandarmotor.com';
String baseUrlStorage = 'https://api.bandarmotor.com/storage';

String registerUrl = '$baseApiUrl/register';
String loginUrl = '$baseApiUrl/login';
String forgotPasswordUrl = '$baseApiUrl/forgot-password';
String loginGoogleUrl = '$baseApiUrl/auth/google/callback';
String facebookLoginUrl = '$baseApiUrl/auth/facebook/callback';

String profileUrl = '$baseApiUrl/auth/user';
String updatePasswordUrl = '$profileUrl/update-password';
String setupPasswordUrl = '$profileUrl/setup-password';
String registerAsSellerUrl = '$baseApiUrl/auth/become-a-seller';

String categoryUrl = '$baseApiUrl/categories';

//products
String productListUrl = '$baseApiUrl/products';
String productUrl = '$baseApiUrl/product';
String subCategoryUrl = '$baseApiUrl/sub-categories';
String postProductUrl = '$baseApiUrl/post/product';
String myProductUrl = '$baseApiUrl/my-product';

//sparepart
String sparepartListUrl = '$baseApiUrl/spare-part';
String mySparepartUrl = '$baseApiUrl/my-sparepart';

String myLikesUrl = '$baseApiUrl/mylikes';

String provinceUrl = '$baseApiUrl/province';
String cityUrl = '$baseApiUrl/city';
String districtUrl = '$baseApiUrl/district';
String villageUrl = '$baseApiUrl/village';

String merkUrl = '$baseApiUrl/merks';
String typeModelUrl = '$baseApiUrl/type-model';
String colorUrl = '$baseApiUrl/color';

//cart
String cartsUrl = '$baseApiUrl/carts';
String checkRatesUrl = '$baseApiUrl/check-rates';
String orderUrl = '$baseApiUrl/orders';
String counterUrl = '$baseApiUrl/counter/order';

//chat
String chatUrl = '$baseApiUrl/chat';
String chatReadUrl = '$baseApiUrl/chat/message-status';
String messageUrl = '$baseApiUrl/chats/message';

//bank
String bankAPIUrl = '$baseApiUrl/auth/bank';

//address
String addressAPIUrl = '$baseApiUrl/auth/address';

String addressSearchAPIUrl = 'https://api.geoapify.com/v1/geocode/autocomplete';

//balance
String sellerBalanceUrl = '$baseApiUrl/balance';

String geoApifyAPIKey = '21686d84062b497692a984d054b4eb03';
String reverseGeocodingUrl = 'https://nominatim.openstreetmap.org/reverse';

String sellerOrderUrl = '$baseApiUrl/seller/orders';
