final dynamic sampleComplaintFlows = {
  "name": "COMPLAINTS",
  "flows": [
    {
      "body": [
        {
          "format": "row",
          "children": [
            {
              "type": "template",
              "label": "COMPLAINT_INBOX_SEARCH_LABEL",
              "format": "actionPopup",
              "fieldName": "searchComplaints",
              "properties": {
                "icon": "Search",
                "size": "medium",
                "type": "tertiary",
                "suffixIcon": "Search",
                "popupConfig": {
                  "onOpenAction": [
                    {
                      "actionType": "CLEAR_STATE",
                      "properties": {
                        "name": "pgrService",
                        "filterKeys": [
                          "serviceRequestId",
                          "mobileNumber"
                        ],
                        "widgetKeys": [
                          "complaintNumber",
                          "mobileNumber"
                        ],
                        "triggerSearch": true
                      }
                    }
                  ],
                  "body": [
                    {
                      "type": "template",
                      "label": "COMPLAINT_INBOX_SEARCH_COMPLAINT_NUMBER_LABEL",
                      "format": "textInput",
                      "fieldName": "complaintNumber"
                    },
                    {
                      "type": "template",
                      "label": "COMPLAINT_INBOX_SEARCH_MOBILE_NUMBER_LABEL",
                      "format": "mobileNumber",
                      "fieldName": "mobileNumber",
                      "validations": [
                        {
                          "type": "minLength",
                          "value": 11,
                          "message": "MOBILE_LENGTH_11_DIGITS"
                        },
                        {
                          "type": "maxLength",
                          "value": 11,
                          "message": "MOBILE_LENGTH_11_DIGITS"
                        }
                      ]
                    }
                  ],
                  "type": "default",
                  "title": "COMPLAINT_INBOX_SEARCH_LABEL",
                  "titleIcon": "Search",
                  "footerActions": [
                    {
                      "type": "template",
                      "label": "COMPLAINT_INBOX_SEARCH_SECONDARY_ACTION_LABEL",
                      "format": "button",
                      "onAction": [
                        {
                          "actionType": "CLEAR_STATE",
                          "properties": {
                            "name": "pgrService",
                            "filterKeys": [
                              "serviceRequestId",
                              "mobileNumber"
                            ],
                            "widgetKeys": [
                              "complaintNumber",
                              "mobileNumber"
                            ],
                            "triggerSearch": true
                          }
                        }
                      ],
                      "fieldName": "cancel",
                      "properties": {
                        "size": "large",
                        "type": "secondary",
                        "mainAxisSize": "max"
                      }
                    },
                    {
                      "type": "template",
                      "label": "COMPLAINT_INBOX_SEARCH_PRIMARY_ACTION_LABEL",
                      "format": "button",
                      "onAction": [
                        {
                          "actionType": "CLEAR_STATE",
                          "properties": {
                            "name": "pgrService",
                            "filterKeys": [
                              "serviceRequestId",
                              "mobileNumber"
                            ]
                          }
                        },
                        {
                          "actionType": "CLOSE_POPUP",
                          "properties": {
                            "parentScreenKey": "complaintInbox"
                          }
                        },
                        {
                          "actionType": "SEARCH_EVENT",
                          "properties": {
                            "data": [
                              {
                                "key": "serviceRequestId",
                                "root": "pgrService",
                                "value": "{{complaintNumber}}",
                                "operation": "contains"
                              },
                              {
                                "key": "mobileNumber",
                                "root": "pgrComplainant",
                                "value": "{{mobileNumber}}",
                                "operation": "contains"
                              }
                            ],
                            "name": "pgrService"
                          }
                        }
                      ],
                      "fieldName": "search",
                      "properties": {
                        "size": "large",
                        "type": "primary",
                        "mainAxisSize": "max"
                      }
                    }
                  ],
                  "showCloseButton": true,
                  "barrierDismissible": true
                }
              }
            },
            {
              "type": "template",
              "label": "COMPLAINT_INBOX_FILTER_LABEL",
              "format": "actionPopup",
              "fieldName": "complaintsFilter",
              "properties": {
                "icon": "FilterAlt",
                "size": "medium",
                "type": "tertiary",
                "suffixIcon": "FilterAlt",
                "popupConfig": {
                  "body": [
                    {
                      "data": [
                        {
                          "code": "ASSIGN_TO_ALL",
                          "name": "ASSIGN_TO_ALL"
                        },
                        {
                          "code": "ASSIGN_TO_ME",
                          "name": "ASSIGN_TO_ME"
                        }
                      ],
                      "type": "template",
                      "format": "radioList",
                      "fieldName": "assignTo"
                    },
                    {
                      "type": "template",
                      "label": "COMPLAINT_INBOX_FILTER_COMPLAINT_TYPE_LABEL",
                      "format": "dropdownTemplate",
                      "fieldName": "complaintType",
                      "valueKey": "code",
                      "enums": [
                        {
                          "code": "TechnicalIssues",
                          "name": "Technical Issues"
                        },
                        {
                          "code": "PerformanceIssues",
                          "name": "Performance Issues"
                        },
                        {
                          "code": "StockIssues",
                          "name": "Stock Issues"
                        },
                        {
                          "code": "AppMalfunctionIssues",
                          "name": "App Malfunction Issues"
                        },
                        {
                          "code": "DataReconciliationIssues",
                          "name": "Data Reconciliation Issues"
                        },
                        {
                          "code": "AttendanceIssues",
                          "name": "Attendance Issues"
                        },
                        {
                          "code": "Others",
                          "name": "Others"
                        }
                      ]
                    },
                    {
                      "type": "template",
                      "enums": "{{fn:getUniqueLocalities(contextData)}}",
                      "label": "COMPLAINT_INBOX_FILTER_LOCALITY_TYPE_LABEL",
                      "format": "dropdownTemplate",
                      "valueKey": "code",
                      "fieldName": "locality"
                    }
                  ],
                  "type": "default",
                  "title": "COMPLAINT_INBOX_FILTER_LABEL",
                  "titleIcon": "FilterAlt",
                  "footerActions": [
                    {
                      "type": "template",
                      "label": "COMPLAINT_INBOX_FILTER_PRIMARY_ACTION_LABEL",
                      "format": "button",
                      "onAction": [
                        {
                          "actionType": "CLOSE_POPUP",
                          "properties": {}
                        },
                        {
                          "actionType": "SEARCH_EVENT",
                          "properties": {
                            "data": [
                              {
                                "key": "name",
                                "root": "pgrComplainant",
                                "value": "{{singleton.loggedInUser.name}}",
                                "applyIf": "{{ assignTo }} == ASSIGN_TO_ME",
                                "operation": "equals"
                              },
                              {
                                "key": "serviceCode",
                                "value": "{{complaintType}}",
                                "applyIf": "{{complaintType}} != null",
                                "operation": "equals"
                              },
                              {
                                "key": "localityBoundaryCode",
                                "root": "address",
                                "value": "{{locality}}",
                                "applyIf": "{{locality}} != null",
                                "operation": "equals"
                              }
                            ],
                            "name": "pgrService"
                          }
                        }
                      ],
                      "fieldName": "filter",
                      "properties": {
                        "size": "large",
                        "type": "primary",
                        "mainAxisSize": "max"
                      }
                    }
                  ],
                  "showCloseButton": true,
                  "barrierDismissible": true
                }
              }
            },
            {
              "type": "template",
              "label": "COMPLAINT_INBOX_SORT_LABEL",
              "format": "actionPopup",
              "fieldName": "sortComplaints",
              "properties": {
                "icon": "SortSvg",
                "size": "medium",
                "type": "tertiary",
                "suffixIcon": "SortSvg",
                "popupConfig": {
                  "body": [
                    {
                      "data": [
                        {
                          "code": "LATEST_FIRST",
                          "name": "COMPLAINT_INBOX_SORT_LATEST_FIRST"
                        },
                        {
                          "code": "LATEST_LAST",
                          "name": "COMPLAINT_INBOX_SORT_LATEST_LAST"
                        }
                      ],
                      "type": "template",
                      "format": "radioList",
                      "fieldName": "sortBy"
                    }
                  ],
                  "type": "default",
                  "title": "COMPLAINT_INBOX_SORT_POPUP_LABEL",
                  "titleIcon": "SortSvg",
                  "footerActions": [
                    {
                      "type": "template",
                      "label": "COMPLAINT_INBOX_SORT_PRIMARY_ACTION_LABEL",
                      "format": "button",
                      "onAction": [
                        {
                          "actionType": "CLOSE_POPUP",
                          "properties": {}
                        },
                        {
                          "actionType": "SEARCH_EVENT",
                          "properties": {
                            "data": [
                              {
                                "key": "tenantId",
                                "value": "{{singleton.selectedProject.tenantId}}",
                                "operation": "equals"
                              }
                            ],
                            "name": "pgrService",
                            "orderBy": {
                              "field": "auditCreatedTime",
                              "order": "{{ sortBy }} == LATEST_FIRST ? desc : asc"
                            }
                          }
                        }
                      ],
                      "fieldName": "sort",
                      "properties": {
                        "size": "large",
                        "type": "primary",
                        "mainAxisSize": "max"
                      }
                    }
                  ],
                  "showCloseButton": true,
                  "barrierDismissible": true
                }
              }
            }
          ],
          "properties": {
            "mainAxisSize": "max",
            "mainAxisAlignment": "spaceBetween"
          }
        },
        {
          "data": "ComplaintWrapper",
          "type": "template",
          "child": {
            "type": "template",
            "format": "card",
            "children": [
              {
                "data": [
                  {
                    "key": "COMPLAINT_INBOX_COMPLAINT_NUMBER",
                    "value": "{{item.PgrServiceModel.serviceRequestId}}",
                    "defaultValue": "Not generated (Sync required)"
                  },
                  {
                    "key": "COMPLAINT_INBOX_COMPLAINT_TYPE",
                    "value": "{{item.PgrServiceModel.serviceCode}}"
                  },
                  {
                    "key": "COMPLAINT_INBOX_COMPLAINT_DATE",
                    "value": "{{fn:formatDate(item.PgrServiceModel.auditDetails.createdTime, 'date', dd MMM yyyy)}}"
                  },
                  {
                    "key": "COMPLAINT_INBOX_COMPLAINT_AREA",
                    "value": "{{item.PgrServiceModel.address.locality.code}}"
                  },
                  {
                    "key": "COMPLAINT_INBOX_COMPLAINT_STATUS",
                    "value": "{{item.PgrServiceModel.applicationStatus}}"
                  }
                ],
                "type": "template",
                "format": "labelPairList",
                "fieldName": "labelPairComplaint"
              },
              {
                "type": "template",
                "label": "OPEN",
                "format": "button",
                "onAction": [
                  {
                    "actionType": "NAVIGATION",
                    "properties": {
                      "data": [
                        {
                          "key": "clientReferenceId",
                          "value": "{{ item.PgrServiceModel.clientReferenceId }}"
                        }
                      ],
                      "name": "complaintView",
                      "type": "TEMPLATE"
                    }
                  }
                ],
                "fieldName": "viewDetails",
                "properties": {
                  "size": "large",
                  "type": "secondary",
                  "mainAxisSize": "max",
                  "mainAxisAlignment": "center"
                }
              }
            ]
          },
          "format": "listView",
          "fieldName": "listView"
        }
      ],
      "name": "complaintInbox",
      "footer": [
        {
          "type": "template",
          "label": "FILE COMPLAINT",
          "format": "button",
          "onAction": [
            {
              "actionType": "NAVIGATION",
              "properties": {
                "name": "COMPLAINT_CREATE",
                "type": "FORM"
              }
            }
          ],
          "fieldName": "fileComplaint",
          "properties": {
            "size": "large",
            "type": "primary",
            "mainAxisSize": "max"
          }
        }
      ],
      "heading": "COMPLAINTS INBOX",
      "screenType": "TEMPLATE"
    },
    {
      "name": "COMPLAINT_CREATE",
      "pages": [
        {
          "page": "complaintType",
          "type": "object",
          "label": "COMPLAINT TYPE",
          "order": 1,
          "properties": [
            {
              "type": "string",
              "label": "Select your complaint type",
              "fieldName": "complaintType",
              "format": "radio",
              "mandatory": true,
              "enums": [
                {
                  "code": "TechnicalIssues",
                  "name": "Technical Issues"
                },
                {
                  "code": "PerformanceIssues",
                  "name": "Performance Issues"
                },
                {
                  "code": "StockIssues",
                  "name": "Stock Issues"
                },
                {
                  "code": "AppMalfunctionIssues",
                  "name": "App Malfunction Issues"
                },
                {
                  "code": "DataReconciliationIssues",
                  "name": "Data Reconciliation Issues"
                },
                {
                  "code": "AttendanceIssues",
                  "name": "Attendance Issues"
                },
                {
                  "code": "Others",
                  "name": "Others"
                }
              ],
              "validations": [
                {
                  "type": "required",
                  "value": true,
                  "message": "Complaint type is required"
                }
              ]
            }
          ],
          "actionLabel": "NEXT"
        },
        {
          "page": "complaintDetails",
          "type": "object",
          "label": "COMPLAINT DETAILS",
          "order": 2,
          "navigateTo": {
            "name": "complaintAcknowledgement",
            "type": "template"
          },
          "properties": [
            {
              "type": "date",
              "label": "Date of complaint",
              "fieldName": "complaintDate",
              "format": "date",
              "mandatory": true,
              "validations": [
                {
                  "type": "required",
                  "value": true,
                  "message": "Complaint date is required"
                }
              ]
            },
            {
              "type": "string",
              "label": "Describe the issue",
              "fieldName": "issueDescription",
              "format": "textArea",
              "mandatory": true,
              "validations": [
                {
                  "type": "required",
                  "value": true,
                  "message": "Issue description is required"
                }
              ]
            },
            {
              "type": "string",
              "label": "Complainant's name",
              "fieldName": "complainantName",
              "format": "text",
              "mandatory": true,
              "validations": [
                {
                  "type": "required",
                  "value": true,
                  "message": "Name is required"
                }
              ]
            },
            {
              "type": "string",
              "label": "Complainant's number",
              "fieldName": "complainantNumber",
              "format": "mobileNumber",
              "mandatory": true,
              "validations": [
                {
                  "type": "required",
                  "value": true,
                  "message": "Phone number is required"
                },
                {
                  "type": "minLength",
                  "value": 11,
                  "message": "Phone number should be 11 digits"
                },
                {
                  "type": "maxLength",
                  "value": 11,
                  "message": "Phone number should be 11 digits"
                }
              ]
            },
            {
              "type": "string",
              "label": "Supervisor's contact number",
              "fieldName": "supervisorContactNumber",
              "format": "mobileNumber",
              "validations": [
                {
                  "type": "minLength",
                  "value": 11,
                  "message": "Phone number should be 11 digits"
                },
                {
                  "type": "maxLength",
                  "value": 11,
                  "message": "Phone number should be 11 digits"
                }
              ]
            },
            {
              "type": "string",
              "label": "Describe the issue",
              "fieldName": "complaintDescription",
              "format": "textArea",
              "mandatory": true,
              "validations": [
                {
                  "type": "required",
                  "value": true,
                  "message": "Complaint description is required"
                }
              ]
            }
          ],
          "actionLabel": "SUBMIT COMPLAINT"
        }
      ],
      "version": 1,
      "screenType": "FORM",
      "onAction": [
        {
          "actionType": "FETCH_TRANSFORMER_CONFIG",
          "properties": {
            "configName": "complaintRegistration"
          }
        },
        {
          "actionType": "CREATE_EVENT",
          "properties": {
            "entity": ""
          }
        },
        {
          "actionType": "NAVIGATION",
          "properties": {
            "data": [
              {
                "key": "complaintClientReferenceId",
                "value": "{{contextData.entities.PgrServiceModel.clientReferenceId}}"
              }
            ],
            "name": "complaintAcknowledgement",
            "type": "TEMPLATE"
          }
        }
      ]
    },
    {
      "body": [
        {
          "type": "template",
          "label": "Complaint Submitted",
          "format": "panelCard",
          "heading": "Complaint Submitted",
          "fieldName": "complaintSuccess",
          "properties": {
            "type": "success"
          },
          "description": "The complaint has been registered successfully and sent to the concerned person.",
          "primaryAction": {
            "type": "template",
            "label": "Go Back To Home",
            "format": "button",
            "onAction": [
              {
                "actionType": "NAVIGATION",
                "properties": {
                  "name": "HOME",
                  "type": "HOME"
                }
              }
            ],
            "fieldName": "backToHome",
            "properties": {
              "type": "primary"
            }
          }
        }
      ],
      "name": "complaintAcknowledgement",
      "screenType": "TEMPLATE"
    },
    {
      "body": [
        {
          "type": "template",
          "format": "card",
          "children": [
            {
              "data": [
                {
                  "key": "Complaint Number",
                  "value": "{{contextData.0.PgrServiceModel.serviceRequestId}}"
                },
                {
                  "key": "Complaint Type",
                  "value": "{{contextData.0.PgrServiceModel.serviceCode}}"
                },
                {
                  "key": "Complaint Date",
                  "value": "{{fn:formatDate(contextData.0.PgrServiceModel.auditDetails.createdTime, 'date', dd MMM yyyy)}}"
                },
                {
                  "key": "Area",
                  "value": "{{contextData.0.PgrServiceModel.address.locality.code}}"
                },
                {
                  "key": "Complainant Contact",
                  "value": "{{contextData.0.PgrServiceModel.user.mobileNumber}}"
                },
                {
                  "key": "Status",
                  "value": "{{contextData.0.PgrServiceModel.applicationStatus}}"
                },
                {
                  "key": "Description",
                  "value": "{{contextData.0.PgrServiceModel.description}}"
                }
              ],
              "type": "template",
              "format": "labelPairList",
              "fieldName": "complaintsLabelPair"
            }
          ]
        }
      ],
      "name": "complaintView",
      "footer": [
        {
          "type": "template",
          "label": "CLOSE",
          "format": "button",
          "onAction": [
            {
              "actionType": "NAVIGATION",
              "properties": {
                "name": "complaintInbox",
                "type": "TEMPLATE"
              }
            }
          ],
          "fieldName": "close",
          "properties": {
            "size": "large",
            "type": "primary",
            "mainAxisSize": "max"
          }
        }
      ],
      "heading": "COMPLAINT DETAILS",
      "screenType": "TEMPLATE"
    }
  ],
  "order": 4,
  "active": true,
  "project": "Oncho",
  "version": 1,
  "disabled": false,
  "isSelected": true,
  "initialPage": "complaintInbox"
};