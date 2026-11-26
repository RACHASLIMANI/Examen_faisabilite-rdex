/// Minimal `GET /api/privilege/affaire_site` body (verified staging shape).
const affaireSitePrivilegeOk = {
  'message': 'success',
  'data': {
    'privileges': {
      'volet': 'affaire_site',
      'consultation': true,
      'authorized': true,
    },
    'directions': ['DDE'],
    'structures': <Map<String, dynamic>>[],
    'selected_dr': '',
    'selected_str': '',
  },
};
