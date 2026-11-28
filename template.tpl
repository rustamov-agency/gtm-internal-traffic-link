___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "MACRO",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Rustamov Agency Internal Traffic Link",
  "categories": [
    "ANALYTICS",
    "UTILITY"
  ],
  "description": "Marks your own visits as internal traffic without an IP list. Open your site once with ?internal_traffic\u003d1, and ?internal_traffic\u003d0 removes the mark. Use it as traffic_type in your Google tag.",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "outputValue",
    "displayName": "Value for marked browsers",
    "simpleValueType": true,
    "defaultValue": "internal",
    "help": "The variable returns this value in a marked browser and returns nothing in all others. GA4 internal traffic rules look for \u003cstrong\u003einternal\u003c/strong\u003e by default.",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "lifetimeDays",
    "displayName": "Keep the mark for (days)",
    "simpleValueType": true,
    "defaultValue": "400",
    "help": "From 1 to 400. Browsers limit cookie lifetime: Chrome keeps cookies for up to 400 days, Safari keeps cookies set by scripts for 7 days.",
    "valueValidators": [
      {
        "type": "NUMBER"
      },
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "CHECKBOX",
    "name": "refreshOnVisit",
    "checkboxText": "Renew the mark on every visit",
    "simpleValueType": true,
    "defaultValue": true,
    "help": "Recommended. Each visit from a marked browser starts the lifetime again, so a browser that visits often stays marked, including Safari if it visits at least once a week."
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

// Rustamov Agency Internal Traffic Link
// A link with ?internal_traffic=1 marks the browser with a first-party cookie,
// ?internal_traffic=0 removes the mark. The variable returns the configured
// value (default "internal") in marked browsers and undefined in all others.

const getQueryParameters = require('getQueryParameters');
const getCookieValues = require('getCookieValues');
const setCookie = require('setCookie');
const makeInteger = require('makeInteger');
const queryPermission = require('queryPermission');

const QUERY_KEY = 'internal_traffic';
const COOKIE_NAME = 'internal_traffic';
const MARK = '1';
const MAX_DAYS = 400;
const SECONDS_PER_DAY = 86400;

let days = makeInteger(data.lifetimeDays);
if (!days || days < 1) {
  days = MAX_DAYS;
}
if (days > MAX_DAYS) {
  days = MAX_DAYS;
}

const writeMark = (value, maxAgeSeconds) => {
  const options = {
    'domain': 'auto',
    'path': '/',
    'max-age': maxAgeSeconds,
    'samesite': 'Lax',
    'secure': true
  };
  if (queryPermission('set_cookies', COOKIE_NAME, options)) {
    setCookie(COOKIE_NAME, value, options, false);
  }
};

const switchValue = queryPermission('get_url', 'query', QUERY_KEY) ?
  getQueryParameters(QUERY_KEY, false) : undefined;

if (switchValue === '1') {
  writeMark(MARK, days * SECONDS_PER_DAY);
  return data.outputValue;
}

if (switchValue === '0') {
  writeMark('', 0);
  return undefined;
}

const cookieValues = queryPermission('get_cookies', COOKIE_NAME) ?
  getCookieValues(COOKIE_NAME, false) : [];

if (cookieValues.indexOf(MARK) === -1) {
  return undefined;
}

if (data.refreshOnVisit) {
  writeMark(MARK, days * SECONDS_PER_DAY);
}

return data.outputValue;


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "get_url",
        "versionId": "1"
      },
      "param": [
        {
          "key": "queriesAllowed",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "urlParts",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "queryKeys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "internal_traffic"
              }
            ]
          }
        },
        {
          "key": "query",
          "value": {
            "type": 8,
            "boolean": true
          }
        }
      ]
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "get_cookies",
        "versionId": "1"
      },
      "param": [
        {
          "key": "cookieAccess",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "cookieNames",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "internal_traffic"
              }
            ]
          }
        }
      ]
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "set_cookies",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedCookies",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "name"
                  },
                  {
                    "type": 1,
                    "string": "domain"
                  },
                  {
                    "type": 1,
                    "string": "path"
                  },
                  {
                    "type": 1,
                    "string": "secure"
                  },
                  {
                    "type": 1,
                    "string": "session"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "internal_traffic"
                  },
                  {
                    "type": 1,
                    "string": "*"
                  },
                  {
                    "type": 1,
                    "string": "/"
                  },
                  {
                    "type": 1,
                    "string": "secure"
                  },
                  {
                    "type": 1,
                    "string": "non_session"
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Link with internal_traffic=1 marks the browser
  code: |-
    mock('getQueryParameters', (key) => key === 'internal_traffic' ? '1' : undefined);
    mock('getCookieValues', () => []);

    const variableResult = runCode(mockData);

    assertThat(variableResult).isEqualTo('internal');
    assertApi('setCookie').wasCalledWith('internal_traffic', '1', {
      'domain': 'auto',
      'path': '/',
      'max-age': 400 * 86400,
      'samesite': 'Lax',
      'secure': true
    }, false);
- name: Link with internal_traffic=0 removes the mark
  code: |-
    mock('getQueryParameters', () => '0');
    mock('getCookieValues', () => ['1']);

    const variableResult = runCode(mockData);

    assertThat(variableResult).isUndefined();
    assertApi('setCookie').wasCalledWith('internal_traffic', '', {
      'domain': 'auto',
      'path': '/',
      'max-age': 0,
      'samesite': 'Lax',
      'secure': true
    }, false);
- name: Marked browser returns the value and renews the mark
  code: |-
    mock('getQueryParameters', () => undefined);
    mock('getCookieValues', () => ['1']);

    const variableResult = runCode(mockData);

    assertThat(variableResult).isEqualTo('internal');
    assertApi('setCookie').wasCalled();
- name: Marked browser without renewal does not write the cookie
  code: |-
    mock('getQueryParameters', () => undefined);
    mock('getCookieValues', () => ['1']);

    const variableResult = runCode({
      outputValue: 'internal',
      lifetimeDays: '400',
      refreshOnVisit: false
    });

    assertThat(variableResult).isEqualTo('internal');
    assertApi('setCookie').wasNotCalled();
- name: Unmarked browser returns nothing and writes nothing
  code: |-
    mock('getQueryParameters', () => undefined);
    mock('getCookieValues', () => []);

    const variableResult = runCode(mockData);

    assertThat(variableResult).isUndefined();
    assertApi('setCookie').wasNotCalled();
- name: Lifetime above 400 days is capped at 400
  code: |-
    mock('getQueryParameters', () => '1');
    mock('getCookieValues', () => []);

    runCode({
      outputValue: 'internal',
      lifetimeDays: '1000',
      refreshOnVisit: true
    });

    assertApi('setCookie').wasCalledWith('internal_traffic', '1', {
      'domain': 'auto',
      'path': '/',
      'max-age': 400 * 86400,
      'samesite': 'Lax',
      'secure': true
    }, false);
- name: Custom value and lifetime are used
  code: |-
    mock('getQueryParameters', () => '1');
    mock('getCookieValues', () => []);

    const variableResult = runCode({
      outputValue: 'team',
      lifetimeDays: '30',
      refreshOnVisit: true
    });

    assertThat(variableResult).isEqualTo('team');
    assertApi('setCookie').wasCalledWith('internal_traffic', '1', {
      'domain': 'auto',
      'path': '/',
      'max-age': 30 * 86400,
      'samesite': 'Lax',
      'secure': true
    }, false);
setup: |-
  const mockData = {
    outputValue: 'internal',
    lifetimeDays: '400',
    refreshOnVisit: true
  };


___NOTES___

Draft written outside the Template Editor on 28 Nov 2026. Import into a test
container, run the tests, tick the Gallery Terms of Service on the Info tab
(owner's decision) and export again before publishing.


