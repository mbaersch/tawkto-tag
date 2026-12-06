___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "tawk.to (unofficial)",
  "categories": [
    "CHAT",
    "LEAD_GENERATION"
  ],
  "brand": {
    "displayName": "mbaersch",
    "id": "mbaersch",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAABABAMAAABYR2ztAAAAMFBMVEUDqE79/v0AAAAAqFAA/wACqE4CqE5jyZGS2bIAdHQAfz9EvXqy5MkAvz8A/38Anjnof40CAAAAEHRSTlP9/wAWAZll//8CBP//BAL//S5CVAAAAstJREFUeNq1Vk1oE0EU/mY2mzQkmGwNKFT7s7YiLZaqFU+KtliwYIlVLx5sqSfpweQkPdXqUbC5CF6EUnKrhVCloqCpIFjqJUqUShVLscWCNGmp5rdZDzuzm51ssBffZea99817mW/fexOigknbJwQapgBc3RPHTB83Ew5o+h5+FWN7uXO9dkMAEC2wAFNuxP1pfUf1xdWwt9yPx8e2QhbAyI/3sMj0mUflKQi+QZTjSBsRaPx0hR/JYiMAOACgsXupEpBv3uIRqNwGG3kabGSA1l8xO0AhPskAV+pgKzM9OsBzL2YPKByJAQ5APrFkD8CzDwCFd3Oiih953xyISg7OmSZX2K+NmKqjPQ11ctA0jCmKoij3Dd3ZqqK5W/QrivldOruotmJo4Qjb9Nzhpvo06dpIMKXGbcZKsVVqopEObnxR9vv9HOAmvbM2AcwQUfqFm25aKOBXf0BaOI2KBeBc19d+OswsXoFEtj6nnOffAs3spnnaISTlwjiRKCt/BAWAS180atVNIcJqZaGMCR7BUa0maJVLVADw/wGefwGKVQGMQQn2TMpVr8lPUF5cIQHAThAJP/XdmxorYHCeISIhy8dwRgFgdoJ/CrfjITuR1QHkpB/wDcHJzBdoyYgJAMiNAyhOGCW8jF4O8Opttx/AmHKAW6PSdIZ1Vl7PseN+OzWPfJYV9yINJaw5gPOAhxfiTkaiRT62kyab19gdcSlDST23bhv+W7zNseKnpYFBIYdnwOh+55/l8hHklZG6jVxEGEHthwxd2ZcWBvqKSrHtM3Pk/NYO3jwLqOrRFqNZxq0B+j+qqqSgMKot2gwZQNaiesk9WbWvtr6XrCY/B4J2fvncddZypcJXO8DF2DIASQGw+TqVqPA7qTu960cN2uhh0T+U1UmT9OH2ri6wZvFfXhie393TLPHx2LR218X5kk8la1Pi61/t78Ff5am8QHYUPxwAAAAASUVORK5CYII\u003d"
  },
  "description": "Unofficial tawk.to tag: loads chat widget with optional consent check, pushes widget events to dataLayer. Uses tawk.to JavaScript API (attributes, tags, events, login, widget commands).",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "CHECKBOX",
    "name": "initEnabled",
    "checkboxText": "Initialize tawk.to (load chat widget script)",
    "simpleValueType": true,
    "defaultValue": false,
    "help": "Fire once per page, e.g. on \u0027Initialization - All Pages\u0027. Firing it again is safe: the widget is only loaded once."
  },
  {
    "type": "GROUP",
    "name": "initGroup",
    "displayName": "Initialization",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "propertyId",
        "displayName": "Property ID",
        "simpleValueType": true,
        "valueHint": "e.g. 5f1a2b3c4d5e6f7a8b9c0d1e",
        "help": "From widget code: embed.tawk.to/\u003cb\u003ePROPERTY-ID\u003c/b\u003e/WIDGET-ID",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          },
          {
            "type": "REGEX",
            "args": [
              "^\\s*[A-Za-z0-9_-]+\\s*$"
            ],
            "errorMessage": "Only letters, digits, underscores and hyphens."
          }
        ],
        "alwaysInSummary": true
      },
      {
        "type": "TEXT",
        "name": "widgetId",
        "displayName": "Widget ID",
        "simpleValueType": true,
        "valueHint": "e.g. 1h2i3j4k5 or default",
        "help": "From widget code: embed.tawk.to/PROPERTY-ID/\u003cb\u003eWIDGET-ID\u003c/b\u003e",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          },
          {
            "type": "REGEX",
            "args": [
              "^\\s*[A-Za-z0-9_-]+\\s*$"
            ],
            "errorMessage": "Only letters, digits, underscores and hyphens."
          }
        ],
        "defaultValue": "default",
        "alwaysInSummary": true
      },
      {
        "type": "GROUP",
        "name": "consentGroup",
        "displayName": "Consent",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "RADIO",
            "name": "consentMode",
            "displayName": "Consent check",
            "radioItems": [
              {
                "value": "none",
                "displayValue": "None (consent is handled by triggers or GTM\u0027s built-in consent checks)"
              },
              {
                "value": "gcm",
                "displayValue": "Read from Google Consent Mode"
              },
              {
                "value": "manual",
                "displayValue": "Set manually (e.g. from a variable)"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "none",
            "help": "Without consent no widget is loaded."
          },
          {
            "type": "SELECT",
            "name": "gcmConsentType",
            "displayName": "Consent type",
            "macrosInSelect": false,
            "selectItems": [
              {
                "value": "analytics_storage",
                "displayValue": "analytics_storage"
              },
              {
                "value": "ad_storage",
                "displayValue": "ad_storage"
              },
              {
                "value": "functionality_storage",
                "displayValue": "functionality_storage"
              },
              {
                "value": "personalization_storage",
                "displayValue": "personalization_storage"
              },
              {
                "value": "security_storage",
                "displayValue": "security_storage"
              },
              {
                "value": "ad_user_data",
                "displayValue": "ad_user_data"
              },
              {
                "value": "ad_personalization",
                "displayValue": "ad_personalization"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "analytics_storage",
            "help": "If consent is granted later on the same page, the widget is loaded via a consent listener.",
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "gcm",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "manualConsent",
            "displayName": "Consent granted",
            "simpleValueType": true,
            "valueHint": "{{tawk.to Consent}}",
            "help": "Treated as granted for true, 1, \"true\", \"granted\" or \"yes\". To react to a later consent decision, fire this tag again (e.g. on a CMP\u0027s consent event).",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ],
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "manual",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "CHECKBOX",
            "name": "stopOnRevoke",
            "checkboxText": "Shut widget down when consent is revoked (Tawk_API.shutdown)",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "If consent is granted again on the same page, the widget is restarted with Tawk_API.start() unless auto-start is disabled.",
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "none",
                "type": "NOT_EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "widgetGroup",
        "displayName": "Widget settings",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "CHECKBOX",
            "name": "autoStartDisabled",
            "checkboxText": "Do not start widget automatically",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "Tawk_API.autoStart \u003d false. The widget stays disconnected and hidden until action \u0027Start widget\u0027 is fired."
          },
          {
            "type": "TEXT",
            "name": "zIndex",
            "displayName": "z-index",
            "simpleValueType": true,
            "valueHint": "e.g. 1000",
            "help": "Tawk_API.customStyle.zIndex",
            "valueValidators": [
              {
                "type": "REGEX",
                "args": [
                  "^\\s*-?\\d+\\s*$"
                ],
                "errorMessage": "Please enter an integer."
              }
            ]
          },
          {
            "type": "CHECKBOX",
            "name": "visitorEnabled",
            "checkboxText": "Set visitor data before loading",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "Tawk_API.visitor. Name and email are sent to tawk.to, but not to the dataLayer. With secure mode enabled in tawk.to, a hash created on your server is required."
          },
          {
            "type": "TEXT",
            "name": "visitorName",
            "displayName": "Name",
            "simpleValueType": true,
            "valueHint": "{{User Name}}",
            "enablingConditions": [
              {
                "paramName": "visitorEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "visitorEmail",
            "displayName": "Email",
            "simpleValueType": true,
            "valueHint": "{{User Email}}",
            "enablingConditions": [
              {
                "paramName": "visitorEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "visitorHash",
            "displayName": "Hash (secure mode)",
            "simpleValueType": true,
            "valueHint": "{{tawk.to Hash}}",
            "help": "HMAC-SHA256 of email with the property\u0027s API key, created on your server.",
            "enablingConditions": [
              {
                "paramName": "visitorEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "eventsGroup",
        "displayName": "Events to dataLayer",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "CHECKBOX",
            "name": "eventsEnabled",
            "checkboxText": "Push widget events to dataLayer",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "One dataLayer event per selected hook, with parameter tawk_hook. Form contents, message texts, names and email addresses are never pushed."
          },
          {
            "type": "TEXT",
            "name": "eventPrefix",
            "displayName": "Event name prefix",
            "simpleValueType": true,
            "valueHint": "tawk_",
            "help": "Event names are \u003cprefix\u003e\u003cevent\u003e, e.g. tawk_chat_started.",
            "enablingConditions": [
              {
                "paramName": "eventsEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ],
            "defaultValue": "tawk_"
          },
          {
            "type": "GROUP",
            "name": "hooksGroup",
            "displayName": "Events",
            "groupStyle": "NO_ZIPPY",
            "subParams": [
              {
                "type": "GROUP",
                "name": "grp_evBeforeLoad",
                "displayName": "Loading and status",
                "groupStyle": "NO_ZIPPY",
                "subParams": [
                  {
                    "type": "CHECKBOX",
                    "name": "evBeforeLoad",
                    "checkboxText": "tawk_before_load – API ready, widget not yet rendered",
                    "simpleValueType": true,
                    "defaultValue": false,
                    "help": "onBeforeLoad"
                  },
                  {
                    "type": "CHECKBOX",
                    "name": "evLoad",
                    "checkboxText": "tawk_load – widget loaded",
                    "simpleValueType": true,
                    "defaultValue": true,
                    "help": "onLoad"
                  },
                  {
                    "type": "CHECKBOX",
                    "name": "evStatusChange",
                    "checkboxText": "tawk_status_change – status changed, adds tawk_status (online / away / offline)",
                    "simpleValueType": true,
                    "defaultValue": false,
                    "help": "onStatusChange"
                  }
                ]
              },
              {
                "type": "GROUP",
                "name": "grp_evChatMaximized",
                "displayName": "Chat window",
                "groupStyle": "NO_ZIPPY",
                "subParams": [
                  {
                    "type": "CHECKBOX",
                    "name": "evChatMaximized",
                    "checkboxText": "tawk_chat_maximized – chat window maximized",
                    "simpleValueType": true,
                    "defaultValue": true,
                    "help": "onChatMaximized"
                  },
                  {
                    "type": "CHECKBOX",
                    "name": "evChatMinimized",
                    "checkboxText": "tawk_chat_minimized – chat window minimized",
                    "simpleValueType": true,
                    "defaultValue": false,
                    "help": "onChatMinimized"
                  },
                  {
                    "type": "CHECKBOX",
                    "name": "evChatHidden",
                    "checkboxText": "tawk_chat_hidden – widget hidden",
                    "simpleValueType": true,
                    "defaultValue": false,
                    "help": "onChatHidden"
                  }
                ]
              },
              {
                "type": "GROUP",
                "name": "grp_evChatStarted",
                "displayName": "Chat",
                "groupStyle": "NO_ZIPPY",
                "subParams": [
                  {
                    "type": "CHECKBOX",
                    "name": "evChatStarted",
                    "checkboxText": "tawk_chat_started – chat started",
                    "simpleValueType": true,
                    "defaultValue": true,
                    "help": "onChatStarted"
                  },
                  {
                    "type": "CHECKBOX",
                    "name": "evChatEnded",
                    "checkboxText": "tawk_chat_ended – chat ended",
                    "simpleValueType": true,
                    "defaultValue": true,
                    "help": "onChatEnded"
                  },
                  {
                    "type": "CHECKBOX",
                    "name": "evAgentJoinChat",
                    "checkboxText": "tawk_agent_join_chat – agent joined, adds tawk_agent_id",
                    "simpleValueType": true,
                    "defaultValue": false,
                    "help": "onAgentJoinChat"
                  },
                  {
                    "type": "CHECKBOX",
                    "name": "evAgentLeaveChat",
                    "checkboxText": "tawk_agent_leave_chat – agent left, adds tawk_agent_id",
                    "simpleValueType": true,
                    "defaultValue": false,
                    "help": "onAgentLeaveChat"
                  },
                  {
                    "type": "CHECKBOX",
                    "name": "evChatSatisfaction",
                    "checkboxText": "tawk_chat_satisfaction – rating, adds tawk_satisfaction (-1 / 0 / 1)",
                    "simpleValueType": true,
                    "defaultValue": true,
                    "help": "onChatSatisfaction"
                  }
                ]
              },
              {
                "type": "GROUP",
                "name": "grp_evPrechatSubmit",
                "displayName": "Forms (no form content is forwarded)",
                "groupStyle": "NO_ZIPPY",
                "subParams": [
                  {
                    "type": "CHECKBOX",
                    "name": "evPrechatSubmit",
                    "checkboxText": "tawk_prechat_submit – pre-chat form submitted",
                    "simpleValueType": true,
                    "defaultValue": true,
                    "help": "onPrechatSubmit"
                  },
                  {
                    "type": "CHECKBOX",
                    "name": "evOfflineSubmit",
                    "checkboxText": "tawk_offline_submit – offline form submitted",
                    "simpleValueType": true,
                    "defaultValue": true,
                    "help": "onOfflineSubmit"
                  }
                ]
              },
              {
                "type": "GROUP",
                "name": "grp_evMessageVisitor",
                "displayName": "Messages (one event per message, no message text)",
                "groupStyle": "NO_ZIPPY",
                "subParams": [
                  {
                    "type": "CHECKBOX",
                    "name": "evMessageVisitor",
                    "checkboxText": "tawk_chat_message_visitor – message from visitor",
                    "simpleValueType": true,
                    "defaultValue": false,
                    "help": "onChatMessageVisitor"
                  },
                  {
                    "type": "CHECKBOX",
                    "name": "evMessageAgent",
                    "checkboxText": "tawk_chat_message_agent – message from an agent",
                    "simpleValueType": true,
                    "defaultValue": false,
                    "help": "onChatMessageAgent"
                  },
                  {
                    "type": "CHECKBOX",
                    "name": "evMessageSystem",
                    "checkboxText": "tawk_chat_message_system – system message",
                    "simpleValueType": true,
                    "defaultValue": false,
                    "help": "onChatMessageSystem"
                  }
                ]
              },
              {
                "type": "GROUP",
                "name": "grp_evUnreadCountChanged",
                "displayName": "Other",
                "groupStyle": "NO_ZIPPY",
                "subParams": [
                  {
                    "type": "CHECKBOX",
                    "name": "evUnreadCountChanged",
                    "checkboxText": "tawk_unread_count_changed – unread messages changed, adds tawk_unread_count",
                    "simpleValueType": true,
                    "defaultValue": false,
                    "help": "onUnreadCountChanged"
                  },
                  {
                    "type": "CHECKBOX",
                    "name": "evFileUpload",
                    "checkboxText": "tawk_file_upload – file uploaded",
                    "simpleValueType": true,
                    "defaultValue": false,
                    "help": "onFileUpload"
                  },
                  {
                    "type": "CHECKBOX",
                    "name": "evTagsUpdated",
                    "checkboxText": "tawk_tags_updated – tags updated, adds tawk_tags",
                    "simpleValueType": true,
                    "defaultValue": false,
                    "help": "onTagsUpdated"
                  },
                  {
                    "type": "CHECKBOX",
                    "name": "evTranscriptRequest",
                    "checkboxText": "tawk_transcript_request – transcript requested",
                    "simpleValueType": true,
                    "defaultValue": false,
                    "help": "onTranscriptRequest"
                  },
                  {
                    "type": "CHECKBOX",
                    "name": "evVisitorNameChanged",
                    "checkboxText": "tawk_visitor_name_changed – visitor changed name",
                    "simpleValueType": true,
                    "defaultValue": false,
                    "help": "onVisitorNameChanged"
                  }
                ]
              }
            ],
            "enablingConditions": [
              {
                "paramName": "eventsEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ],
            "help": "A function the page already assigned to a hook is still called."
          }
        ]
      }
    ],
    "enablingConditions": [
      {
        "paramName": "initEnabled",
        "paramValue": true,
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "actionsGroup",
    "displayName": "Actions",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "loginEnabled",
        "checkboxText": "Login / logout",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Tawk_API.login / Tawk_API.logout (secure mode)."
      },
      {
        "type": "RADIO",
        "name": "loginAction",
        "displayName": "Action",
        "radioItems": [
          {
            "value": "login",
            "displayValue": "Login"
          },
          {
            "value": "logout",
            "displayValue": "Logout"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "login",
        "enablingConditions": [
          {
            "paramName": "loginEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "loginUserId",
        "displayName": "User ID",
        "simpleValueType": true,
        "valueHint": "{{User ID}}",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "loginEnabled",
            "paramValue": true,
            "type": "EQUALS"
          },
          {
            "paramName": "loginAction",
            "paramValue": "login",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "loginHash",
        "displayName": "Hash",
        "simpleValueType": true,
        "valueHint": "{{tawk.to Hash}}",
        "help": "HMAC-SHA256 of user ID with property\u0027s API key, created on your server.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "loginEnabled",
            "paramValue": true,
            "type": "EQUALS"
          },
          {
            "paramName": "loginAction",
            "paramValue": "login",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "loginName",
        "displayName": "Name",
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "loginEnabled",
            "paramValue": true,
            "type": "EQUALS"
          },
          {
            "paramName": "loginAction",
            "paramValue": "login",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "loginEmail",
        "displayName": "Email",
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "loginEnabled",
            "paramValue": true,
            "type": "EQUALS"
          },
          {
            "paramName": "loginAction",
            "paramValue": "login",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "loginPhone",
        "displayName": "Phone",
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "loginEnabled",
            "paramValue": true,
            "type": "EQUALS"
          },
          {
            "paramName": "loginAction",
            "paramValue": "login",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "switchWidgetEnabled",
        "checkboxText": "Switch widget",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Tawk_API.switchWidget"
      },
      {
        "type": "TEXT",
        "name": "switchPropertyId",
        "displayName": "Property ID",
        "simpleValueType": true,
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          },
          {
            "type": "REGEX",
            "args": [
              "^\\s*[A-Za-z0-9_-]+\\s*$"
            ],
            "errorMessage": "Only letters, digits, underscores and hyphens."
          }
        ],
        "enablingConditions": [
          {
            "paramName": "switchWidgetEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "switchWidgetId",
        "displayName": "Widget ID",
        "simpleValueType": true,
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          },
          {
            "type": "REGEX",
            "args": [
              "^\\s*[A-Za-z0-9_-]+\\s*$"
            ],
            "errorMessage": "Only letters, digits, underscores and hyphens."
          }
        ],
        "enablingConditions": [
          {
            "paramName": "switchWidgetEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "attributesEnabled",
        "checkboxText": "Set attributes",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Tawk_API.setAttributes: max. 50 keys (letters, digits, dashes), values up to 255 characters."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "attributes",
        "displayName": "",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              },
              {
                "type": "REGEX",
                "args": [
                  "^[A-Za-z0-9-]+$"
                ],
                "errorMessage": "Only letters, digits and dashes."
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add attribute",
        "enablingConditions": [
          {
            "paramName": "attributesEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "attributesHash",
        "displayName": "Hash",
        "simpleValueType": true,
        "valueHint": "{{tawk.to Hash}}",
        "help": "Only needed to set name or email in secure mode.",
        "enablingConditions": [
          {
            "paramName": "attributesEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "addTagsEnabled",
        "checkboxText": "Add tags",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Tawk_API.addTags"
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "addTags",
        "displayName": "",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Tag",
            "name": "tag",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          }
        ],
        "newRowButtonText": "Add tag",
        "enablingConditions": [
          {
            "paramName": "addTagsEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "removeTagsEnabled",
        "checkboxText": "Remove tags",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Tawk_API.removeTags"
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "removeTags",
        "displayName": "",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Tag",
            "name": "tag",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          }
        ],
        "newRowButtonText": "Add tag",
        "enablingConditions": [
          {
            "paramName": "removeTagsEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "customEventEnabled",
        "checkboxText": "Custom event",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Tawk_API.addEvent: shown in visitor\u0027s timeline in tawk.to."
      },
      {
        "type": "TEXT",
        "name": "customEventName",
        "displayName": "Event name",
        "simpleValueType": true,
        "valueHint": "e.g. requested-quote",
        "help": "Up to 50 letters, digits or dashes. Underscores, spaces and dots are sent as dashes (add_to_cart becomes add-to-cart). Same rule for metadata keys.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          },
          {
            "type": "REGEX",
            "args": [
              "^\\s*[A-Za-z0-9_. -]{1,50}\\s*$|^.*\\{\\{.+\\}\\}.*$"
            ],
            "errorMessage": "Up to 50 letters, digits, dashes, underscores, spaces or dots."
          }
        ],
        "enablingConditions": [
          {
            "paramName": "customEventEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "customEventMetadata",
        "displayName": "Metadata",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add metadata",
        "enablingConditions": [
          {
            "paramName": "customEventEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "widgetCommandEnabled",
        "checkboxText": "Widget command",
        "simpleValueType": true,
        "defaultValue": false
      },
      {
        "type": "SELECT",
        "name": "widgetCommand",
        "displayName": "Command",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "start",
            "displayValue": "Start widget (Tawk_API.start)"
          },
          {
            "value": "maximize",
            "displayValue": "Maximize (Tawk_API.maximize)"
          },
          {
            "value": "minimize",
            "displayValue": "Minimize (Tawk_API.minimize)"
          },
          {
            "value": "toggle",
            "displayValue": "Toggle maximized / minimized (Tawk_API.toggle)"
          },
          {
            "value": "popup",
            "displayValue": "Open in popup window (Tawk_API.popup)"
          },
          {
            "value": "showWidget",
            "displayValue": "Show widget (Tawk_API.showWidget)"
          },
          {
            "value": "hideWidget",
            "displayValue": "Hide widget (Tawk_API.hideWidget)"
          },
          {
            "value": "toggleVisibility",
            "displayValue": "Toggle visibility (Tawk_API.toggleVisibility)"
          },
          {
            "value": "endChat",
            "displayValue": "End chat (Tawk_API.endChat)"
          },
          {
            "value": "shutdown",
            "displayValue": "Shut down widget (Tawk_API.shutdown)"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "maximize",
        "help": "Start runs before all other commands \u0026 after other actions of this tag.",
        "enablingConditions": [
          {
            "paramName": "widgetCommandEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      }
    ],
    "help": "Actions run in this order: start, login/logout, switch widget, attributes, tags, custom event, widget command. They are buffered until the widget has loaded."
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const addConsentListener = require('addConsentListener');
const callInWindow = require('callInWindow');
const copyFromWindow = require('copyFromWindow');
const createQueue = require('createQueue');
const encodeUriComponent = require('encodeUriComponent');
const getType = require('getType');
const injectScript = require('injectScript');
const isConsentGranted = require('isConsentGranted');
const logToConsole = require('logToConsole');
const makeString = require('makeString');
const Object = require('Object');
const setInWindow = require('setInWindow');
const templateStorage = require('templateStorage');

const dataLayerPush = createQueue('dataLayer');
const LOG_PREFIX = '[tawk.to tag]';
const MAX_ATTRIBUTES = 50;
const MAX_ATTRIBUTE_LENGTH = 255;

// templateStorage is shared by all tags built from this template on the same
// page. It keeps loading state, consent state and the buffer for
// Tawk_API method calls across tag executions.
const KEY_CONFIGURED = 'configured';
const KEY_LOADED = 'loaded';
const KEY_LISTENER = 'consentListener';
const KEY_STOPPED = 'stoppedByConsent';
const KEY_AUTOSTART_OFF = 'autoStartDisabled';
const KEY_PENDING = 'pendingCalls';
const KEY_REQUESTED = 'scriptRequested';
const KEY_REVOKE_PENDING = 'revokedBeforeLoad';

let hasError = false;

/* ---------- helpers ---------- */

function log(msg, value) {
  if (value === undefined) {
    logToConsole(LOG_PREFIX + ' ' + msg);
  } else {
    logToConsole(LOG_PREFIX + ' ' + msg, value);
  }
}

function fail(msg, value) {
  hasError = true;
  log('ERROR: ' + msg, value);
}

// makeString() turns undefined into "undefined"; empty fields must stay empty.
function str(value) {
  return value === undefined || value === null ? '' : makeString(value);
}

function isSet(value) {
  return str(value) !== '';
}

function isTruthyConsent(value) {
  if (value === true || value === 1) return true;
  const s = str(value).trim().toLowerCase();
  return s === 'true' || s === 'granted' || s === '1' || s === 'yes';
}

const NAME_CHARS = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-';
const MAX_NAME_LENGTH = 50;

function hasOnlyChars(s, allowed) {
  for (let i = 0; i < s.length; i++) {
    if (allowed.indexOf(s.charAt(i)) < 0) return false;
  }
  return true;
}

// Same rule as the widget's own check in setAttributes.
function isValidAttributeKey(key) {
  return key.length > 0 && key.length <= MAX_NAME_LENGTH && hasOnlyChars(key, NAME_CHARS + '_');
}

// tawk.to's server rejects underscores, spaces and dots in event names and
// metadata keys (INVALID_EVENT_NAME / INVALID_ATTRIBUTES); they become dashes,
// so GA4 names like add_to_cart work. Returns undefined if still invalid.
function toEventKey(name) {
  const s = str(name).trim().split('_').join('-').split(' ').join('-').split('.').join('-');
  if (s.length === 0 || s.length > MAX_NAME_LENGTH || !hasOnlyChars(s, NAME_CHARS)) return undefined;
  return s;
}

function tableToList(rows, name) {
  return (rows || [])
    .map(function (row) { return str(row[name]).trim(); })
    .filter(function (s) { return s !== ''; });
}

function agentPayload(info) {
  return getType(info) === 'object' && isSet(info.id) ? { tawk_agent_id: str(info.id) } : {};
}

function tagsPayload(info) {
  if (getType(info) === 'array') return { tawk_tags: info };
  if (getType(info) === 'object' && getType(info.tags) === 'array') return { tawk_tags: info.tags };
  return {};
}

// Callback for Tawk_API methods that report errors as first argument.
function resultLogger(method) {
  return function (error) {
    if (error) log('ERROR: Tawk_API.' + method + '() failed', error);
  };
}

// Widget hooks that can be forwarded to dataLayer. 
const HOOKS = [
  { hook: 'onBeforeLoad', param: 'evBeforeLoad', event: 'before_load' },
  { hook: 'onLoad', param: 'evLoad', event: 'load' },
  { hook: 'onStatusChange', param: 'evStatusChange', event: 'status_change',
    payload: function (status) { return { tawk_status: str(status) }; } },
  { hook: 'onChatMaximized', param: 'evChatMaximized', event: 'chat_maximized' },
  { hook: 'onChatMinimized', param: 'evChatMinimized', event: 'chat_minimized' },
  { hook: 'onChatHidden', param: 'evChatHidden', event: 'chat_hidden' },
  { hook: 'onChatStarted', param: 'evChatStarted', event: 'chat_started' },
  { hook: 'onChatEnded', param: 'evChatEnded', event: 'chat_ended' },
  { hook: 'onAgentJoinChat', param: 'evAgentJoinChat', event: 'agent_join_chat', payload: agentPayload },
  { hook: 'onAgentLeaveChat', param: 'evAgentLeaveChat', event: 'agent_leave_chat', payload: agentPayload },
  { hook: 'onPrechatSubmit', param: 'evPrechatSubmit', event: 'prechat_submit' },
  { hook: 'onOfflineSubmit', param: 'evOfflineSubmit', event: 'offline_submit' },
  { hook: 'onChatSatisfaction', param: 'evChatSatisfaction', event: 'chat_satisfaction',
    payload: function (value) { return { tawk_satisfaction: value }; } },
  { hook: 'onChatMessageVisitor', param: 'evMessageVisitor', event: 'chat_message_visitor' },
  { hook: 'onChatMessageAgent', param: 'evMessageAgent', event: 'chat_message_agent' },
  { hook: 'onChatMessageSystem', param: 'evMessageSystem', event: 'chat_message_system' },
  { hook: 'onFileUpload', param: 'evFileUpload', event: 'file_upload' },
  { hook: 'onUnreadCountChanged', param: 'evUnreadCountChanged', event: 'unread_count_changed',
    payload: function (count) { return { tawk_unread_count: count }; } },
  { hook: 'onTagsUpdated', param: 'evTagsUpdated', event: 'tags_updated', payload: tagsPayload },
  { hook: 'onTranscriptRequest', param: 'evTranscriptRequest', event: 'transcript_request' },
  { hook: 'onVisitorNameChanged', param: 'evVisitorNameChanged', event: 'visitor_name_changed' }
];

/* ---------- Tawk_API method calls ---------- */

// Tawk_API methods only work after the widget has loaded (onLoad). Calls are
// buffered and replayed by drainPendingCalls().
function isWidgetReady() {
  if (templateStorage.getItem(KEY_STOPPED)) return false;
  if (templateStorage.getItem(KEY_LOADED)) return true;
  // Detects a widget that was loaded outside of this template.
  return getType(callInWindow('Tawk_API.getStatus')) === 'string';
}

function invokeTawk(method, args) {
  const path = 'Tawk_API.' + method;
  const a = args || [];
  if (a.length === 0) {
    callInWindow(path);
  } else if (a.length === 1) {
    callInWindow(path, a[0]);
  } else if (a.length === 2) {
    callInWindow(path, a[0], a[1]);
  } else {
    callInWindow(path, a[0], a[1], a[2]);
  }
}

// Arguments are kept without callbacks so they can be buffered
const METHODS_WITH_CALLBACK = ['setAttributes', 'addEvent', 'addTags', 'removeTags', 'login', 'logout',
  'switchWidget'];

function withCallback(method, args) {
  if (METHODS_WITH_CALLBACK.indexOf(method) < 0) return args;
  return args.concat([resultLogger(method)]);
}

function callTawk(method, args) {
  const a = args || [];
  if (isWidgetReady()) {
    invokeTawk(method, withCallback(method, a));
    log('Tawk_API.' + method + '() called', a);
    return;
  }
  const pending = templateStorage.getItem(KEY_PENDING) || [];
  pending.push({ method: method, args: a });
  templateStorage.setItem(KEY_PENDING, pending);
  log('Tawk_API.' + method + '() buffered until the widget is loaded', a);
}

function drainPendingCalls() {
  const pending = templateStorage.getItem(KEY_PENDING) || [];
  if (pending.length === 0 || !isWidgetReady()) return;
  templateStorage.setItem(KEY_PENDING, []);
  pending.forEach(function (call) {
    invokeTawk(call.method, withCallback(call.method, call.args));
    log('buffered Tawk_API.' + call.method + '() called', call.args);
  });
}

/* ---------- hooks ---------- */

function pushEvent(def, arg) {
  const prefix = isSet(data.eventPrefix) ? str(data.eventPrefix) : 'tawk_';
  const ev = { event: prefix + def.event, tawk_hook: def.hook };
  if (def.payload) {
    const extra = def.payload(arg);
    Object.keys(extra).forEach(function (key) {
      ev[key] = extra[key];
    });
  }
  dataLayerPush(ev);
  log('dataLayer push', ev);
}

function installHook(hook, handler) {
  const path = 'Tawk_API.' + hook;
  const existing = copyFromWindow(path);
  setInWindow(path, function (arg) {
    handler(arg);
    if (getType(existing) === 'function') existing(arg);
  }, true);
}

function installHooks() {
  HOOKS.forEach(function (def) {
    const forward = data.eventsEnabled && data[def.param] === true;
    if (def.hook === 'onLoad') {
      installHook('onLoad', function () {
        templateStorage.setItem(KEY_LOADED, true);
        if (templateStorage.getItem(KEY_REVOKE_PENDING)) {
          templateStorage.setItem(KEY_REVOKE_PENDING, false);
          invokeTawk('shutdown');
          templateStorage.setItem(KEY_STOPPED, true);
          log('consent revoked while loading: Tawk_API.shutdown() called');
          return;
        }
        if (forward) pushEvent(def);
        drainPendingCalls();
      });
    } else if (forward) {
      installHook(def.hook, function (arg) { pushEvent(def, arg); });
    }
  });
}

/* ---------- initialization ---------- */

function prepareInit() {
  if (templateStorage.getItem(KEY_CONFIGURED)) return;
  templateStorage.setItem(KEY_CONFIGURED, true);

  setInWindow('Tawk_API', {}, false);

  if (data.visitorEnabled) {
    const visitor = {};
    if (isSet(data.visitorName)) visitor.name = str(data.visitorName);
    if (isSet(data.visitorEmail)) visitor.email = str(data.visitorEmail);
    if (isSet(data.visitorHash)) visitor.hash = str(data.visitorHash);
    setInWindow('Tawk_API.visitor', visitor, true);
    log('visitor data set before loading');
  }
  if (data.autoStartDisabled) {
    templateStorage.setItem(KEY_AUTOSTART_OFF, true);
    setInWindow('Tawk_API.autoStart', false, true);
  }
  if (isSet(data.zIndex)) {
    setInWindow('Tawk_API.customStyle', { zIndex: str(data.zIndex) }, true);
  }
  installHooks();
}

function hasConsent() {
  if (data.consentMode === 'gcm') return isConsentGranted(data.gcmConsentType);
  if (data.consentMode === 'manual') return isTruthyConsent(data.manualConsent);
  return true;
}

function scriptUrl() {
  return 'https://embed.tawk.to/' + encodeUriComponent(str(data.propertyId).trim()) + '/' +
    encodeUriComponent(str(data.widgetId).trim());
}

// Loads the widget, or restarts it after consent was revoked and granted again
function loadOrResume(done) {
  templateStorage.setItem(KEY_REVOKE_PENDING, false);
  if (templateStorage.getItem(KEY_STOPPED)) {
    templateStorage.setItem(KEY_STOPPED, false);
    if (!templateStorage.getItem(KEY_AUTOSTART_OFF)) {
      invokeTawk('start', [{ showWidget: true }]);
      log('consent granted again: Tawk_API.start() called');
    }
    drainPendingCalls();
    if (done) done(true);
    return;
  }
  const url = scriptUrl();
  templateStorage.setItem(KEY_REQUESTED, true);
  // cache token makes sure the script is only injected once per page
  injectScript(url, function () {
    log('widget script loaded', url);
    if (done) done(true);
  }, function () {
    log('ERROR: widget script could not be loaded', url);
    if (done) done(false);
  }, url);
}

function revokeConsent() {
  if (!data.stopOnRevoke || templateStorage.getItem(KEY_STOPPED)) return;
  if (!templateStorage.getItem(KEY_LOADED)) {
    // Tawk_API.shutdown only works after onLoad; the onLoad hook applies it.
    if (templateStorage.getItem(KEY_REQUESTED)) templateStorage.setItem(KEY_REVOKE_PENDING, true);
    return;
  }
  invokeTawk('shutdown');
  templateStorage.setItem(KEY_STOPPED, true);
  log('consent revoked: Tawk_API.shutdown() called');
}

function startInit(done) {
  if (data.consentMode === 'gcm' && !templateStorage.getItem(KEY_LISTENER)) {
    templateStorage.setItem(KEY_LISTENER, true);
    addConsentListener(data.gcmConsentType, function (consentType, granted) {
      if (granted) {
        loadOrResume();
      } else {
        revokeConsent();
      }
    });
  }
  if (hasConsent()) {
    loadOrResume(done);
  } else {
    log('no consent: widget not loaded');
    revokeConsent();
    done(true);
  }
}

/* ---------- actions ---------- */

function buildAttributes() {
  const rows = data.attributes || [];
  const attributes = {};
  let count = 0;
  rows.forEach(function (row) {
    const key = str(row.key).trim();
    if (key === '') return;
    if (!isValidAttributeKey(key)) {
      fail('attribute "' + key + '" skipped: only letters, digits, dashes and underscores (max. ' +
        MAX_NAME_LENGTH + ' characters) are allowed');
      return;
    }
    if (count >= MAX_ATTRIBUTES) {
      fail('attribute "' + key + '" skipped: more than ' + MAX_ATTRIBUTES + ' attributes');
      return;
    }
    const value = str(row.value);
    if (value.length > MAX_ATTRIBUTE_LENGTH) {
      fail('attribute "' + key + '" skipped: value longer than ' + MAX_ATTRIBUTE_LENGTH + ' characters');
      return;
    }
    attributes[key] = value;
    count++;
  });
  if (isSet(data.attributesHash)) attributes.hash = str(data.attributesHash);
  return count > 0 || isSet(data.attributesHash) ? attributes : undefined;
}

function buildEventMetadata() {
  const metadata = {};
  (data.customEventMetadata || []).forEach(function (row) {
    if (!isSet(row.key)) return;
    const key = toEventKey(row.key);
    if (key === undefined) {
      fail('metadata "' + str(row.key).trim() + '" skipped: key must have 1 to ' + MAX_NAME_LENGTH +
        ' letters, digits or dashes');
      return;
    }
    metadata[key] = str(row.value);
  });
  return metadata;
}

function runActions() {
  const command = data.widgetCommandEnabled ? data.widgetCommand : undefined;

  if (command === 'start') callTawk('start', [{ showWidget: true }]);

  if (data.loginEnabled) {
    if (data.loginAction === 'logout') {
      callTawk('logout');
    } else if (isSet(data.loginUserId) && isSet(data.loginHash)) {
      const user = { userId: str(data.loginUserId), hash: str(data.loginHash) };
      if (isSet(data.loginName)) user.name = str(data.loginName);
      if (isSet(data.loginEmail)) user.email = str(data.loginEmail);
      if (isSet(data.loginPhone)) user.phone = str(data.loginPhone);
      callTawk('login', [user]);
    } else {
      fail('login skipped: user ID and hash are required');
    }
  }

  if (data.switchWidgetEnabled) {
    if (isSet(data.switchPropertyId) && isSet(data.switchWidgetId)) {
      callTawk('switchWidget', [{ propertyId: str(data.switchPropertyId), widgetId: str(data.switchWidgetId) }]);
    } else {
      fail('switchWidget skipped: property ID and widget ID are required');
    }
  }

  if (data.attributesEnabled) {
    const attributes = buildAttributes();
    if (attributes) callTawk('setAttributes', [attributes]);
  }

  if (data.addTagsEnabled) {
    const tags = tableToList(data.addTags, 'tag');
    if (tags.length > 0) callTawk('addTags', [tags]);
  }
  if (data.removeTagsEnabled) {
    const tags = tableToList(data.removeTags, 'tag');
    if (tags.length > 0) callTawk('removeTags', [tags]);
  }

  if (data.customEventEnabled) {
    const eventName = toEventKey(data.customEventName);
    if (eventName !== undefined) {
      if (eventName !== str(data.customEventName).trim()) {
        log('event name "' + str(data.customEventName).trim() + '" sent as "' + eventName + '"');
      }
      callTawk('addEvent', [eventName, buildEventMetadata()]);
    } else {
      fail('addEvent skipped: event name must have 1 to ' + MAX_NAME_LENGTH +
        ' letters, digits or dashes', data.customEventName);
    }
  }

  if (command && command !== 'start') {
    callTawk(command);
  }
}

/* ---------- main ---------- */

if (data.initEnabled) prepareInit();
runActions();

if (data.initEnabled) {
  startInit(function (success) {
    if (success && !hasError) {
      data.gtmOnSuccess();
    } else {
      data.gtmOnFailure();
    }
  });
} else {
  drainPendingCalls();
  if (hasError) {
    data.gtmOnFailure();
  } else {
    data.gtmOnSuccess();
  }
}


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "dataLayer"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.visitor"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.autoStart"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.customStyle"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onBeforeLoad"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onLoad"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onStatusChange"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onChatMaximized"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onChatMinimized"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onChatHidden"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onChatStarted"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onChatEnded"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onAgentJoinChat"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onAgentLeaveChat"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onChatSatisfaction"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onPrechatSubmit"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onOfflineSubmit"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onChatMessageVisitor"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onChatMessageAgent"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onChatMessageSystem"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onFileUpload"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onUnreadCountChanged"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onTagsUpdated"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onTranscriptRequest"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.onVisitorNameChanged"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.getStatus"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.start"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.shutdown"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.maximize"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.minimize"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.toggle"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.popup"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.showWidget"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.hideWidget"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.toggleVisibility"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.endChat"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.setAttributes"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.addEvent"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.addTags"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.removeTags"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.login"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.logout"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "Tawk_API.switchWidget"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://embed.tawk.to/*"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_consent",
        "versionId": "1"
      },
      "param": [
        {
          "key": "consentTypes",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "analytics_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "functionality_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "personalization_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "security_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_user_data"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_personalization"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_template_storage",
        "versionId": "1"
      },
      "param": []
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Init sets configuration before loading and reports success
  code: |-
    runCode(initData);

    assertThat(injected).isEqualTo(['https://embed.tawk.to/prop123/widgetA']);
    assertThat(win.Tawk_API.visitor).isEqualTo({name: 'Jane', email: 'jane@example.com', hash: 'h4sh'});
    assertThat(win.Tawk_API.autoStart).isEqualTo(false);
    assertThat(win.Tawk_API.customStyle).isEqualTo({zIndex: '1000'});
    assertApi('gtmOnSuccess').wasCalled();
    assertApi('gtmOnFailure').wasNotCalled();
- name: Init reports failure if the widget script cannot be loaded
  code: |-
    mock('injectScript', function (url, onSuccess, onFailure) {
      onFailure();
    });

    runCode(initData);

    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
- name: Only selected hooks are installed, onLoad always
  code: |-
    runCode(initData);

    assertThat(!!win.Tawk_API.onLoad).isEqualTo(true);
    assertThat(!!win.Tawk_API.onChatStarted).isEqualTo(true);
    assertThat(!!win.Tawk_API.onOfflineSubmit).isEqualTo(true);
    assertThat(!!win.Tawk_API.onChatMessageVisitor).isEqualTo(false);
- name: Hook events reach the dataLayer without personal data
  code: |-
    runCode(initData);

    win.Tawk_API.onChatStarted();
    win.Tawk_API.onOfflineSubmit({name: 'Jane', email: 'jane@example.com', message: 'Hi', questions: []});
    win.Tawk_API.onPrechatSubmit([{label: 'Email', answer: 'jane@example.com'}]);
    win.Tawk_API.onStatusChange('online');
    win.Tawk_API.onChatSatisfaction(1);
    win.Tawk_API.onAgentJoinChat({name: 'Agent Smith', position: 'Support', image: 'x.png', id: 'a-7'});
    win.Tawk_API.onUnreadCountChanged(2);

    assertThat(dataLayer).isEqualTo([
      {event: 'tawk_chat_started', tawk_hook: 'onChatStarted'},
      {event: 'tawk_offline_submit', tawk_hook: 'onOfflineSubmit'},
      {event: 'tawk_prechat_submit', tawk_hook: 'onPrechatSubmit'},
      {event: 'tawk_status_change', tawk_hook: 'onStatusChange', tawk_status: 'online'},
      {event: 'tawk_chat_satisfaction', tawk_hook: 'onChatSatisfaction', tawk_satisfaction: 1},
      {event: 'tawk_agent_join_chat', tawk_hook: 'onAgentJoinChat', tawk_agent_id: 'a-7'},
      {event: 'tawk_unread_count_changed', tawk_hook: 'onUnreadCountChanged', tawk_unread_count: 2}
    ]);
- name: Custom event prefix
  code: |-
    initData.eventPrefix = 'chat_';

    runCode(initData);
    win.Tawk_API.onChatEnded();

    assertThat(dataLayer).isEqualTo([{event: 'chat_chat_ended', tawk_hook: 'onChatEnded'}]);
- name: A hook function set by the page is still called
  code: |-
    let pageHookCalls = 0;
    win.Tawk_API = {onChatStarted: function () { pageHookCalls++; }};

    runCode(initData);
    win.Tawk_API.onChatStarted();

    assertThat(pageHookCalls).isEqualTo(1);
    assertThat(dataLayer).isEqualTo([{event: 'tawk_chat_started', tawk_hook: 'onChatStarted'}]);
- name: Without events enabled only the internal onLoad hook is installed
  code: |-
    initData.eventsEnabled = false;

    runCode(initData);
    win.Tawk_API.onLoad();

    assertThat(!!win.Tawk_API.onChatStarted).isEqualTo(false);
    assertThat(dataLayer).isEqualTo([]);
- name: Actions are buffered until onLoad and run in documented order
  code: |-
    initData.loginEnabled = true;
    initData.loginAction = 'login';
    initData.loginUserId = 'u-1';
    initData.loginHash = 'abc';
    initData.attributesEnabled = true;
    initData.attributes = [{key: 'plan', value: 'pro'}];
    initData.addTagsEnabled = true;
    initData.addTags = [{tag: 'vip'}];
    initData.customEventEnabled = true;
    initData.customEventName = 'quote';
    initData.customEventMetadata = [{key: 'step', value: '2'}];
    initData.widgetCommandEnabled = true;
    initData.widgetCommand = 'maximize';

    runCode(initData);
    assertThat(tawkCalls).isEqualTo([]);

    win.Tawk_API.onLoad();
    assertThat(tawkCalls).isEqualTo([
      ['login', {userId: 'u-1', hash: 'abc'}],
      ['setAttributes', {plan: 'pro'}],
      ['addTags', ['vip']],
      ['addEvent', 'quote', {step: '2'}],
      ['maximize']
    ]);
    assertThat(tawkCallbacks).isEqualTo(4);
    assertThat(dataLayer).isEqualTo([{event: 'tawk_load', tawk_hook: 'onLoad'}]);
- name: Actions run immediately when the widget is already loaded
  code: |-
    widgetLoaded = true;

    runCode({widgetCommandEnabled: true, widgetCommand: 'start', removeTagsEnabled: true,
      removeTags: [{tag: 'lead'}]});

    assertThat(tawkCalls).isEqualTo([['start', {showWidget: true}], ['removeTags', ['lead']]]);
    assertApi('gtmOnSuccess').wasCalled();
- name: Invalid attributes are skipped and fail the tag
  code: |-
    widgetLoaded = true;

    runCode({attributesEnabled: true, attributes: [{key: 'bad key', value: 'x'}, {key: 'ok', value: 'y'}]});

    assertThat(tawkCalls).isEqualTo([['setAttributes', {ok: 'y'}]]);
    assertApi('gtmOnFailure').wasCalled();
- name: Attribute keys allow underscores up to 50 characters
  code: |-
    widgetLoaded = true;
    const long = '12345678901234567890123456789012345678901234567890';

    runCode({attributesEnabled: true, attributes: [{key: 'utm_source', value: 'x'}, {key: long, value: 'y'},
      {key: long + '1', value: 'z'}]});

    assertThat(tawkCalls[0][1]).isEqualTo({utm_source: 'x', '12345678901234567890123456789012345678901234567890': 'y'});
    assertApi('gtmOnFailure').wasCalled();
- name: Event name and metadata keys are converted to dashes
  code: |-
    widgetLoaded = true;

    runCode({customEventEnabled: true, customEventName: 'add_to_cart', customEventMetadata: [
      {key: 'item_id', value: 'A-1'}, {key: 'page type', value: 'pdp'}]});

    assertThat(tawkCalls).isEqualTo([['addEvent', 'add-to-cart', {'item-id': 'A-1', 'page-type': 'pdp'}]]);
    assertApi('gtmOnSuccess').wasCalled();
- name: Invalid event name or metadata key is skipped and fails the tag
  code: |-
    widgetLoaded = true;

    runCode({customEventEnabled: true, customEventName: 'größe', customEventMetadata: []});
    runCode({customEventEnabled: true, customEventName: 'ok', customEventMetadata: [{key: 'ä', value: '1'},
      {key: 'b', value: '2'}]});
    runCode({customEventEnabled: true, customEventName: '123456789012345678901234567890123456789012345678901',
      customEventMetadata: []});

    assertThat(tawkCalls).isEqualTo([['addEvent', 'ok', {b: '2'}]]);
    assertApi('gtmOnFailure').wasCalled();
- name: Login without hash is not sent
  code: |-
    widgetLoaded = true;

    runCode({loginEnabled: true, loginAction: 'login', loginUserId: 'u-1'});

    assertThat(tawkCalls).isEqualTo([]);
    assertApi('gtmOnFailure').wasCalled();
- name: GCM without consent does not load, granted later loads via listener
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    let listener;
    mock('isConsentGranted', function (type) {
      return false;
    });
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });

    runCode(initData);
    assertThat(injected).isEqualTo([]);
    assertApi('gtmOnSuccess').wasCalled();

    listener('analytics_storage', true);
    assertThat(injected).isEqualTo(['https://embed.tawk.to/prop123/widgetA']);
- name: Manual consent false does not load widget
  code: |-
    initData.consentMode = 'manual';
    initData.manualConsent = 'false';

    runCode(initData);

    assertThat(injected).isEqualTo([]);
- name: Revoked consent shuts widget down, granted again restarts it
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    initData.autoStartDisabled = false;
    let listener;
    mock('isConsentGranted', function (type) {
      return true;
    });
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });

    runCode(initData);
    win.Tawk_API.onLoad();
    listener('analytics_storage', false);
    runCode({widgetCommandEnabled: true, widgetCommand: 'maximize'});
    assertThat(tawkCalls).isEqualTo([['shutdown']]);

    listener('analytics_storage', true);
    assertThat(tawkCalls).isEqualTo([['shutdown'], ['start', {showWidget: true}], ['maximize']]);
- name: Consent revoked while loading shuts widget down on onLoad
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    initData.autoStartDisabled = false;
    let listener;
    mock('isConsentGranted', function (type) {
      return true;
    });
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });

    runCode(initData);
    listener('analytics_storage', false);
    assertThat(tawkCalls).isEqualTo([]);

    win.Tawk_API.onLoad();
    assertThat(tawkCalls).isEqualTo([['shutdown']]);
    assertThat(dataLayer.length).isEqualTo(0);

    listener('analytics_storage', true);
    assertThat(tawkCalls).isEqualTo([['shutdown'], ['start', {showWidget: true}]]);
- name: Consent revoked and granted again while loading keeps widget running
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    let listener;
    mock('isConsentGranted', function (type) {
      return true;
    });
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });

    runCode(initData);
    listener('analytics_storage', false);
    listener('analytics_storage', true);
    win.Tawk_API.onLoad();

    assertThat(tawkCalls).isEqualTo([]);
    assertThat(dataLayer[0].event).isEqualTo('tawk_load');
setup: |-
  // templateStorage is shared per page; every scenario starts without state
  const templateStorage = require('templateStorage');
  templateStorage.clear();

  let win = {};
  let dataLayer = [];
  let injected = [];
  let tawkCalls = [];
  let tawkCallbacks = 0;
  let widgetLoaded = false;

  const initData = {
    initEnabled: true,
    propertyId: 'prop123',
    widgetId: 'widgetA',
    consentMode: 'none',
    stopOnRevoke: true,
    autoStartDisabled: true,
    zIndex: '1000',
    visitorEnabled: true,
    visitorName: 'Jane',
    visitorEmail: 'jane@example.com',
    visitorHash: 'h4sh',
    eventsEnabled: true,
    eventPrefix: 'tawk_',
    evLoad: true,
    evStatusChange: true,
    evChatStarted: true,
    evChatEnded: true,
    evAgentJoinChat: true,
    evChatSatisfaction: true,
    evPrechatSubmit: true,
    evOfflineSubmit: true,
    evMessageVisitor: false,
    evUnreadCountChanged: true
  };

  const getType = require('getType');

  // Simulated Tawk_API methods: they record calls and count result callbacks.
  const tawkMethod = function (name) {
    return function (a, b, c) {
      const call = [name];
      const args = [a, b, c];
      for (let i = 0; i < args.length; i++) {
        if (args[i] === undefined) break;
        if (i === args.length - 1 || args[i + 1] === undefined) {
          if (getType(args[i]) === 'function') {
            tawkCallbacks++;
            break;
          }
        }
        call.push(args[i]);
      }
      tawkCalls.push(call);
    };
  };
  const getPath = function (path) {
    const parts = path.split('.');
    let obj = win;
    for (let i = 0; i < parts.length; i++) {
      if (obj === undefined || obj === null) return undefined;
      obj = obj[parts[i]];
    }
    return obj;
  };

  mock('setInWindow', function (path, value, override) {
    const parts = path.split('.');
    let obj = win;
    for (let i = 0; i < parts.length - 1; i++) {
      if (obj[parts[i]] === undefined) return false;
      obj = obj[parts[i]];
    }
    const last = parts[parts.length - 1];
    if (!override && obj[last] !== undefined) return false;
    obj[last] = value;
    return true;
  });

  mock('copyFromWindow', function (path) {
    return getPath(path);
  });

  mock('callInWindow', function (path, a, b, c) {
    if (path === 'Tawk_API.getStatus') return widgetLoaded ? 'online' : undefined;
    const method = path.split('.')[1];
    tawkMethod(method)(a, b, c);
  });

  mock('createQueue', function (name) {
    return function (obj) {
      dataLayer.push(obj);
    };
  });

  mock('injectScript', function (url, onSuccess, onFailure, cacheToken) {
    injected.push(url);
    onSuccess();
  });


___NOTES___

Created on 05.12.2026, 18:42:01


