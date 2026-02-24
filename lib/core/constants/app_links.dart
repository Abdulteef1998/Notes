/// Base URL and all API endpoint constants.
const String kBaseUrl = 'http://10.0.2.2:8081/coursephp/';
const String kImageBaseUrl = 'http://10.0.2.2:8081/coursephp/upload/';

// ─── Auth ────────────────────────────────────────────────
const String kLinkSignUp = '${kBaseUrl}auth/signup.php';
const String kLinkLogin = '${kBaseUrl}auth/login.php';

// ─── Notes ───────────────────────────────────────────────
const String kLinkViewNotes = '${kBaseUrl}notes/view.php';
const String kLinkAddNotes = '${kBaseUrl}notes/add.php';
const String kLinkDeleteNotes = '${kBaseUrl}notes/delete.php';
const String kLinkEditNotes = '${kBaseUrl}notes/edit.php';
