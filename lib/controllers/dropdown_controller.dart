import 'package:get/get.dart';

class DropdownController extends GetxController {
  RxString selectedCampaign = '1'.obs;
  RxString selectedReward = 'points'.obs;
  RxString selectedAge = "Age".obs;
  RxString? selectedType = "Health".obs;

  RxString selectedGender = "Gender".obs;
  RxString selectedLocation = "Location".obs;
  RxString selectedChallenge = "Challenge Type".obs;
  RxString selectedTargetMatric = "Challenge Category".obs;
  RxString selectedTarget = "Targets".obs;
  RxString selectedCurrencyReward = "CurrencyRewards".obs;
  RxString selectedBonusReward = "BonusRewards".obs;
  RxString selectedPartnerDiscount = "PartnerDiscounts".obs;
  RxString selectedEligibilityOption = "EligibilityOptions".obs;
  RxString selectedTeamSizeOption = "TeamSizeOptions".obs;
  RxString selectedVisibility = "Visibility".obs;
  RxString selectedCoachProgram = "Linked Coach Program".obs;
  RxString selectedCountry = "United States".obs;
  RxString selectedWithdrawMethod = "Bank IBAN".obs;
  RxString selectedCurrency = "cad".obs;

  RxString sportTypeOption = 'cycling'.obs;
  RxString durationOption = '1 Day'.obs;
  RxString levelOption = "Beginner".obs;
  RxString languagePreference = 'Select Language'.obs;

  RxString selectOrganizationType = "Non-Profit".obs;
  RxBool switch1 = true.obs;
  RxBool switch2 = true.obs;
  RxBool switch3 = true.obs;

  // var isChecked = false.obs;
  final RxBool isChecked = false.obs;

  //privacy policy screen controller
  RxInt openQuestionIndex = (-1).obs; // -1 means no question is open

  var isDropdownOpened = false.obs;
  var isDropdownOpenedTilesSelected = false.obs;
  final RxInt selectedDropdownIndex = (-1).obs;
  var isTilesContainerVisible = false.obs;

  void toggleQuestion(int index) {
    if (openQuestionIndex.value == index) {
      openQuestionIndex.value = -1; // close if already open
    } else {
      openQuestionIndex.value = index; // open the new one
    }
  }

  void toggleTilesContainer() {
    isTilesContainerVisible.value = !isTilesContainerVisible.value;
    isDropdownOpenedTilesSelected.value = isTilesContainerVisible.value;
  }

  void toggleCheck() {
    isChecked.value = !isChecked.value;
  }

  List<String> campaignClasses = ['Any', '1', '2', '3', '4', '5'];
  List<String> selectedRewardClass = [
    'points',
    'gifts',
  ];

  List<String> ageOptions = [
    'Age',
    '18-24',
    '25-34',
    '35-44',
    '45-54',
    '55-64',
    '65+',
  ];

  List<String> genderOptions = [
    'Gender',
    'Male',
    'Female',
    'Other',
  ];
  List<String> locationOptions = [
    'Location',
    'USA',
    'Pakistan',
    'UK',
    'India',
    'Canada',
    'Australia',
  ];
  List<String> challengeTypes = ["Challenge Type", "walking", "cycling"];
  List<String> challengeCategories = [
    'Challenge Category',
    'Health & Fitness',
    'Education',
    'Productivity',
    'Creativity',
    'Lifestyle',
    'Mindfulness & Wellness',
    'Entertainment',
    'Social Impact',
    'Finance & Budgeting',
    'Personal Growth',
    'Skill Development',
    'Team Building',
    'Technology',
  ];
  List<String> targets = [
    'Targets',
    'Increase Engagement',
    'Boost Followers',
    'Raise Awareness',
    'Drive Website Traffic',
    'Generate Leads',
    'Improve Fitness',
    'Encourage Daily Habits',
    'Increase Sales',
    'Community Building',
    'Skill Improvement',
    'Encourage Creativity',
    'User Retention',
    'Build Brand Loyalty',
    'Encourage Referrals',
  ];
  List<String> currencyRewards = [
    'CurrencyRewards',
    'Points',
    'Coins',
    'Tokens',
    'Diamonds',
    'Stars',
    'Credits',
    'Gold',
    'XP (Experience Points)',
  ];

  List<String> bonusRewards = [
    'BonusRewards',
    'Cashback',
    'Free Entry',
    'Extra Life',
    'Double Points',
    'Level Boost',
    'Mystery Box',
    'Discount Voucher',
    'Free Subscription Days',
  ];
  List<String> partnerDiscounts = [
    'PartnerDiscounts',
    '10% Off Partner Brand',
    'Free Shipping from Partner',
    'Buy 1 Get 1 from Partner',
    'Exclusive Partner Access',
    'Monthly Deal with Partner',
    'Loyalty Card Perk',
    'Early Access to Sales',
    'Free Item with Purchase',
  ];
  List<String> eligibilityOptions = [
    'EligibilityOptions',
    'New Users Only',
    'Registered Members',
    'Subscribers Only',
    'Invite-Only',
    'Completed Previous Challenge',
    'Age 18+',
    'Verified Email Required',
    'Location-Specific',
    'Premium Members Only',
  ];
  List<String> teamSizeOptions = [
    'TeamSizeOptions',
    'Solo (1)',
    '2 Members',
    '3 Members',
    '4 Members',
    '5 Members',
    'Up to 10 Members',
    'Up to 20 Members',
    'Unlimited Team Size',
  ];

  List<String> visibilityOptions = [
    "Visibility",
    'Public', // Visible to everyone
    'Private', // Only visible to creator/admin
    'Unlisted', // Hidden from listings but accessible via link
    'Friends Only', // Visible only to connections/friends
    'Organization Only', // Restricted to members of an org/team
    'Featured', // Public and promoted
    'Draft', // Not visible until published
  ];

  List<String> linkedCoachPrograms = [
    "Linked Coach Program",
    'None',
    'Beginner Transformation',
    'Weight Loss Journey',
    'Muscle Gain Mastery',
    'Mental Wellness Program',
    'Nutrition & Lifestyle Coaching',
    'Cardio & Endurance Training',
    'Strength & Conditioning Bootcamp',
    'Rehabilitation & Recovery',
    'Yoga & Flexibility Plan',
  ];

  List<String> questions = [
    "What data we collect",
    "Why we collect it",
    "How your data is stored and protected",
    "Your rights & choices",
    "Cookie usage",
  ];

  List<String> answers = [
    "We collect data such as your name, email address, device information, and usage patterns to improve our service experience.",
    "We collect your data to personalize content, enhance app functionality, and deliver a more relevant user experience.",
    "Your data is stored securely using industry-standard encryption and security protocols to prevent unauthorized access.",
    "You can review, update, or delete your personal information anytime. You also have the right to opt out of data sharing.",
    "Cookies help us understand how you use our app so we can improve it. You can manage cookie preferences in your settings.",
  ];

  List<String> countries = [
    "Afghanistan",
    "Albania",
    "Algeria",
    "Andorra",
    "Angola",
    "Antigua and Barbuda",
    "Argentina",
    "Armenia",
    "Australia",
    "Austria",
    "Azerbaijan",
    "Bahamas",
    "Bahrain",
    "Bangladesh",
    "Barbados",
    "Belarus",
    "Belgium",
    "Belize",
    "Benin",
    "Bhutan",
    "Bolivia",
    "Bosnia and Herzegovina",
    "Botswana",
    "Brazil",
    "Brunei",
    "Bulgaria",
    "Burkina Faso",
    "Burundi",
    "Cabo Verde",
    "Cambodia",
    "Cameroon",
    "Canada",
    "Central African Republic",
    "Chad",
    "Chile",
    "China",
    "Colombia",
    "Comoros",
    "Congo (Congo-Brazzaville)",
    "Costa Rica",
    "Croatia",
    "Cuba",
    "Cyprus",
    "Czech Republic (Czechia)",
    "Democratic Republic of the Congo",
    "Denmark",
    "Djibouti",
    "Dominica",
    "Dominican Republic",
    "Ecuador",
    "Egypt",
    "El Salvador",
    "Equatorial Guinea",
    "Eritrea",
    "Estonia",
    "Eswatini (fmr. Swaziland)",
    "Ethiopia",
    "Fiji",
    "Finland",
    "France",
    "Gabon",
    "Gambia",
    "Georgia",
    "Germany",
    "Ghana",
    "Greece",
    "Grenada",
    "Guatemala",
    "Guinea",
    "Guinea-Bissau",
    "Guyana",
    "Haiti",
    "Honduras",
    "Hungary",
    "Iceland",
    "India",
    "Indonesia",
    "Iran",
    "Iraq",
    "Ireland",
    "Israel",
    "Italy",
    "Jamaica",
    "Japan",
    "Jordan",
    "Kazakhstan",
    "Kenya",
    "Kiribati",
    "Kuwait",
    "Kyrgyzstan",
    "Laos",
    "Latvia",
    "Lebanon",
    "Lesotho",
    "Liberia",
    "Libya",
    "Liechtenstein",
    "Lithuania",
    "Luxembourg",
    "Madagascar",
    "Malawi",
    "Malaysia",
    "Maldives",
    "Mali",
    "Malta",
    "Marshall Islands",
    "Mauritania",
    "Mauritius",
    "Mexico",
    "Micronesia",
    "Moldova",
    "Monaco",
    "Mongolia",
    "Montenegro",
    "Morocco",
    "Mozambique",
    "Myanmar (Burma)",
    "Namibia",
    "Nauru",
    "Nepal",
    "Netherlands",
    "New Zealand",
    "Nicaragua",
    "Niger",
    "Nigeria",
    "North Korea",
    "North Macedonia",
    "Norway",
    "Oman",
    "Pakistan",
    "Palau",
    "Palestine State",
    "Panama",
    "Papua New Guinea",
    "Paraguay",
    "Peru",
    "Philippines",
    "Poland",
    "Portugal",
    "Qatar",
    "Romania",
    "Russia",
    "Rwanda",
    "Saint Kitts and Nevis",
    "Saint Lucia",
    "Saint Vincent and the Grenadines",
    "Samoa",
    "San Marino",
    "Sao Tome and Principe",
    "Saudi Arabia",
    "Senegal",
    "Serbia",
    "Seychelles",
    "Sierra Leone",
    "Singapore",
    "Slovakia",
    "Slovenia",
    "Solomon Islands",
    "Somalia",
    "South Africa",
    "South Korea",
    "South Sudan",
    "Spain",
    "Sri Lanka",
    "Sudan",
    "Suriname",
    "Sweden",
    "Switzerland",
    "Syria",
    "Taiwan",
    "Tajikistan",
    "Tanzania",
    "Thailand",
    "Timor-Leste",
    "Togo",
    "Tonga",
    "Trinidad and Tobago",
    "Tunisia",
    "Turkey",
    "Turkmenistan",
    "Tuvalu",
    "Uganda",
    "Ukraine",
    "United Arab Emirates",
    "United Kingdom",
    "United States",
    "Uruguay",
    "Uzbekistan",
    "Vanuatu",
    "Vatican City",
    "Venezuela",
    "Vietnam",
    "Yemen",
    "Zambia",
    "Zimbabwe",
  ];

  final List<String> withdrawalMethods = [
    'Bank IBAN',
    "Mobile Money",
    "Bjamo",
    'PayPal',
  ];
  final List<String> currencyList = [
    "cad",
    'fcfa',
  ];

  final List<String> organizationTypes = [
    'Non-Profit',
    'Government Agency',
    'Educational Institution',
    'Private Company',
    'Public Corporation',
    'Startup',
    'Religious Organization',
    'Healthcare Provider',
    'International Organization',
  ];

  List<String> sportTypeOptions = [
    'walking',
    'cycling',
  ];
  List<String> durationOptions = [
    '1 Day',
    '3 Days',
    '1 Week',
    '2 Weeks',
    '1 Month',
    '3 Months',
  ];
  List<String> levelOptions = [
    'Beginner',
    'Intermediate',
    'Expert',
  ];

  List<String> languagePreferences = [
    'Select Language',
    'English',
    'Urdu',
    'Spanish',
    'French',
    'German',
    'Chinese',
    'Arabic',
    'Hindi',
    'Punjabi',
    'Bengali',
    'Portuguese',
    'Russian',
    'Japanese',
    'Korean',
    'Turkish',
    'Italian',
    'Dutch',
    'Persian',
    'Thai',
    'Vietnamese',
  ].obs;
}
