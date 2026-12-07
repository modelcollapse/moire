{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 8,
   "minor": 1,
   "revision": 7,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   34.0,
   79.0,
   867.0,
   911.0
  ],
  "bglocked": 0,
  "openinpresentation": 0,
  "default_fontsize": 12.0,
  "default_fontface": 0,
  "default_fontname": "Arial",
  "gridonopen": 1,
  "gridsize": [
   15.0,
   15.0
  ],
  "gridsnaponopen": 1,
  "objectsnaponopen": 1,
  "statusbarvisible": 2,
  "toolbarvisible": 1,
  "lefttoolbarpinned": 0,
  "toptoolbarpinned": 0,
  "righttoolbarpinned": 0,
  "bottomtoolbarpinned": 0,
  "toolbars_unpinned_last_save": 0,
  "tallnewobj": 0,
  "boxanimatetime": 200,
  "enablehscroll": 1,
  "enablevscroll": 1,
  "devicewidth": 0.0,
  "description": "",
  "digest": "",
  "tags": "",
  "style": "",
  "subpatcher_template": "",
  "assistshowspatchername": 0,
  "boxes": [
   {
    "box": {
     "id": "obj-593",
     "maxclass": "newobj",
     "numinlets": 3,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      583.562467546463,
      289.16189965605736,
      52.0,
      22.0
     ],
     "saved_object_attributes": {
      "basictuning": 440,
      "followglobaltempo": 0,
      "formantcorrection": 0,
      "loopend": [
       0.0,
       "ms"
      ],
      "loopstart": [
       0.0,
       "ms"
      ],
      "mode": "basic",
      "originallength": [
       0.0,
       "ticks"
      ],
      "originaltempo": 120.0,
      "phase": [
       0.0,
       "ticks"
      ],
      "pitchcorrection": 0,
      "quality": "basic",
      "timestretch": [
       0
      ]
     },
     "text": "groove~"
    }
   },
   {
    "box": {
     "id": "obj-592",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "bang"
     ],
     "patching_rect": [
      574.5065589249134,
      249.31505036354065,
      47.0,
      22.0
     ],
     "saved_object_attributes": {
      "basictuning": 440,
      "followglobaltempo": 0,
      "formantcorrection": 0,
      "mode": "basic",
      "originallength": [
       0.0,
       "ticks"
      ],
      "originaltempo": 120.0,
      "pitchcorrection": 0,
      "quality": "basic",
      "timestretch": [
       0
      ]
     },
     "text": "sfplay~"
    }
   },
   {
    "box": {
     "id": "obj-591",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "bang"
     ],
     "patching_rect": [
      574.5065589249134,
      215.06847751140594,
      38.0,
      22.0
     ],
     "text": "play~"
    }
   },
   {
    "box": {
     "id": "obj-589",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      774.7077568287277,
      999.0855464223206,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-590",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      774.7077568287277,
      1034.2422929108143,
      53.40449249744415,
      22.0
     ],
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-582",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      394.5205192565918,
      689.0410457849503,
      50.0,
      22.0
     ],
     "text": "7"
    }
   },
   {
    "box": {
     "id": "obj-579",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      9.99999850988388,
      1104.7480443301974,
      56.0,
      22.0
     ],
     "restore": {
      "gBPM": [
       122
      ],
      "live.gain~[1]": [
       1.811023592948914
      ],
      "live.gain~[2]": [
       0.0
      ],
      "live.gain~[3]": [
       0.0
      ],
      "live.gain~[4]": [
       0.0
      ],
      "live.gain~[5]": [
       -7.387968548795975
      ],
      "live.gain~[6]": [
       -12.997895095526687
      ],
      "live.gain~[7]": [
       -20.485450451600705
      ],
      "live.gain~[8]": [
       0.0
      ],
      "m1": [
       12
      ],
      "m2": [
       5
      ],
      "m3": [
       10
      ],
      "t1": [
       1
      ],
      "t2": [
       1
      ],
      "t3": [
       0
      ],
      "t4": [
       0
      ]
     },
     "text": "autopattr",
     "varname": "u093009934"
    }
   },
   {
    "box": {
     "bubblesize": 20,
     "id": "obj-549",
     "maxclass": "preset",
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "preset",
      "int",
      "preset",
      "int"
     ],
     "patching_rect": [
      9.99999850988388,
      1023.7978380504428,
      642.2222480773926,
      66.66666793823242
     ],
     "pattrstorage": "brain"
    }
   },
   {
    "box": {
     "id": "obj-547",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      83.17699790000916,
      1104.7480443301974,
      103.0,
      22.0
     ],
     "saved_object_attributes": {
      "client_rect": [
       1057,
       45,
       1440,
       407
      ],
      "parameter_enable": 0,
      "parameter_mappable": 0,
      "storage_rect": [
       583,
       69,
       1034,
       197
      ]
     },
     "text": "pattrstorage brain",
     "varname": "brain"
    }
   },
   {
    "box": {
     "id": "obj-540",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      389.7618774473667,
      594.2489565610886,
      50.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-538",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      385.78965082764626,
      740.0839736345589,
      34.0,
      22.0
     ],
     "text": "sel 0"
    }
   },
   {
    "box": {
     "id": "obj-536",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      350.78965082764626,
      770.164053428489,
      24.0,
      24.0
     ],
     "style": "Audiomix"
    }
   },
   {
    "box": {
     "id": "obj-537",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      350.78965082764626,
      801.6247300985634,
      54.0,
      22.0
     ],
     "style": "Audiomix",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-535",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      360.78965082764626,
      649.9074874404251,
      48.0,
      22.0
     ],
     "style": "Audiomix",
     "text": "% 13"
    }
   },
   {
    "box": {
     "id": "obj-534",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      307.61112254858017,
      883.4575789570808,
      47.0,
      22.0
     ],
     "text": "send G"
    }
   },
   {
    "box": {
     "id": "obj-533",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "signal",
      "signal",
      "bang"
     ],
     "patching_rect": [
      1167.5379626443982,
      134.44445085525513,
      99.0,
      22.0
     ],
     "text": "play~ sampleG 2"
    }
   },
   {
    "box": {
     "id": "obj-387",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      901.8175529913815,
      703.8851122260094,
      93.0,
      22.0
     ],
     "style": "default",
     "text": "receive mCount"
    }
   },
   {
    "box": {
     "id": "obj-388",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1264.0249688509957,
      925.9256466031075,
      45.0,
      22.0
     ],
     "style": "default",
     "text": "send F"
    }
   },
   {
    "box": {
     "id": "obj-389",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      852.9416391138093,
      706.2184484601021,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-391",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1007.1944479230897,
      703.8851122260094,
      50.0,
      22.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-397",
     "maxclass": "newobj",
     "numinlets": 5,
     "numoutlets": 4,
     "outlettype": [
      "int",
      "",
      "",
      "int"
     ],
     "patching_rect": [
      901.8175529913815,
      739.2536032795906,
      75.0,
      22.0
     ],
     "style": "default",
     "text": "counter 1 32"
    }
   },
   {
    "box": {
     "id": "obj-403",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1705.0249682549493,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-404",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1705.0249682549493,
      883.4575789570808,
      22.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-405",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1705.0249682549493,
      859.4575789570808,
      22.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-406",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1677.0249688509957,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-407",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1677.0249688509957,
      883.4575789570808,
      25.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-408",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1677.0249688509957,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-409",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1649.691636133577,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-410",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1649.691636133577,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-411",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1649.691636133577,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-412",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1621.6916367296235,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-413",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1621.6916367296235,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-414",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1621.6916367296235,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-415",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1594.3583040122048,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-416",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1594.3583040122048,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-417",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1594.3583040122048,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-418",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1566.8006317454283,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-419",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1566.8006317454283,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-420",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1566.8006317454283,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-421",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1540.5954852676555,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-422",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1540.5954852676555,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-423",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1540.5954852676555,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-424",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1512.9416391138093,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-425",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1512.9416391138093,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-426",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1512.9416391138093,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-427",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1705.0249682549493,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-428",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1677.0249688509957,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-429",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1649.691636133577,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-430",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1621.6916367296235,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-431",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1594.3583040122048,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-432",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1566.8006317454283,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-433",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1540.5954852676555,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-434",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1512.9416391138093,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-435",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1485.0249682549493,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-436",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1485.0249682549493,
      883.4575789570808,
      22.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-437",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1485.0249682549493,
      859.4575789570808,
      22.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-438",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1457.0249688509957,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-439",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1457.0249688509957,
      883.4575789570808,
      25.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-440",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1457.0249688509957,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-441",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1429.691636133577,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-442",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1429.691636133577,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-443",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1429.691636133577,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-444",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1401.6916367296235,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-445",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1401.6916367296235,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-446",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1401.6916367296235,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-447",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1374.3583040122048,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-448",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1374.3583040122048,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-449",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1374.3583040122048,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-450",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1346.8006317454283,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-451",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1346.8006317454283,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-452",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1346.8006317454283,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-453",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1320.5954852676555,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-454",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1320.5954852676555,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-455",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1320.5954852676555,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-456",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1292.9416391138093,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-457",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1292.9416391138093,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-458",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1292.9416391138093,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-459",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1485.0249682549493,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-460",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1457.0249688509957,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-461",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1429.691636133577,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-462",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1401.6916367296235,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-463",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1374.3583040122048,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-464",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1346.8006317454283,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-465",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1320.5954852676555,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-466",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1292.9416391138093,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-467",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1265.0249682549493,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-468",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1265.0249682549493,
      883.4575789570808,
      22.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-469",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1265.0249682549493,
      859.4575789570808,
      22.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-470",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1237.0249688509957,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-471",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1237.0249688509957,
      883.4575789570808,
      25.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-472",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1237.0249688509957,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-473",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1209.691636133577,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-474",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1209.691636133577,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-475",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1209.691636133577,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-476",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1181.6916367296235,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-477",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1181.6916367296235,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-478",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1181.6916367296235,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-479",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1154.3583040122048,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-480",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1154.3583040122048,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-481",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1154.3583040122048,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-482",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1126.8006317454283,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-483",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1126.8006317454283,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-484",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1126.8006317454283,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-485",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1100.5954852676555,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-486",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1100.5954852676555,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-487",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1100.5954852676555,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-488",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1072.9416391138093,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-489",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1072.9416391138093,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-490",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1072.9416391138093,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-491",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1265.0249682549493,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-492",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1237.0249688509957,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-493",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1209.691636133577,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-494",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1181.6916367296235,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-495",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1154.3583040122048,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-496",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1126.8006317454283,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-497",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1100.5954852676555,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-498",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1072.9416391138093,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-499",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1045.0249682549493,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-500",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1045.0249682549493,
      883.4575789570808,
      22.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-501",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1045.0249682549493,
      859.4575789570808,
      22.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-502",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1017.0249688509957,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-503",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1017.0249688509957,
      883.4575789570808,
      25.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-504",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1017.0249688509957,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-505",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      989.691636133577,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-506",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      989.691636133577,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-507",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      989.691636133577,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-508",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      961.6916367296235,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-509",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      961.6916367296235,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-510",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      961.6916367296235,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-511",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      934.3583040122048,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-512",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      934.3583040122048,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-513",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      934.3583040122048,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-514",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      906.8006317454283,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-515",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      906.8006317454283,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-516",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      906.8006317454283,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-517",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      880.5954852676555,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-518",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      880.5954852676555,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-519",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      880.5954852676555,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-520",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      852.9416391138093,
      833.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-521",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      852.9416391138093,
      883.4575789570808,
      24.0,
      35.0
     ],
     "presentation_linecount": 2,
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-522",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      852.9416391138093,
      859.4575789570808,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-523",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      852.9416391138093,
      739.2536032795906,
      40.0,
      22.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-524",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1045.0249682549493,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-525",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1017.0249688509957,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-526",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      989.691636133577,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-527",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      961.6916367296235,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-528",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      934.3583040122048,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-529",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      906.8006317454283,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-530",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      880.5954852676555,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-531",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      852.9416391138093,
      807.4575789570808,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-532",
     "maxclass": "newobj",
     "numinlets": 33,
     "numoutlets": 33,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ],
     "patching_rect": [
      852.9416391138093,
      767.7909151911736,
      497.0,
      22.0
     ],
     "style": "default",
     "text": "sel 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32"
    }
   },
   {
    "box": {
     "id": "obj-66",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1320.8969571833659,
      129.7285691201687,
      130.0,
      22.0
     ],
     "text": "poly~ sample_vceH 32"
    }
   },
   {
    "box": {
     "id": "obj-67",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      1301.257813473413,
      323.5180685222149,
      53.0,
      22.0
     ],
     "text": "p to_master",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       100,
       100,
       300,
       200
      ],
      "boxes": [
       {
        "box": {
         "id": "i1",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          20,
          30,
          30
         ],
         "comment": "left"
        }
       },
       {
        "box": {
         "id": "i2",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          120,
          20,
          30,
          30
         ],
         "comment": "right"
        }
       },
       {
        "box": {
         "id": "s1",
         "maxclass": "newobj",
         "text": "send~ bryan_busL",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          80,
          110,
          22
         ]
        }
       },
       {
        "box": {
         "id": "s2",
         "maxclass": "newobj",
         "text": "send~ bryan_busR",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          120,
          110,
          110,
          22
         ]
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "i1",
          0
         ],
         "destination": [
          "s1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "i2",
          0
         ],
         "destination": [
          "s2",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-68",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1320.8969571833659,
      20.161899656057358,
      59.0,
      22.0
     ],
     "text": "receive H"
    }
   },
   {
    "box": {
     "id": "obj-70",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1320.8969571833659,
      51.16189965605736,
      29.5,
      22.0
     ],
     "text": "1"
    }
   },
   {
    "box": {
     "id": "obj-71",
     "lastchannelcount": 0,
     "maxclass": "live.gain~",
     "numinlets": 2,
     "numoutlets": 5,
     "outlettype": [
      "signal",
      "signal",
      "",
      "float",
      "list"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      1304.2302881424475,
      174.16189965605736,
      55.0,
      137.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "live.gain~[8]",
       "parameter_mmax": 6.0,
       "parameter_mmin": -70.0,
       "parameter_shortname": "live.gain~",
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "varname": "live.gain~[8]"
    }
   },
   {
    "box": {
     "id": "obj-72",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      1320.8969571833659,
      91.16189965605736,
      107.0,
      22.0
     ],
     "text": "buffer~ sampleH 2"
    }
   },
   {
    "box": {
     "id": "obj-64",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      522.2565589249134,
      771.6704176548302,
      93.0,
      22.0
     ],
     "text": "receive mCount"
    }
   },
   {
    "box": {
     "id": "obj-361",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      815.6449283957479,
      931.6410526815234,
      34.0,
      22.0
     ],
     "text": "sel 0"
    }
   },
   {
    "box": {
     "id": "obj-360",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      652.7565614581108,
      922.0520122829257,
      34.0,
      22.0
     ],
     "text": "sel 0"
    }
   },
   {
    "box": {
     "id": "obj-349",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      742.2565589249134,
      810.7735025468646,
      50.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-348",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      680.3674231859352,
      1068.464505988675,
      47.0,
      22.0
     ],
     "text": "send D"
    }
   },
   {
    "box": {
     "id": "obj-327",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      522.2565589249134,
      888.3097039047061,
      29.5,
      22.0
     ],
     "text": "%"
    }
   },
   {
    "box": {
     "id": "obj-326",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      522.2565589249134,
      924.3097039047061,
      57.0,
      22.0
     ],
     "text": "38"
    }
   },
   {
    "box": {
     "id": "obj-319",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      617.461408241207,
      811.8846137109576,
      50.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-259",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      522.2565589249134,
      850.8294139686404,
      50.0,
      22.0
     ],
     "text": "305462"
    }
   },
   {
    "box": {
     "id": "obj-258",
     "maxclass": "newobj",
     "numinlets": 5,
     "numoutlets": 4,
     "outlettype": [
      "int",
      "",
      "",
      "int"
     ],
     "patching_rect": [
      522.2565589249134,
      811.8846137109576,
      61.0,
      22.0
     ],
     "text": "counter"
    }
   },
   {
    "box": {
     "id": "obj-291",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      678.8674231859352,
      810.7735025468646,
      50.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-288",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      717.4052098393438,
      880.0520122829257,
      34.00000000000006,
      22.0
     ],
     "text": "15"
    }
   },
   {
    "box": {
     "id": "obj-289",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      715.1552098393438,
      849.7183028045474,
      29.5,
      22.0
     ],
     "text": "% 4"
    }
   },
   {
    "box": {
     "id": "obj-282",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      652.7565614581108,
      880.0520122829257,
      50.0,
      22.0
     ],
     "text": "10"
    }
   },
   {
    "box": {
     "id": "obj-283",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      652.7565614581108,
      849.7183028045474,
      29.5,
      22.0
     ],
     "text": "% 4"
    }
   },
   {
    "box": {
     "id": "obj-63",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      282.73409500718117,
      456.3258777856827,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-62",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      295.5518267452717,
      628.279728114605,
      53.40449249744415,
      22.0
     ],
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-27",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      1147.8988189344454,
      323.5180685222149,
      53.0,
      22.0
     ],
     "text": "p to_master",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       100,
       100,
       300,
       200
      ],
      "boxes": [
       {
        "box": {
         "id": "i1",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          20,
          30,
          30
         ],
         "comment": "left"
        }
       },
       {
        "box": {
         "id": "i2",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          120,
          20,
          30,
          30
         ],
         "comment": "right"
        }
       },
       {
        "box": {
         "id": "s1",
         "maxclass": "newobj",
         "text": "send~ bryan_busL",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          80,
          110,
          22
         ]
        }
       },
       {
        "box": {
         "id": "s2",
         "maxclass": "newobj",
         "text": "send~ bryan_busR",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          120,
          110,
          110,
          22
         ]
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "i1",
          0
         ],
         "destination": [
          "s1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "i2",
          0
         ],
         "destination": [
          "s2",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-29",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1167.5379626443982,
      20.161899656057358,
      60.0,
      22.0
     ],
     "text": "receive G"
    }
   },
   {
    "box": {
     "id": "obj-33",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1167.5379626443982,
      51.16189965605736,
      29.5,
      22.0
     ],
     "text": "1"
    }
   },
   {
    "box": {
     "id": "obj-52",
     "lastchannelcount": 0,
     "maxclass": "live.gain~",
     "numinlets": 2,
     "numoutlets": 5,
     "outlettype": [
      "signal",
      "signal",
      "",
      "float",
      "list"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      1150.87129360348,
      174.16189965605736,
      55.0,
      137.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "live.gain~[7]",
       "parameter_mmax": 6.0,
       "parameter_mmin": -70.0,
       "parameter_shortname": "live.gain~",
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "varname": "live.gain~[7]"
    }
   },
   {
    "box": {
     "id": "obj-61",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      1167.5379626443982,
      91.16189965605736,
      107.0,
      22.0
     ],
     "text": "buffer~ sampleG 2"
    }
   },
   {
    "box": {
     "id": "obj-10",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      1024.6789681054306,
      129.7285691201687,
      129.0,
      22.0
     ],
     "text": "poly~ sample_vceF 32"
    }
   },
   {
    "box": {
     "id": "obj-552",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      1005.0398243954778,
      323.5180685222149,
      53.0,
      22.0
     ],
     "text": "p to_master",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       100,
       100,
       300,
       200
      ],
      "boxes": [
       {
        "box": {
         "id": "i1",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          20,
          30,
          30
         ],
         "comment": "left"
        }
       },
       {
        "box": {
         "id": "i2",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          120,
          20,
          30,
          30
         ],
         "comment": "right"
        }
       },
       {
        "box": {
         "id": "s1",
         "maxclass": "newobj",
         "text": "send~ bryan_busL",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          80,
          110,
          22
         ]
        }
       },
       {
        "box": {
         "id": "s2",
         "maxclass": "newobj",
         "text": "send~ bryan_busR",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          120,
          110,
          110,
          22
         ]
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "i1",
          0
         ],
         "destination": [
          "s1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "i2",
          0
         ],
         "destination": [
          "s2",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-553",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1024.6789681054306,
      20.161899656057358,
      58.0,
      22.0
     ],
     "text": "receive F"
    }
   },
   {
    "box": {
     "id": "obj-554",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1024.6789681054306,
      51.16189965605736,
      29.5,
      22.0
     ],
     "text": "1"
    }
   },
   {
    "box": {
     "id": "obj-555",
     "lastchannelcount": 0,
     "maxclass": "live.gain~",
     "numinlets": 2,
     "numoutlets": 5,
     "outlettype": [
      "signal",
      "signal",
      "",
      "float",
      "list"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      1008.0122990645123,
      174.16189965605736,
      55.0,
      137.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "live.gain~[6]",
       "parameter_mmax": 6.0,
       "parameter_mmin": -70.0,
       "parameter_shortname": "live.gain~",
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "varname": "live.gain~[6]"
    }
   },
   {
    "box": {
     "id": "obj-557",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      1024.6789681054306,
      91.16189965605736,
      105.0,
      22.0
     ],
     "text": "buffer~ sampleF 2"
    }
   },
   {
    "box": {
     "id": "obj-402",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      601.3923108668673,
      461.9487394988537,
      50.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-401",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      617.7340964376926,
      649.9074874404251,
      34.0,
      22.0
     ],
     "text": "sel 0"
    }
   },
   {
    "box": {
     "id": "obj-398",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      588.5433846229935,
      649.9074874404251,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-399",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      588.5433846229935,
      685.0642339289188,
      53.40449249744415,
      22.0
     ],
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-400",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      614.7031673581946,
      724.3900797665119,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-396",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      544.9232279658318,
      726.6372709572315,
      47.0,
      22.0
     ],
     "text": "send C"
    }
   },
   {
    "box": {
     "id": "obj-394",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      494.3832907103574,
      649.9074874404251,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-395",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      502.5655439198017,
      685.0642339289188,
      53.40449249744415,
      22.0
     ],
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-393",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      544.9232279658318,
      461.9487394988537,
      50.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-392",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      502.5655439198017,
      726.6372709572315,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-390",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      522.2565589249134,
      649.9074874404251,
      34.0,
      22.0
     ],
     "text": "sel 0"
    }
   },
   {
    "box": {
     "id": "obj-384",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      574.5065589249134,
      609.7833290398121,
      29.5,
      22.0
     ],
     "text": "%"
    }
   },
   {
    "box": {
     "id": "obj-383",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      522.2565589249134,
      609.7833290398121,
      29.5,
      22.0
     ],
     "text": "%"
    }
   },
   {
    "box": {
     "id": "obj-381",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      157.7415735721588,
      701.7739823940575,
      24.0,
      24.0
     ],
     "style": "Max 12 Regular",
     "varname": "t4"
    }
   },
   {
    "box": {
     "id": "obj-382",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      157.7415735721588,
      727.6152559402764,
      67.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-379",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      93.74157357215881,
      701.7739823940575,
      24.0,
      24.0
     ],
     "style": "Max 12 Regular",
     "varname": "t3"
    }
   },
   {
    "box": {
     "id": "obj-380",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      93.74157357215881,
      733.234659064132,
      53.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-378",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      29.80086198678373,
      701.7739823940575,
      24.0,
      24.0
     ],
     "style": "Max 12 Regular",
     "varname": "t2"
    }
   },
   {
    "box": {
     "id": "obj-376",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      29.80086198678373,
      733.234659064132,
      54.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-362",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      849.9691644447748,
      324.6291796863079,
      53.0,
      22.0
     ],
     "text": "p to_master",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       100,
       100,
       300,
       200
      ],
      "boxes": [
       {
        "box": {
         "id": "i1",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          20,
          30,
          30
         ],
         "comment": "left"
        }
       },
       {
        "box": {
         "id": "i2",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          120,
          20,
          30,
          30
         ],
         "comment": "right"
        }
       },
       {
        "box": {
         "id": "s1",
         "maxclass": "newobj",
         "text": "send~ bryan_busL",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          80,
          110,
          22
         ]
        }
       },
       {
        "box": {
         "id": "s2",
         "maxclass": "newobj",
         "text": "send~ bryan_busR",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          120,
          110,
          110,
          22
         ]
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "i1",
          0
         ],
         "destination": [
          "s1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "i2",
          0
         ],
         "destination": [
          "s2",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-363",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      869.6083081547276,
      20.161899656057358,
      59.0,
      22.0
     ],
     "text": "receive E"
    }
   },
   {
    "box": {
     "id": "obj-364",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      869.6083081547276,
      52.273010820150375,
      29.5,
      22.0
     ],
     "text": "1"
    }
   },
   {
    "box": {
     "id": "obj-365",
     "lastchannelcount": 0,
     "maxclass": "live.gain~",
     "numinlets": 2,
     "numoutlets": 5,
     "outlettype": [
      "signal",
      "signal",
      "",
      "float",
      "list"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      852.9416391138093,
      175.27301082015038,
      55.0,
      137.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "live.gain~[5]",
       "parameter_mmax": 6.0,
       "parameter_mmin": -70.0,
       "parameter_shortname": "live.gain~",
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "varname": "live.gain~[5]"
    }
   },
   {
    "box": {
     "id": "obj-366",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      869.6083081547276,
      120.8396802842617,
      130.0,
      22.0
     ],
     "text": "poly~ sample_vceE 32"
    }
   },
   {
    "box": {
     "id": "obj-367",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      891.1083081547276,
      92.27301082015038,
      106.0,
      22.0
     ],
     "text": "buffer~ sampleE 2"
    }
   },
   {
    "box": {
     "id": "obj-340",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      671.9704036161697,
      323.5180685222149,
      53.0,
      22.0
     ],
     "text": "p to_master",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       100,
       100,
       300,
       200
      ],
      "boxes": [
       {
        "box": {
         "id": "i1",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          20,
          30,
          30
         ],
         "comment": "left"
        }
       },
       {
        "box": {
         "id": "i2",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          120,
          20,
          30,
          30
         ],
         "comment": "right"
        }
       },
       {
        "box": {
         "id": "s1",
         "maxclass": "newobj",
         "text": "send~ bryan_busL",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          80,
          110,
          22
         ]
        }
       },
       {
        "box": {
         "id": "s2",
         "maxclass": "newobj",
         "text": "send~ bryan_busR",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          120,
          110,
          110,
          22
         ]
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "i1",
          0
         ],
         "destination": [
          "s1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "i2",
          0
         ],
         "destination": [
          "s2",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-341",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      691.6095473261225,
      20.161899656057358,
      59.0,
      22.0
     ],
     "text": "receive D"
    }
   },
   {
    "box": {
     "id": "obj-342",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      691.6095473261225,
      51.16189965605736,
      29.5,
      22.0
     ],
     "text": "1"
    }
   },
   {
    "box": {
     "id": "obj-343",
     "lastchannelcount": 0,
     "maxclass": "live.gain~",
     "numinlets": 2,
     "numoutlets": 5,
     "outlettype": [
      "signal",
      "signal",
      "",
      "float",
      "list"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      674.9428782852042,
      174.16189965605736,
      55.0,
      137.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "live.gain~[4]",
       "parameter_mmax": 6.0,
       "parameter_mmin": -70.0,
       "parameter_shortname": "live.gain~",
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "varname": "live.gain~[4]"
    }
   },
   {
    "box": {
     "id": "obj-344",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      691.6095473261225,
      119.72856912016869,
      130.0,
      22.0
     ],
     "text": "poly~ sample_vceD 32"
    }
   },
   {
    "box": {
     "id": "obj-345",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      713.1095473261225,
      91.16189965605736,
      107.0,
      22.0
     ],
     "text": "buffer~ sampleD 2"
    }
   },
   {
    "box": {
     "id": "obj-320",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      665.5118749141693,
      462.2184347510338,
      50.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-317",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      536.339889883995,
      564.8507244884968,
      50.0,
      22.0
     ],
     "text": "2"
    }
   },
   {
    "box": {
     "id": "obj-316",
     "maxclass": "newobj",
     "numinlets": 5,
     "numoutlets": 4,
     "outlettype": [
      "int",
      "",
      "",
      "int"
     ],
     "patching_rect": [
      536.339889883995,
      527.7739934325218,
      61.0,
      22.0
     ],
     "text": "counter"
    }
   },
   {
    "box": {
     "id": "obj-314",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      511.0065589249134,
      494.9838943183422,
      93.0,
      22.0
     ],
     "text": "receive mCount"
    }
   },
   {
    "box": {
     "id": "obj-293",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      319.20631924271584,
      491.3040577471256,
      93.0,
      22.0
     ],
     "text": "receive mCount"
    }
   },
   {
    "box": {
     "id": "obj-292",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      71.5,
      495.7738701105118,
      93.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "text": "receive mCount"
    }
   },
   {
    "box": {
     "id": "obj-276",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      901.8175529913815,
      449.9962119460106,
      93.0,
      22.0
     ],
     "style": "default",
     "text": "receive mCount"
    }
   },
   {
    "box": {
     "id": "obj-275",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      71.5,
      243.73913049697876,
      80.0,
      22.0
     ],
     "text": "send mCount"
    }
   },
   {
    "box": {
     "id": "obj-252",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      502.9282836868215,
      323.5180685222149,
      53.0,
      22.0
     ],
     "text": "p to_master",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       100,
       100,
       300,
       200
      ],
      "boxes": [
       {
        "box": {
         "id": "i1",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          20,
          30,
          30
         ],
         "comment": "left"
        }
       },
       {
        "box": {
         "id": "i2",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          120,
          20,
          30,
          30
         ],
         "comment": "right"
        }
       },
       {
        "box": {
         "id": "s1",
         "maxclass": "newobj",
         "text": "send~ bryan_busL",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          80,
          110,
          22
         ]
        }
       },
       {
        "box": {
         "id": "s2",
         "maxclass": "newobj",
         "text": "send~ bryan_busR",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          120,
          110,
          110,
          22
         ]
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "i1",
          0
         ],
         "destination": [
          "s1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "i2",
          0
         ],
         "destination": [
          "s2",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-253",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      522.5674273967743,
      20.161899656057358,
      59.0,
      22.0
     ],
     "text": "receive C"
    }
   },
   {
    "box": {
     "id": "obj-254",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      522.5674273967743,
      51.16189965605736,
      29.5,
      22.0
     ],
     "text": "1"
    }
   },
   {
    "box": {
     "id": "obj-255",
     "lastchannelcount": 0,
     "maxclass": "live.gain~",
     "numinlets": 2,
     "numoutlets": 5,
     "outlettype": [
      "signal",
      "signal",
      "",
      "float",
      "list"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      505.90075835585594,
      174.16189965605736,
      55.0,
      137.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "live.gain~[3]",
       "parameter_mmax": 6.0,
       "parameter_mmin": -70.0,
       "parameter_shortname": "live.gain~",
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "varname": "live.gain~[3]"
    }
   },
   {
    "box": {
     "id": "obj-256",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      522.5674273967743,
      119.72856912016869,
      130.0,
      22.0
     ],
     "text": "poly~ sample_vceC 32"
    }
   },
   {
    "box": {
     "id": "obj-257",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      544.0674273967743,
      91.16189965605736,
      107.0,
      22.0
     ],
     "text": "buffer~ sampleC 2"
    }
   },
   {
    "box": {
     "id": "obj-243",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1264.0249688509957,
      672.0367463231087,
      46.0,
      22.0
     ],
     "style": "default",
     "text": "send E"
    }
   },
   {
    "box": {
     "id": "obj-242",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      267.1510966873169,
      761.3722471296787,
      46.0,
      22.0
     ],
     "text": "send B"
    }
   },
   {
    "box": {
     "id": "obj-235",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      340.59495272773984,
      323.5180685222149,
      53.0,
      22.0
     ],
     "text": "p to_master",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       100,
       100,
       300,
       200
      ],
      "boxes": [
       {
        "box": {
         "id": "i1",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          20,
          30,
          30
         ],
         "comment": "left"
        }
       },
       {
        "box": {
         "id": "i2",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          120,
          20,
          30,
          30
         ],
         "comment": "right"
        }
       },
       {
        "box": {
         "id": "s1",
         "maxclass": "newobj",
         "text": "send~ bryan_busL",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          80,
          110,
          22
         ]
        }
       },
       {
        "box": {
         "id": "s2",
         "maxclass": "newobj",
         "text": "send~ bryan_busR",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          120,
          110,
          110,
          22
         ]
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "i1",
          0
         ],
         "destination": [
          "s1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "i2",
          0
         ],
         "destination": [
          "s2",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-236",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360.23409643769264,
      20.161899656057358,
      59.0,
      22.0
     ],
     "text": "receive B"
    }
   },
   {
    "box": {
     "id": "obj-237",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360.23409643769264,
      51.16189965605736,
      29.5,
      22.0
     ],
     "text": "1"
    }
   },
   {
    "box": {
     "id": "obj-238",
     "lastchannelcount": 0,
     "maxclass": "live.gain~",
     "numinlets": 2,
     "numoutlets": 5,
     "outlettype": [
      "signal",
      "signal",
      "",
      "float",
      "list"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      343.5674273967743,
      174.16189965605736,
      55.0,
      137.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "live.gain~[2]",
       "parameter_mmax": 6.0,
       "parameter_mmin": -70.0,
       "parameter_shortname": "live.gain~",
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "varname": "live.gain~[2]"
    }
   },
   {
    "box": {
     "id": "obj-239",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      360.23409643769264,
      119.72856912016869,
      130.0,
      22.0
     ],
     "text": "poly~ sample_vceB 32"
    }
   },
   {
    "box": {
     "id": "obj-240",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      381.73409643769264,
      91.16189965605736,
      106.0,
      22.0
     ],
     "text": "buffer~ sampleB 2"
    }
   },
   {
    "box": {
     "id": "obj-233",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      190.59495272773984,
      701.7739823940575,
      24.0,
      24.0
     ],
     "style": "Max 12 Regular"
    }
   },
   {
    "box": {
     "id": "obj-176",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      324.95631924271584,
      588.9943214058876,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-150",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      122.67699790000916,
      701.7739823940575,
      24.0,
      24.0
     ],
     "style": "Max 12 Regular"
    }
   },
   {
    "box": {
     "id": "obj-148",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      59.20535448422788,
      701.7739823940575,
      24.0,
      24.0
     ],
     "style": "Max 12 Regular"
    }
   },
   {
    "box": {
     "id": "obj-144",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      319.20631924271584,
      456.3258777856827,
      50.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-143",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      852.9416391138093,
      452.3295481801033,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-141",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      71.5,
      19.161899656057358,
      50.0,
      22.0
     ],
     "varname": "gBPM"
    }
   },
   {
    "box": {
     "id": "obj-140",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      15.99999850988388,
      243.73913049697876,
      50.0,
      22.0
     ],
     "text": "314728"
    }
   },
   {
    "box": {
     "id": "obj-139",
     "maxclass": "newobj",
     "numinlets": 5,
     "numoutlets": 4,
     "outlettype": [
      "int",
      "",
      "",
      "int"
     ],
     "patching_rect": [
      36.5,
      179.07246673107147,
      119.5,
      22.0
     ],
     "text": "counter"
    }
   },
   {
    "box": {
     "id": "obj-133",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      79.16666904091835,
      130.6666702926159,
      50.0,
      22.0
     ],
     "text": "122"
    }
   },
   {
    "box": {
     "id": "obj-134",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      71.5,
      87.66666918992996,
      31.0,
      22.0
     ],
     "text": "/ 4"
    }
   },
   {
    "box": {
     "id": "obj-136",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      113.16666904091835,
      87.66666918992996,
      50.0,
      22.0
     ],
     "text": "491"
    }
   },
   {
    "box": {
     "id": "obj-137",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      71.5,
      51.666668117046356,
      88.0,
      22.0
     ],
     "text": "expr 60000/$i1"
    }
   },
   {
    "box": {
     "id": "obj-3",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      36.5,
      19.161899656057358,
      24.0,
      24.0
     ],
     "varname": "t1"
    }
   },
   {
    "box": {
     "id": "obj-138",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      36.5,
      130.6666702926159,
      39.0,
      22.0
     ],
     "text": "metro"
    }
   },
   {
    "box": {
     "id": "obj-73",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      190.59495272773984,
      327.5180685222149,
      53.0,
      22.0
     ],
     "text": "p to_master",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "box",
      "rect": [
       100,
       100,
       300,
       200
      ],
      "boxes": [
       {
        "box": {
         "id": "i1",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          20,
          20,
          30,
          30
         ],
         "comment": "left"
        }
       },
       {
        "box": {
         "id": "i2",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          "signal"
         ],
         "patching_rect": [
          120,
          20,
          30,
          30
         ],
         "comment": "right"
        }
       },
       {
        "box": {
         "id": "s1",
         "maxclass": "newobj",
         "text": "send~ bryan_busL",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          80,
          110,
          22
         ]
        }
       },
       {
        "box": {
         "id": "s2",
         "maxclass": "newobj",
         "text": "send~ bryan_busR",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          120,
          110,
          110,
          22
         ]
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "i1",
          0
         ],
         "destination": [
          "s1",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "i2",
          0
         ],
         "destination": [
          "s2",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-241",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1008.5643108371751,
      449.9962119460106,
      50.0,
      22.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-231",
     "maxclass": "newobj",
     "numinlets": 5,
     "numoutlets": 4,
     "outlettype": [
      "int",
      "",
      "",
      "int"
     ],
     "patching_rect": [
      901.8175529913815,
      485.3647029995918,
      75.0,
      22.0
     ],
     "style": "default",
     "text": "counter 1 32"
    }
   },
   {
    "box": {
     "id": "obj-161",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1705.0249682549493,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-162",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1705.0249682549493,
      629.5686786770821,
      22.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-163",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1705.0249682549493,
      605.5686786770821,
      22.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-164",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1677.0249688509957,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-165",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1677.0249688509957,
      629.5686786770821,
      25.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-166",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1677.0249688509957,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-167",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1649.691636133577,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-168",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1649.691636133577,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-169",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1649.691636133577,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-170",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1621.6916367296235,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-171",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1621.6916367296235,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-172",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1621.6916367296235,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-173",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1594.3583040122048,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-174",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1594.3583040122048,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-175",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1594.3583040122048,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-177",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1566.8006317454283,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-178",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1566.8006317454283,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-179",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1566.8006317454283,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-180",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1540.5954852676555,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-181",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1540.5954852676555,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-182",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1540.5954852676555,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-183",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1512.9416391138093,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-184",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1512.9416391138093,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-185",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1512.9416391138093,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-186",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1705.0249682549493,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-187",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1677.0249688509957,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-188",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1649.691636133577,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-189",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1621.6916367296235,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-190",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1594.3583040122048,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-191",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1566.8006317454283,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-192",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1540.5954852676555,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-193",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1512.9416391138093,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-194",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1485.0249682549493,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-195",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1485.0249682549493,
      629.5686786770821,
      22.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-196",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1485.0249682549493,
      605.5686786770821,
      22.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-197",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1457.0249688509957,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-198",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1457.0249688509957,
      629.5686786770821,
      25.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-199",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1457.0249688509957,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-200",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1429.691636133577,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-201",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1429.691636133577,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-202",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1429.691636133577,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-203",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1401.6916367296235,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-204",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1401.6916367296235,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-205",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1401.6916367296235,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-206",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1374.3583040122048,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-207",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1374.3583040122048,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-208",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1374.3583040122048,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-209",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1346.8006317454283,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-210",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1346.8006317454283,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-211",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1346.8006317454283,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-212",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1320.5954852676555,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-213",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1320.5954852676555,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-214",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1320.5954852676555,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-215",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1292.9416391138093,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-216",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1292.9416391138093,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-217",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1292.9416391138093,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-218",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1485.0249682549493,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-219",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1457.0249688509957,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-220",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1429.691636133577,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-221",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1401.6916367296235,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-222",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1374.3583040122048,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-223",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1346.8006317454283,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-224",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1320.5954852676555,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-225",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1292.9416391138093,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-1",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1265.0249682549493,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-5",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1265.0249682549493,
      629.5686786770821,
      22.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1265.0249682549493,
      605.5686786770821,
      22.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-9",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1237.0249688509957,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-6",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1237.0249688509957,
      629.5686786770821,
      25.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-8",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1237.0249688509957,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-12",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1209.691636133577,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-13",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1209.691636133577,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-25",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1209.691636133577,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-14",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1181.6916367296235,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-16",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1181.6916367296235,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-17",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1181.6916367296235,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-18",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1154.3583040122048,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-19",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1154.3583040122048,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-20",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1154.3583040122048,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-21",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1126.8006317454283,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-22",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1126.8006317454283,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-23",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1126.8006317454283,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-44",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1100.5954852676555,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-24",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1100.5954852676555,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-28",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1100.5954852676555,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-30",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1072.9416391138093,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-32",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1072.9416391138093,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-51",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1072.9416391138093,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-54",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1265.0249682549493,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-56",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1237.0249688509957,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-57",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1209.691636133577,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-58",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1181.6916367296235,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-59",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1154.3583040122048,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-60",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1126.8006317454283,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-65",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1100.5954852676555,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-69",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1072.9416391138093,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-151",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1045.0249682549493,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-152",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1045.0249682549493,
      629.5686786770821,
      22.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-153",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1045.0249682549493,
      605.5686786770821,
      22.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-80",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1017.0249688509957,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-81",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1017.0249688509957,
      629.5686786770821,
      25.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-82",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      1017.0249688509957,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-83",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      989.691636133577,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-84",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      989.691636133577,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-85",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      989.691636133577,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-86",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      961.6916367296235,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-87",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      961.6916367296235,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-88",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      961.6916367296235,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-89",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      934.3583040122048,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-90",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      934.3583040122048,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-91",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      934.3583040122048,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-92",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      906.8006317454283,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-93",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      906.8006317454283,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-94",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      906.8006317454283,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-95",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      880.5954852676555,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-120",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      880.5954852676555,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-121",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      880.5954852676555,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-122",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      852.9416391138093,
      579.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-123",
     "linecount": 2,
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      852.9416391138093,
      629.5686786770821,
      24.0,
      35.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-154",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      852.9416391138093,
      605.5686786770821,
      24.0,
      22.0
     ],
     "style": "default",
     "text": "t 1"
    }
   },
   {
    "box": {
     "id": "obj-156",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      852.9416391138093,
      485.3647029995918,
      40.0,
      22.0
     ],
     "style": "default",
     "text": "gate"
    }
   },
   {
    "box": {
     "id": "obj-157",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1045.0249682549493,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-158",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1017.0249688509957,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-159",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      989.691636133577,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-160",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      961.6916367296235,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-226",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      934.3583040122048,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-227",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      906.8006317454283,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-228",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      880.5954852676555,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-229",
     "maxclass": "button",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      852.9416391138093,
      553.5686786770821,
      24.0,
      24.0
     ],
     "style": "default"
    }
   },
   {
    "box": {
     "id": "obj-230",
     "maxclass": "newobj",
     "numinlets": 33,
     "numoutlets": 33,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      "bang",
      ""
     ],
     "patching_rect": [
      852.9416391138093,
      513.9020149111748,
      497.0,
      22.0
     ],
     "style": "default",
     "text": "sel 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32"
    }
   },
   {
    "box": {
     "id": "obj-53",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      360.78965082764626,
      558.9943214058876,
      34.0,
      22.0
     ],
     "text": "8"
    }
   },
   {
    "box": {
     "id": "obj-50",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      319.20631924271584,
      558.9943214058876,
      34.0,
      22.0
     ],
     "text": "sel 0"
    }
   },
   {
    "box": {
     "id": "obj-49",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      319.20631924271584,
      522.5193582773209,
      29.5,
      22.0
     ],
     "text": "% 3"
    }
   },
   {
    "box": {
     "id": "obj-48",
     "maxclass": "newobj",
     "numinlets": 5,
     "numoutlets": 4,
     "outlettype": [
      "int",
      "",
      "",
      "int"
     ],
     "patching_rect": [
      44.41666904091835,
      660.6174476146698,
      120.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "text": "counter"
    }
   },
   {
    "box": {
     "id": "obj-47",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      30.741573572158813,
      456.3258777856827,
      50.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "varname": "m1"
    }
   },
   {
    "box": {
     "id": "obj-46",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      93.24157357215881,
      456.3258777856827,
      50.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "varname": "m2"
    }
   },
   {
    "box": {
     "id": "obj-45",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      157.2415735721588,
      456.3258777856827,
      50.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "varname": "m3"
    }
   },
   {
    "box": {
     "id": "obj-43",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      210.23409643769264,
      19.161899656057358,
      58.0,
      22.0
     ],
     "text": "receive A"
    }
   },
   {
    "box": {
     "id": "obj-42",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      26.0,
      880.0520122829257,
      45.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "text": "send A"
    }
   },
   {
    "box": {
     "id": "obj-41",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      157.7415735721588,
      594.2489565610886,
      50.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "text": "sel 0"
    }
   },
   {
    "box": {
     "id": "obj-40",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      96.24157357215881,
      594.2489565610886,
      48.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "text": "sel 0"
    }
   },
   {
    "box": {
     "id": "obj-39",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      ""
     ],
     "patching_rect": [
      30.741573572158813,
      594.2489565610886,
      51.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "text": "sel 0"
    }
   },
   {
    "box": {
     "id": "obj-38",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      157.7415735721588,
      564.2489565610886,
      50.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "text": "9"
    }
   },
   {
    "box": {
     "id": "obj-37",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      93.74157357215881,
      564.2489565610886,
      50.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "text": "4"
    }
   },
   {
    "box": {
     "id": "obj-36",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      157.7415735721588,
      531.0098260641098,
      50.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "text": "% 34"
    }
   },
   {
    "box": {
     "id": "obj-35",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      96.24157357215881,
      531.0098260641098,
      48.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "text": "% 13"
    }
   },
   {
    "box": {
     "id": "obj-34",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      31.241573572158813,
      564.2489565610886,
      50.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "text": "5"
    }
   },
   {
    "box": {
     "id": "obj-31",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      30.741573572158813,
      531.0098260641098,
      51.0,
      22.0
     ],
     "style": "Max 12 Regular",
     "text": "% 5"
    }
   },
   {
    "box": {
     "id": "obj-15",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      210.23409643769264,
      55.16189965605736,
      29.5,
      22.0
     ],
     "text": "1"
    }
   },
   {
    "box": {
     "id": "obj-11",
     "lastchannelcount": 0,
     "maxclass": "live.gain~",
     "numinlets": 2,
     "numoutlets": 5,
     "outlettype": [
      "signal",
      "signal",
      "",
      "float",
      "list"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      193.5674273967743,
      178.16189965605736,
      55.0,
      137.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "live.gain~[1]",
       "parameter_mmax": 6.0,
       "parameter_mmin": -70.0,
       "parameter_shortname": "live.gain~",
       "parameter_type": 0,
       "parameter_unitstyle": 4
      }
     },
     "varname": "live.gain~[1]"
    }
   },
   {
    "box": {
     "id": "obj-7",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      202.45631828904152,
      125.95079144835472,
      131.22222232818604,
      22.0
     ],
     "text": "poly~ sample_vceA 32"
    }
   },
   {
    "box": {
     "id": "obj-2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "bang"
     ],
     "patching_rect": [
      228.67854061722755,
      91.16189965605736,
      105.0,
      22.0
     ],
     "text": "buffer~ sampleA 2"
    }
   },
   {
    "box": {
     "id": "fx_lb",
     "maxclass": "newobj",
     "text": "loadbang",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      1400,
      40,
      60,
      22
     ]
    }
   },
   {
    "box": {
     "id": "fx_del",
     "maxclass": "newobj",
     "text": "delay 300",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      1400,
      70,
      70,
      22
     ]
    }
   },
   {
    "box": {
     "id": "fx_note",
     "maxclass": "comment",
     "text": "Added 6 Dec 2026: loads the samples in this folder into the buffers at open. Buffers were empty before.",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1400,
      10,
      420,
      20
     ]
    }
   },
   {
    "box": {
     "id": "fx_m0",
     "maxclass": "message",
     "text": "replace \"Chord Wave 5.wav\"",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1400,
      110,
      220,
      22
     ]
    }
   },
   {
    "box": {
     "id": "fx_m1",
     "maxclass": "message",
     "text": "replace \"Chord Deeper 6.wav\"",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1400,
      140,
      220,
      22
     ]
    }
   },
   {
    "box": {
     "id": "fx_m2",
     "maxclass": "message",
     "text": "replace \"Chord Synthgaze 1.wav\"",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1400,
      170,
      220,
      22
     ]
    }
   },
   {
    "box": {
     "id": "fx_m3",
     "maxclass": "message",
     "text": "replace \"pad-hawkinlaff.wav\"",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1400,
      200,
      220,
      22
     ]
    }
   },
   {
    "box": {
     "id": "fx_m4",
     "maxclass": "message",
     "text": "replace \"Chord Apnea 2.wav\"",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1400,
      230,
      220,
      22
     ]
    }
   },
   {
    "box": {
     "id": "mL",
     "maxclass": "newobj",
     "text": "receive~ bryan_busL",
     "patching_rect": [
      1400,
      260,
      130,
      22
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "mR",
     "maxclass": "newobj",
     "text": "receive~ bryan_busR",
     "patching_rect": [
      1550,
      260,
      130,
      22
     ],
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "lim",
     "maxclass": "newobj",
     "text": "limi~ 2 @threshold -1. @dcblock 1",
     "patching_rect": [
      1400,
      300,
      240,
      22
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ]
    }
   },
   {
    "box": {
     "id": "out",
     "maxclass": "newobj",
     "text": "dac~ 1 2",
     "patching_rect": [
      1400,
      340,
      80,
      22
     ],
     "numinlets": 2,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "id": "cm",
     "maxclass": "comment",
     "text": "Master bus + safety limiter (added 6 Dec 2026). Every voice now goes here instead of its own dac~.",
     "patching_rect": [
      1400,
      230,
      420,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-5",
      0
     ],
     "midpoints": [
      1274.5249682549493,
      606.0,
      1274.5249682549493,
      606.0
     ],
     "source": [
      "obj-1",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-555",
      1
     ],
     "midpoints": [
      1034.1789681054306,
      168.0,
      1053.5122990645123,
      168.0
     ],
     "order": 0,
     "source": [
      "obj-10",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-555",
      0
     ],
     "midpoints": [
      1034.1789681054306,
      153.0,
      1017.5122990645123,
      153.0
     ],
     "order": 1,
     "source": [
      "obj-10",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-73",
      1
     ],
     "midpoints": [
      212.0674273967743,
      318.0,
      234.09495272773984,
      318.0
     ],
     "source": [
      "obj-11",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-73",
      0
     ],
     "midpoints": [
      203.0674273967743,
      318.0,
      200.09495272773984,
      318.0
     ],
     "source": [
      "obj-11",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-13",
      0
     ],
     "midpoints": [
      1219.191636133577,
      606.0,
      1219.191636133577,
      606.0
     ],
     "source": [
      "obj-12",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      890.0954852676555,
      675.0,
      1260.0,
      675.0,
      1260.0,
      669.0,
      1273.5249688509957,
      669.0
     ],
     "source": [
      "obj-120",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-120",
      1
     ],
     "midpoints": [
      890.0954852676555,
      630.0,
      895.0954852676555,
      630.0
     ],
     "source": [
      "obj-121",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-123",
      0
     ],
     "midpoints": [
      862.4416391138093,
      606.0,
      862.4416391138093,
      606.0
     ],
     "source": [
      "obj-122",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      862.4416391138093,
      675.0,
      1260.0,
      675.0,
      1260.0,
      669.0,
      1273.5249688509957,
      669.0
     ],
     "source": [
      "obj-123",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1219.191636133577,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-13",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-133",
      1
     ],
     "midpoints": [
      81.0,
      123.0,
      119.66666904091835,
      123.0
     ],
     "order": 0,
     "source": [
      "obj-134",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-138",
      1
     ],
     "midpoints": [
      81.0,
      111.0,
      66.0,
      111.0
     ],
     "order": 1,
     "source": [
      "obj-134",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-134",
      0
     ],
     "midpoints": [
      81.0,
      75.0,
      81.0,
      75.0
     ],
     "order": 1,
     "source": [
      "obj-137",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-136",
      1
     ],
     "midpoints": [
      81.0,
      81.0,
      153.66666904091835,
      81.0
     ],
     "order": 0,
     "source": [
      "obj-137",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-139",
      0
     ],
     "midpoints": [
      46.0,
      153.0,
      46.0,
      153.0
     ],
     "source": [
      "obj-138",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-140",
      1
     ],
     "midpoints": [
      46.0,
      228.0,
      56.49999850988388,
      228.0
     ],
     "order": 1,
     "source": [
      "obj-139",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-275",
      0
     ],
     "midpoints": [
      46.0,
      228.0,
      81.0,
      228.0
     ],
     "order": 0,
     "source": [
      "obj-139",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-16",
      0
     ],
     "midpoints": [
      1191.1916367296235,
      606.0,
      1191.1916367296235,
      606.0
     ],
     "source": [
      "obj-14",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-137",
      0
     ],
     "midpoints": [
      81.0,
      42.0,
      81.0,
      42.0
     ],
     "source": [
      "obj-141",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-156",
      0
     ],
     "midpoints": [
      862.4416391138093,
      477.0,
      862.4416391138093,
      477.0
     ],
     "source": [
      "obj-143",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-49",
      1
     ],
     "midpoints": [
      328.70631924271584,
      486.0,
      315.0,
      486.0,
      315.0,
      513.0,
      339.20631924271584,
      513.0
     ],
     "source": [
      "obj-144",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "midpoints": [
      219.73409643769264,
      78.0,
      213.0,
      78.0,
      213.0,
      120.0,
      211.95631828904152,
      120.0
     ],
     "source": [
      "obj-15",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-152",
      0
     ],
     "midpoints": [
      1054.5249682549493,
      606.0,
      1054.5249682549493,
      606.0
     ],
     "source": [
      "obj-151",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1054.5249682549493,
      675.0,
      1260.0,
      675.0,
      1260.0,
      669.0,
      1273.5249688509957,
      669.0
     ],
     "source": [
      "obj-152",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-152",
      1
     ],
     "midpoints": [
      1054.5249682549493,
      624.0,
      1058.0249682549493,
      624.0
     ],
     "source": [
      "obj-153",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-123",
      1
     ],
     "midpoints": [
      862.4416391138093,
      630.0,
      867.4416391138093,
      630.0
     ],
     "source": [
      "obj-154",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-230",
      0
     ],
     "midpoints": [
      862.4416391138093,
      510.0,
      862.4416391138093,
      510.0
     ],
     "source": [
      "obj-156",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-153",
      0
     ],
     "midpoints": [
      1054.5249682549493,
      579.0,
      1054.5249682549493,
      579.0
     ],
     "source": [
      "obj-157",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-82",
      0
     ],
     "midpoints": [
      1026.5249688509957,
      579.0,
      1026.5249688509957,
      579.0
     ],
     "source": [
      "obj-158",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-85",
      0
     ],
     "midpoints": [
      999.191636133577,
      579.0,
      999.191636133577,
      579.0
     ],
     "source": [
      "obj-159",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1191.1916367296235,
      675.0,
      1260.0,
      675.0,
      1260.0,
      669.0,
      1273.5249688509957,
      669.0
     ],
     "source": [
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-88",
      0
     ],
     "midpoints": [
      971.1916367296235,
      579.0,
      971.1916367296235,
      579.0
     ],
     "source": [
      "obj-160",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-162",
      0
     ],
     "midpoints": [
      1714.5249682549493,
      606.0,
      1714.5249682549493,
      606.0
     ],
     "source": [
      "obj-161",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1714.5249682549493,
      675.0,
      1311.0,
      675.0,
      1311.0,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-162",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-162",
      1
     ],
     "midpoints": [
      1714.5249682549493,
      624.0,
      1718.0249682549493,
      624.0
     ],
     "source": [
      "obj-163",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-165",
      0
     ],
     "midpoints": [
      1686.5249688509957,
      606.0,
      1686.5249688509957,
      606.0
     ],
     "source": [
      "obj-164",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1686.5249688509957,
      675.0,
      1311.0,
      675.0,
      1311.0,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-165",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-165",
      1
     ],
     "midpoints": [
      1686.5249688509957,
      630.0,
      1692.5249688509957,
      630.0
     ],
     "source": [
      "obj-166",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-168",
      0
     ],
     "midpoints": [
      1659.191636133577,
      606.0,
      1659.191636133577,
      606.0
     ],
     "source": [
      "obj-167",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1659.191636133577,
      675.0,
      1311.0,
      675.0,
      1311.0,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-168",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-168",
      1
     ],
     "midpoints": [
      1659.191636133577,
      624.0,
      1664.191636133577,
      624.0
     ],
     "source": [
      "obj-169",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-16",
      1
     ],
     "midpoints": [
      1191.1916367296235,
      624.0,
      1196.1916367296235,
      624.0
     ],
     "source": [
      "obj-17",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-171",
      0
     ],
     "midpoints": [
      1631.1916367296235,
      606.0,
      1631.1916367296235,
      606.0
     ],
     "source": [
      "obj-170",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1631.1916367296235,
      675.0,
      1311.0,
      675.0,
      1311.0,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-171",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-171",
      1
     ],
     "midpoints": [
      1631.1916367296235,
      630.0,
      1636.1916367296235,
      630.0
     ],
     "source": [
      "obj-172",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-174",
      0
     ],
     "midpoints": [
      1603.8583040122048,
      606.0,
      1603.8583040122048,
      606.0
     ],
     "source": [
      "obj-173",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1603.8583040122048,
      675.0,
      1311.0,
      675.0,
      1311.0,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-174",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-174",
      1
     ],
     "midpoints": [
      1603.8583040122048,
      630.0,
      1608.8583040122048,
      630.0
     ],
     "source": [
      "obj-175",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-62",
      1
     ],
     "midpoints": [
      334.45631924271584,
      621.0,
      339.45631924271584,
      621.0
     ],
     "source": [
      "obj-176",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-178",
      0
     ],
     "midpoints": [
      1576.3006317454283,
      606.0,
      1576.3006317454283,
      606.0
     ],
     "source": [
      "obj-177",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1576.3006317454283,
      675.0,
      1311.0,
      675.0,
      1311.0,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-178",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-178",
      1
     ],
     "midpoints": [
      1576.3006317454283,
      630.0,
      1581.3006317454283,
      630.0
     ],
     "source": [
      "obj-179",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-19",
      0
     ],
     "midpoints": [
      1163.8583040122048,
      606.0,
      1163.8583040122048,
      606.0
     ],
     "source": [
      "obj-18",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-181",
      0
     ],
     "midpoints": [
      1550.0954852676555,
      606.0,
      1550.0954852676555,
      606.0
     ],
     "source": [
      "obj-180",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1550.0954852676555,
      675.0,
      1311.0,
      675.0,
      1311.0,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-181",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-181",
      1
     ],
     "midpoints": [
      1550.0954852676555,
      630.0,
      1555.0954852676555,
      630.0
     ],
     "source": [
      "obj-182",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-184",
      0
     ],
     "midpoints": [
      1522.4416391138093,
      606.0,
      1522.4416391138093,
      606.0
     ],
     "source": [
      "obj-183",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1522.4416391138093,
      675.0,
      1311.0,
      675.0,
      1311.0,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-184",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-184",
      1
     ],
     "midpoints": [
      1522.4416391138093,
      630.0,
      1527.4416391138093,
      630.0
     ],
     "source": [
      "obj-185",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-163",
      0
     ],
     "midpoints": [
      1714.5249682549493,
      579.0,
      1714.5249682549493,
      579.0
     ],
     "source": [
      "obj-186",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-166",
      0
     ],
     "midpoints": [
      1686.5249688509957,
      579.0,
      1686.5249688509957,
      579.0
     ],
     "source": [
      "obj-187",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-169",
      0
     ],
     "midpoints": [
      1659.191636133577,
      579.0,
      1659.191636133577,
      579.0
     ],
     "source": [
      "obj-188",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-172",
      0
     ],
     "midpoints": [
      1631.1916367296235,
      579.0,
      1631.1916367296235,
      579.0
     ],
     "source": [
      "obj-189",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1163.8583040122048,
      675.0,
      1260.0,
      675.0,
      1260.0,
      669.0,
      1273.5249688509957,
      669.0
     ],
     "source": [
      "obj-19",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-175",
      0
     ],
     "midpoints": [
      1603.8583040122048,
      579.0,
      1603.8583040122048,
      579.0
     ],
     "source": [
      "obj-190",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-179",
      0
     ],
     "midpoints": [
      1576.3006317454283,
      579.0,
      1576.3006317454283,
      579.0
     ],
     "source": [
      "obj-191",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-182",
      0
     ],
     "midpoints": [
      1550.0954852676555,
      579.0,
      1550.0954852676555,
      579.0
     ],
     "source": [
      "obj-192",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-185",
      0
     ],
     "midpoints": [
      1522.4416391138093,
      579.0,
      1522.4416391138093,
      579.0
     ],
     "source": [
      "obj-193",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-195",
      0
     ],
     "midpoints": [
      1494.5249682549493,
      606.0,
      1494.5249682549493,
      606.0
     ],
     "source": [
      "obj-194",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1494.5249682549493,
      675.0,
      1311.0,
      675.0,
      1311.0,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-195",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-195",
      1
     ],
     "midpoints": [
      1494.5249682549493,
      624.0,
      1498.0249682549493,
      624.0
     ],
     "source": [
      "obj-196",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-198",
      0
     ],
     "midpoints": [
      1466.5249688509957,
      606.0,
      1466.5249688509957,
      606.0
     ],
     "source": [
      "obj-197",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1466.5249688509957,
      675.0,
      1311.0,
      675.0,
      1311.0,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-198",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-198",
      1
     ],
     "midpoints": [
      1466.5249688509957,
      630.0,
      1472.5249688509957,
      630.0
     ],
     "source": [
      "obj-199",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-19",
      1
     ],
     "midpoints": [
      1163.8583040122048,
      630.0,
      1168.8583040122048,
      630.0
     ],
     "source": [
      "obj-20",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-201",
      0
     ],
     "midpoints": [
      1439.191636133577,
      606.0,
      1439.191636133577,
      606.0
     ],
     "source": [
      "obj-200",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1439.191636133577,
      675.0,
      1311.0,
      675.0,
      1311.0,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-201",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-201",
      1
     ],
     "midpoints": [
      1439.191636133577,
      630.0,
      1444.191636133577,
      630.0
     ],
     "source": [
      "obj-202",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-204",
      0
     ],
     "midpoints": [
      1411.1916367296235,
      606.0,
      1411.1916367296235,
      606.0
     ],
     "source": [
      "obj-203",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1411.1916367296235,
      675.0,
      1311.0,
      675.0,
      1311.0,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-204",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-204",
      1
     ],
     "midpoints": [
      1411.1916367296235,
      630.0,
      1416.1916367296235,
      630.0
     ],
     "source": [
      "obj-205",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-207",
      0
     ],
     "midpoints": [
      1383.8583040122048,
      606.0,
      1383.8583040122048,
      606.0
     ],
     "source": [
      "obj-206",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1383.8583040122048,
      675.0,
      1311.0,
      675.0,
      1311.0,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-207",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-207",
      1
     ],
     "midpoints": [
      1383.8583040122048,
      624.0,
      1388.8583040122048,
      624.0
     ],
     "source": [
      "obj-208",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-210",
      0
     ],
     "midpoints": [
      1356.3006317454283,
      606.0,
      1356.3006317454283,
      606.0
     ],
     "source": [
      "obj-209",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-22",
      0
     ],
     "midpoints": [
      1136.3006317454283,
      606.0,
      1136.3006317454283,
      606.0
     ],
     "source": [
      "obj-21",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1356.3006317454283,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-210",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-210",
      1
     ],
     "midpoints": [
      1356.3006317454283,
      624.0,
      1361.3006317454283,
      624.0
     ],
     "source": [
      "obj-211",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-213",
      0
     ],
     "midpoints": [
      1330.0954852676555,
      606.0,
      1330.0954852676555,
      606.0
     ],
     "source": [
      "obj-212",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1330.0954852676555,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-213",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-213",
      1
     ],
     "midpoints": [
      1330.0954852676555,
      630.0,
      1335.0954852676555,
      630.0
     ],
     "source": [
      "obj-214",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-216",
      0
     ],
     "midpoints": [
      1302.4416391138093,
      606.0,
      1302.4416391138093,
      606.0
     ],
     "source": [
      "obj-215",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1302.4416391138093,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-216",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-216",
      1
     ],
     "midpoints": [
      1302.4416391138093,
      624.0,
      1307.4416391138093,
      624.0
     ],
     "source": [
      "obj-217",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-196",
      0
     ],
     "midpoints": [
      1494.5249682549493,
      579.0,
      1494.5249682549493,
      579.0
     ],
     "source": [
      "obj-218",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-199",
      0
     ],
     "midpoints": [
      1466.5249688509957,
      579.0,
      1466.5249688509957,
      579.0
     ],
     "source": [
      "obj-219",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1136.3006317454283,
      675.0,
      1260.0,
      675.0,
      1260.0,
      669.0,
      1273.5249688509957,
      669.0
     ],
     "source": [
      "obj-22",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-202",
      0
     ],
     "midpoints": [
      1439.191636133577,
      579.0,
      1439.191636133577,
      579.0
     ],
     "source": [
      "obj-220",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-205",
      0
     ],
     "midpoints": [
      1411.1916367296235,
      579.0,
      1411.1916367296235,
      579.0
     ],
     "source": [
      "obj-221",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-208",
      0
     ],
     "midpoints": [
      1383.8583040122048,
      579.0,
      1383.8583040122048,
      579.0
     ],
     "source": [
      "obj-222",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-211",
      0
     ],
     "midpoints": [
      1356.3006317454283,
      579.0,
      1356.3006317454283,
      579.0
     ],
     "source": [
      "obj-223",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-214",
      0
     ],
     "midpoints": [
      1330.0954852676555,
      579.0,
      1330.0954852676555,
      579.0
     ],
     "source": [
      "obj-224",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-217",
      0
     ],
     "midpoints": [
      1302.4416391138093,
      579.0,
      1302.4416391138093,
      579.0
     ],
     "source": [
      "obj-225",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-91",
      0
     ],
     "midpoints": [
      943.8583040122048,
      579.0,
      943.8583040122048,
      579.0
     ],
     "source": [
      "obj-226",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-94",
      0
     ],
     "midpoints": [
      916.3006317454283,
      579.0,
      916.3006317454283,
      579.0
     ],
     "source": [
      "obj-227",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-121",
      0
     ],
     "midpoints": [
      890.0954852676555,
      579.0,
      890.0954852676555,
      579.0
     ],
     "source": [
      "obj-228",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-154",
      0
     ],
     "midpoints": [
      862.4416391138093,
      579.0,
      862.4416391138093,
      579.0
     ],
     "source": [
      "obj-229",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-22",
      1
     ],
     "midpoints": [
      1136.3006317454283,
      630.0,
      1141.3006317454283,
      630.0
     ],
     "source": [
      "obj-23",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-157",
      0
     ],
     "midpoints": [
      967.0041391138093,
      549.0,
      1054.5249682549493,
      549.0
     ],
     "source": [
      "obj-230",
      7
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-158",
      0
     ],
     "midpoints": [
      952.0666391138093,
      549.0,
      1026.5249688509957,
      549.0
     ],
     "source": [
      "obj-230",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-159",
      0
     ],
     "midpoints": [
      937.1291391138093,
      549.0,
      999.191636133577,
      549.0
     ],
     "source": [
      "obj-230",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-160",
      0
     ],
     "midpoints": [
      922.1916391138093,
      546.0,
      971.1916367296235,
      546.0
     ],
     "source": [
      "obj-230",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-186",
      0
     ],
     "midpoints": [
      1325.5041391138093,
      537.0,
      1714.5249682549493,
      537.0
     ],
     "source": [
      "obj-230",
      31
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-187",
      0
     ],
     "midpoints": [
      1310.5666391138093,
      537.0,
      1686.5249688509957,
      537.0
     ],
     "source": [
      "obj-230",
      30
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-188",
      0
     ],
     "midpoints": [
      1295.6291391138093,
      537.0,
      1659.191636133577,
      537.0
     ],
     "source": [
      "obj-230",
      29
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-189",
      0
     ],
     "midpoints": [
      1280.6916391138093,
      537.0,
      1631.1916367296235,
      537.0
     ],
     "source": [
      "obj-230",
      28
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-190",
      0
     ],
     "midpoints": [
      1265.7541391138093,
      537.0,
      1603.8583040122048,
      537.0
     ],
     "source": [
      "obj-230",
      27
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-191",
      0
     ],
     "midpoints": [
      1250.8166391138093,
      537.0,
      1576.3006317454283,
      537.0
     ],
     "source": [
      "obj-230",
      26
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-192",
      0
     ],
     "midpoints": [
      1235.8791391138093,
      537.0,
      1550.0954852676555,
      537.0
     ],
     "source": [
      "obj-230",
      25
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-193",
      0
     ],
     "midpoints": [
      1220.9416391138093,
      537.0,
      1522.4416391138093,
      537.0
     ],
     "source": [
      "obj-230",
      24
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-218",
      0
     ],
     "midpoints": [
      1206.0041391138093,
      537.0,
      1494.5249682549493,
      537.0
     ],
     "source": [
      "obj-230",
      23
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-219",
      0
     ],
     "midpoints": [
      1191.0666391138093,
      537.0,
      1466.5249688509957,
      537.0
     ],
     "source": [
      "obj-230",
      22
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-220",
      0
     ],
     "midpoints": [
      1176.1291391138093,
      537.0,
      1439.191636133577,
      537.0
     ],
     "source": [
      "obj-230",
      21
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-221",
      0
     ],
     "midpoints": [
      1161.1916391138093,
      537.0,
      1411.1916367296235,
      537.0
     ],
     "source": [
      "obj-230",
      20
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-222",
      0
     ],
     "midpoints": [
      1146.2541391138093,
      537.0,
      1383.8583040122048,
      537.0
     ],
     "source": [
      "obj-230",
      19
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-223",
      0
     ],
     "midpoints": [
      1131.3166391138093,
      549.0,
      1356.3006317454283,
      549.0
     ],
     "source": [
      "obj-230",
      18
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-224",
      0
     ],
     "midpoints": [
      1116.3791391138093,
      549.0,
      1330.0954852676555,
      549.0
     ],
     "source": [
      "obj-230",
      17
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-225",
      0
     ],
     "midpoints": [
      1101.4416391138093,
      549.0,
      1302.4416391138093,
      549.0
     ],
     "source": [
      "obj-230",
      16
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-226",
      0
     ],
     "midpoints": [
      907.2541391138093,
      546.0,
      943.8583040122048,
      546.0
     ],
     "source": [
      "obj-230",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-227",
      0
     ],
     "midpoints": [
      892.3166391138093,
      546.0,
      916.3006317454283,
      546.0
     ],
     "source": [
      "obj-230",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-228",
      0
     ],
     "midpoints": [
      877.3791391138093,
      546.0,
      890.0954852676555,
      546.0
     ],
     "source": [
      "obj-230",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-229",
      0
     ],
     "midpoints": [
      862.4416391138093,
      537.0,
      862.4416391138093,
      537.0
     ],
     "source": [
      "obj-230",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-54",
      0
     ],
     "midpoints": [
      1086.5041391138093,
      546.0,
      1274.5249682549493,
      546.0
     ],
     "source": [
      "obj-230",
      15
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-56",
      0
     ],
     "midpoints": [
      1071.5666391138093,
      546.0,
      1246.5249688509957,
      546.0
     ],
     "source": [
      "obj-230",
      14
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-57",
      0
     ],
     "midpoints": [
      1056.6291391138093,
      546.0,
      1219.191636133577,
      546.0
     ],
     "source": [
      "obj-230",
      13
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-58",
      0
     ],
     "midpoints": [
      1041.6916391138093,
      546.0,
      1191.1916367296235,
      546.0
     ],
     "source": [
      "obj-230",
      12
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-59",
      0
     ],
     "midpoints": [
      1026.7541391138093,
      549.0,
      1163.8583040122048,
      549.0
     ],
     "source": [
      "obj-230",
      11
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-60",
      0
     ],
     "midpoints": [
      1011.8166391138093,
      549.0,
      1136.3006317454283,
      549.0
     ],
     "source": [
      "obj-230",
      10
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-65",
      0
     ],
     "midpoints": [
      996.8791391138093,
      546.0,
      1110.0954852676555,
      546.0
     ],
     "source": [
      "obj-230",
      9
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-69",
      0
     ],
     "midpoints": [
      981.9416391138093,
      549.0,
      1082.4416391138093,
      549.0
     ],
     "source": [
      "obj-230",
      8
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-156",
      1
     ],
     "midpoints": [
      911.3175529913815,
      510.0,
      894.0,
      510.0,
      894.0,
      480.0,
      883.4416391138093,
      480.0
     ],
     "source": [
      "obj-231",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-237",
      0
     ],
     "midpoints": [
      369.73409643769264,
      45.0,
      369.73409643769264,
      45.0
     ],
     "source": [
      "obj-236",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-239",
      0
     ],
     "midpoints": [
      369.73409643769264,
      75.0,
      369.73409643769264,
      75.0
     ],
     "source": [
      "obj-237",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-235",
      1
     ],
     "midpoints": [
      362.0674273967743,
      318.0,
      384.09495272773984,
      318.0
     ],
     "source": [
      "obj-238",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-235",
      0
     ],
     "midpoints": [
      353.0674273967743,
      318.0,
      350.09495272773984,
      318.0
     ],
     "source": [
      "obj-238",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-238",
      1
     ],
     "midpoints": [
      369.73409643769264,
      159.0,
      389.0674273967743,
      159.0
     ],
     "order": 0,
     "source": [
      "obj-239",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-238",
      0
     ],
     "midpoints": [
      369.73409643769264,
      159.0,
      353.0674273967743,
      159.0
     ],
     "order": 1,
     "source": [
      "obj-239",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1110.0954852676555,
      675.0,
      1260.0,
      675.0,
      1260.0,
      669.0,
      1273.5249688509957,
      669.0
     ],
     "source": [
      "obj-24",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-231",
      4
     ],
     "midpoints": [
      1018.0643108371751,
      483.0,
      978.0,
      483.0,
      978.0,
      480.0,
      967.3175529913815,
      480.0
     ],
     "source": [
      "obj-241",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      1
     ],
     "midpoints": [
      1219.191636133577,
      630.0,
      1224.191636133577,
      630.0
     ],
     "source": [
      "obj-25",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-254",
      0
     ],
     "midpoints": [
      532.0674273967743,
      45.0,
      532.0674273967743,
      45.0
     ],
     "source": [
      "obj-253",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-256",
      0
     ],
     "midpoints": [
      532.0674273967743,
      75.0,
      532.0674273967743,
      75.0
     ],
     "source": [
      "obj-254",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-252",
      1
     ],
     "midpoints": [
      524.4007583558559,
      318.0,
      546.4282836868215,
      318.0
     ],
     "source": [
      "obj-255",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-252",
      0
     ],
     "midpoints": [
      515.4007583558559,
      318.0,
      512.4282836868215,
      318.0
     ],
     "source": [
      "obj-255",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-255",
      1
     ],
     "midpoints": [
      532.0674273967743,
      159.0,
      551.4007583558559,
      159.0
     ],
     "order": 0,
     "source": [
      "obj-256",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-255",
      0
     ],
     "midpoints": [
      532.0674273967743,
      159.0,
      515.4007583558559,
      159.0
     ],
     "order": 1,
     "source": [
      "obj-256",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-259",
      1
     ],
     "midpoints": [
      531.7565589249134,
      842.5616595745087,
      562.7565589249134,
      842.5616595745087
     ],
     "order": 0,
     "source": [
      "obj-258",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-259",
      0
     ],
     "midpoints": [
      531.7565589249134,
      836.5616595745087,
      531.7565589249134,
      836.5616595745087
     ],
     "order": 1,
     "source": [
      "obj-258",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-283",
      0
     ],
     "midpoints": [
      531.7565589249134,
      875.5616595745087,
      638.3149198111041,
      875.5616595745087,
      638.3149198111041,
      845.5616595745087,
      662.2565614581108,
      845.5616595745087
     ],
     "order": 0,
     "source": [
      "obj-259",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-327",
      0
     ],
     "midpoints": [
      531.7565589249134,
      875.5616595745087,
      531.7565589249134,
      875.5616595745087
     ],
     "order": 1,
     "source": [
      "obj-259",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-231",
      0
     ],
     "midpoints": [
      911.3175529913815,
      474.0,
      911.3175529913815,
      474.0
     ],
     "source": [
      "obj-276",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-24",
      1
     ],
     "midpoints": [
      1110.0954852676555,
      624.0,
      1115.0954852676555,
      624.0
     ],
     "source": [
      "obj-28",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-360",
      0
     ],
     "midpoints": [
      662.2565614581108,
      902.5616595745087,
      662.2565614581108,
      902.5616595745087
     ],
     "source": [
      "obj-282",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-282",
      1
     ],
     "midpoints": [
      662.2565614581108,
      872.5616595745087,
      693.2565614581108,
      872.5616595745087
     ],
     "order": 0,
     "source": [
      "obj-283",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-282",
      0
     ],
     "midpoints": [
      662.2565614581108,
      872.5616595745087,
      662.2565614581108,
      872.5616595745087
     ],
     "order": 1,
     "source": [
      "obj-283",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-361",
      0
     ],
     "midpoints": [
      726.9052098393438,
      917.5616595745087,
      825.1449283957479,
      917.5616595745087
     ],
     "source": [
      "obj-288",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-288",
      1
     ],
     "midpoints": [
      724.6552098393438,
      872.5616595745087,
      741.9052098393438,
      872.5616595745087
     ],
     "order": 0,
     "source": [
      "obj-289",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-288",
      0
     ],
     "midpoints": [
      724.6552098393438,
      875.5616595745087,
      726.9052098393438,
      875.5616595745087
     ],
     "order": 1,
     "source": [
      "obj-289",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-33",
      0
     ],
     "midpoints": [
      1177.0379626443982,
      45.0,
      1177.0379626443982,
      45.0
     ],
     "source": [
      "obj-29",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-283",
      1
     ],
     "midpoints": [
      688.3674231859352,
      833.5616595745087,
      674.3149198111041,
      833.5616595745087,
      674.3149198111041,
      845.5616595745087,
      672.7565614581108,
      845.5616595745087
     ],
     "source": [
      "obj-291",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-31",
      0
     ],
     "midpoints": [
      81.0,
      519.0,
      42.0,
      519.0,
      42.0,
      525.0,
      40.24157357215881,
      525.0
     ],
     "order": 2,
     "source": [
      "obj-292",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-35",
      0
     ],
     "midpoints": [
      81.0,
      525.0,
      105.74157357215881,
      525.0
     ],
     "order": 1,
     "source": [
      "obj-292",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-36",
      0
     ],
     "midpoints": [
      81.0,
      525.0,
      167.2415735721588,
      525.0
     ],
     "order": 0,
     "source": [
      "obj-292",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-49",
      0
     ],
     "midpoints": [
      328.70631924271584,
      516.0,
      328.70631924271584,
      516.0
     ],
     "source": [
      "obj-293",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-138",
      0
     ],
     "midpoints": [
      46.0,
      45.0,
      46.0,
      45.0
     ],
     "order": 2,
     "source": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-231",
      3
     ],
     "midpoints": [
      46.0,
      117.0,
      21.0,
      117.0,
      21.0,
      165.0,
      327.0,
      165.0,
      327.0,
      438.0,
      888.0,
      438.0,
      888.0,
      480.0,
      953.3175529913815,
      480.0
     ],
     "order": 1,
     "source": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-397",
      3
     ],
     "midpoints": [
      46.0,
      390.707751467824,
      953.3175529913815,
      390.707751467824
     ],
     "order": 0,
     "source": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-32",
      0
     ],
     "midpoints": [
      1082.4416391138093,
      606.0,
      1082.4416391138093,
      606.0
     ],
     "source": [
      "obj-30",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-34",
      1
     ],
     "midpoints": [
      40.24157357215881,
      555.0,
      71.74157357215881,
      555.0
     ],
     "order": 0,
     "source": [
      "obj-31",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-39",
      0
     ],
     "midpoints": [
      40.24157357215881,
      561.0,
      27.0,
      561.0,
      27.0,
      588.0,
      40.24157357215881,
      588.0
     ],
     "order": 1,
     "source": [
      "obj-31",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-316",
      0
     ],
     "midpoints": [
      520.5065589249134,
      519.0,
      545.839889883995,
      519.0
     ],
     "source": [
      "obj-314",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-317",
      1
     ],
     "midpoints": [
      545.839889883995,
      558.0,
      576.839889883995,
      558.0
     ],
     "order": 0,
     "source": [
      "obj-316",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-317",
      0
     ],
     "midpoints": [
      545.839889883995,
      552.0,
      545.839889883995,
      552.0
     ],
     "order": 1,
     "source": [
      "obj-316",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-383",
      0
     ],
     "midpoints": [
      545.839889883995,
      588.0,
      531.7565589249134,
      588.0
     ],
     "order": 1,
     "source": [
      "obj-317",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-384",
      0
     ],
     "midpoints": [
      545.839889883995,
      597.0,
      561.0,
      597.0,
      561.0,
      603.0,
      584.0065589249134,
      603.0
     ],
     "order": 0,
     "source": [
      "obj-317",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-327",
      1
     ],
     "midpoints": [
      626.961408241207,
      884.5616595745087,
      542.2565589249134,
      884.5616595745087
     ],
     "source": [
      "obj-319",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1082.4416391138093,
      675.0,
      1260.0,
      675.0,
      1260.0,
      669.0,
      1273.5249688509957,
      669.0
     ],
     "source": [
      "obj-32",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-316",
      4
     ],
     "midpoints": [
      675.0118749141693,
      522.0,
      587.839889883995,
      522.0
     ],
     "source": [
      "obj-320",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-289",
      0
     ],
     "midpoints": [
      531.7565589249134,
      956.5616595745087,
      638.3149198111041,
      956.5616595745087,
      638.3149198111041,
      845.5616595745087,
      724.6552098393438,
      845.5616595745087
     ],
     "source": [
      "obj-326",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-326",
      1
     ],
     "midpoints": [
      531.7565589249134,
      917.5616595745087,
      569.7565589249134,
      917.5616595745087
     ],
     "order": 0,
     "source": [
      "obj-327",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-326",
      0
     ],
     "midpoints": [
      531.7565589249134,
      911.5616595745087,
      531.7565589249134,
      911.5616595745087
     ],
     "order": 1,
     "source": [
      "obj-327",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-533",
      0
     ],
     "midpoints": [
      1177.0379626443982,
      87.0,
      1164.0,
      87.0,
      1164.0,
      126.0,
      1177.0379626443982,
      126.0
     ],
     "source": [
      "obj-33",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-342",
      0
     ],
     "midpoints": [
      701.1095473261225,
      45.0,
      701.1095473261225,
      45.0
     ],
     "source": [
      "obj-341",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-344",
      0
     ],
     "midpoints": [
      701.1095473261225,
      75.0,
      701.1095473261225,
      75.0
     ],
     "source": [
      "obj-342",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-340",
      1
     ],
     "midpoints": [
      693.4428782852042,
      318.0,
      715.4704036161697,
      318.0
     ],
     "source": [
      "obj-343",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-340",
      0
     ],
     "midpoints": [
      684.4428782852042,
      318.0,
      681.4704036161697,
      318.0
     ],
     "source": [
      "obj-343",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-343",
      1
     ],
     "midpoints": [
      701.1095473261225,
      159.0,
      720.4428782852042,
      159.0
     ],
     "order": 0,
     "source": [
      "obj-344",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-343",
      0
     ],
     "midpoints": [
      701.1095473261225,
      159.0,
      684.4428782852042,
      159.0
     ],
     "order": 1,
     "source": [
      "obj-344",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-289",
      1
     ],
     "midpoints": [
      751.7565589249134,
      839.5616595745087,
      737.3149198111041,
      839.5616595745087,
      737.3149198111041,
      845.5616595745087,
      735.1552098393438,
      845.5616595745087
     ],
     "source": [
      "obj-349",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-37",
      1
     ],
     "midpoints": [
      105.74157357215881,
      555.0,
      134.2415735721588,
      555.0
     ],
     "order": 0,
     "source": [
      "obj-35",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-40",
      0
     ],
     "midpoints": [
      105.74157357215881,
      561.0,
      90.0,
      561.0,
      90.0,
      588.0,
      105.74157357215881,
      588.0
     ],
     "order": 1,
     "source": [
      "obj-35",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-38",
      1
     ],
     "midpoints": [
      167.2415735721588,
      555.0,
      198.2415735721588,
      555.0
     ],
     "order": 0,
     "source": [
      "obj-36",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-41",
      0
     ],
     "midpoints": [
      167.2415735721588,
      561.0,
      153.0,
      561.0,
      153.0,
      588.0,
      167.2415735721588,
      588.0
     ],
     "order": 1,
     "source": [
      "obj-36",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-590",
      1
     ],
     "source": [
      "obj-360",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-590",
      1
     ],
     "source": [
      "obj-361",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-364",
      0
     ],
     "midpoints": [
      879.1083081547276,
      45.0,
      879.1083081547276,
      45.0
     ],
     "source": [
      "obj-363",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-366",
      0
     ],
     "midpoints": [
      879.1083081547276,
      75.0,
      879.1083081547276,
      75.0
     ],
     "source": [
      "obj-364",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-362",
      1
     ],
     "midpoints": [
      871.4416391138093,
      315.0,
      893.4691644447748,
      315.0
     ],
     "source": [
      "obj-365",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-362",
      0
     ],
     "midpoints": [
      862.4416391138093,
      315.0,
      859.4691644447748,
      315.0
     ],
     "source": [
      "obj-365",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-365",
      1
     ],
     "midpoints": [
      879.1083081547276,
      162.0,
      898.4416391138093,
      162.0
     ],
     "order": 0,
     "source": [
      "obj-366",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-365",
      0
     ],
     "midpoints": [
      879.1083081547276,
      162.0,
      862.4416391138093,
      162.0
     ],
     "order": 1,
     "source": [
      "obj-366",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      0
     ],
     "midpoints": [
      39.30086198678373,
      756.0,
      35.5,
      756.0
     ],
     "source": [
      "obj-376",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-376",
      0
     ],
     "midpoints": [
      39.30086198678373,
      726.0,
      39.30086198678373,
      726.0
     ],
     "source": [
      "obj-378",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-380",
      0
     ],
     "midpoints": [
      103.24157357215881,
      726.0,
      103.24157357215881,
      726.0
     ],
     "source": [
      "obj-379",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      0
     ],
     "midpoints": [
      103.24157357215881,
      780.0,
      35.5,
      780.0
     ],
     "source": [
      "obj-380",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-382",
      0
     ],
     "midpoints": [
      167.2415735721588,
      726.0,
      167.2415735721588,
      726.0
     ],
     "source": [
      "obj-381",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      0
     ],
     "midpoints": [
      167.2415735721588,
      780.0,
      35.5,
      780.0
     ],
     "source": [
      "obj-382",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-390",
      0
     ],
     "midpoints": [
      531.7565589249134,
      633.0,
      531.7565589249134,
      633.0
     ],
     "source": [
      "obj-383",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-401",
      0
     ],
     "midpoints": [
      584.0065589249134,
      633.0,
      627.2340964376926,
      633.0
     ],
     "source": [
      "obj-384",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-397",
      0
     ],
     "midpoints": [
      911.3175529913815,
      726.0,
      911.3175529913815,
      726.0
     ],
     "source": [
      "obj-387",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-523",
      0
     ],
     "midpoints": [
      862.4416391138093,
      732.0,
      862.4416391138093,
      732.0
     ],
     "source": [
      "obj-389",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-148",
      0
     ],
     "midpoints": [
      40.24157357215881,
      645.0,
      30.0,
      645.0,
      30.0,
      693.0,
      68.70535448422788,
      693.0
     ],
     "order": 1,
     "source": [
      "obj-39",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-376",
      1
     ],
     "midpoints": [
      40.24157357215881,
      645.0,
      15.0,
      645.0,
      15.0,
      729.0,
      74.30086198678373,
      729.0
     ],
     "order": 0,
     "source": [
      "obj-39",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-48",
      0
     ],
     "midpoints": [
      40.24157357215881,
      645.0,
      53.91666904091835,
      645.0
     ],
     "order": 2,
     "source": [
      "obj-39",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-395",
      1
     ],
     "midpoints": [
      531.7565589249134,
      681.0,
      546.4700364172459,
      681.0
     ],
     "source": [
      "obj-390",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-397",
      4
     ],
     "midpoints": [
      1016.6944479230897,
      735.0,
      967.3175529913815,
      735.0
     ],
     "source": [
      "obj-391",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-383",
      1
     ],
     "midpoints": [
      554.4232279658318,
      486.0,
      531.0,
      486.0,
      531.0,
      480.0,
      498.0,
      480.0,
      498.0,
      594.0,
      542.2565589249134,
      594.0
     ],
     "source": [
      "obj-393",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-395",
      0
     ],
     "midpoints": [
      503.8832907103574,
      681.0,
      512.0655439198017,
      681.0
     ],
     "source": [
      "obj-394",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-392",
      0
     ],
     "midpoints": [
      512.0655439198017,
      708.0,
      512.0655439198017,
      708.0
     ],
     "order": 1,
     "source": [
      "obj-395",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-396",
      0
     ],
     "midpoints": [
      512.0655439198017,
      717.0,
      554.4232279658318,
      717.0
     ],
     "order": 0,
     "source": [
      "obj-395",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-523",
      1
     ],
     "midpoints": [
      911.3175529913815,
      762.0,
      894.0,
      762.0,
      894.0,
      735.0,
      883.4416391138093,
      735.0
     ],
     "source": [
      "obj-397",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-399",
      0
     ],
     "midpoints": [
      598.0433846229935,
      675.0,
      598.0433846229935,
      675.0
     ],
     "source": [
      "obj-398",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-396",
      0
     ],
     "midpoints": [
      598.0433846229935,
      708.0,
      555.0,
      708.0,
      555.0,
      720.0,
      554.4232279658318,
      720.0
     ],
     "order": 1,
     "source": [
      "obj-399",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-400",
      0
     ],
     "midpoints": [
      598.0433846229935,
      720.0,
      624.2031673581946,
      720.0
     ],
     "order": 0,
     "source": [
      "obj-399",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-5",
      1
     ],
     "midpoints": [
      1274.5249682549493,
      630.0,
      1278.0249682549493,
      630.0
     ],
     "source": [
      "obj-4",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-150",
      0
     ],
     "midpoints": [
      105.74157357215881,
      645.0,
      174.0,
      645.0,
      174.0,
      693.0,
      132.17699790000916,
      693.0
     ],
     "order": 1,
     "source": [
      "obj-40",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-380",
      1
     ],
     "midpoints": [
      105.74157357215881,
      645.0,
      174.0,
      645.0,
      174.0,
      696.0,
      147.0,
      696.0,
      147.0,
      726.0,
      137.2415735721588,
      726.0
     ],
     "order": 0,
     "source": [
      "obj-40",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-399",
      1
     ],
     "midpoints": [
      627.2340964376926,
      681.0,
      632.4478771204376,
      681.0
     ],
     "source": [
      "obj-401",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-384",
      1
     ],
     "midpoints": [
      610.8923108668673,
      594.0,
      594.5065589249134,
      594.0
     ],
     "source": [
      "obj-402",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-404",
      0
     ],
     "midpoints": [
      1714.5249682549493,
      858.0,
      1714.5249682549493,
      858.0
     ],
     "source": [
      "obj-403",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1714.5249682549493,
      930.0,
      1311.0,
      930.0,
      1311.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-404",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-404",
      1
     ],
     "midpoints": [
      1714.5249682549493,
      882.0,
      1718.0249682549493,
      882.0
     ],
     "source": [
      "obj-405",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-407",
      0
     ],
     "midpoints": [
      1686.5249688509957,
      858.0,
      1686.5249688509957,
      858.0
     ],
     "source": [
      "obj-406",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1686.5249688509957,
      930.0,
      1311.0,
      930.0,
      1311.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-407",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-407",
      1
     ],
     "midpoints": [
      1686.5249688509957,
      882.0,
      1692.5249688509957,
      882.0
     ],
     "source": [
      "obj-408",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-410",
      0
     ],
     "midpoints": [
      1659.191636133577,
      858.0,
      1659.191636133577,
      858.0
     ],
     "source": [
      "obj-409",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-233",
      0
     ],
     "midpoints": [
      167.2415735721588,
      645.0,
      200.09495272773984,
      645.0
     ],
     "order": 1,
     "source": [
      "obj-41",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-382",
      1
     ],
     "midpoints": [
      167.2415735721588,
      645.0,
      216.0,
      645.0,
      216.0,
      723.0,
      215.2415735721588,
      723.0
     ],
     "order": 0,
     "source": [
      "obj-41",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1659.191636133577,
      930.0,
      1311.0,
      930.0,
      1311.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-410",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-410",
      1
     ],
     "midpoints": [
      1659.191636133577,
      882.0,
      1664.191636133577,
      882.0
     ],
     "source": [
      "obj-411",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-413",
      0
     ],
     "midpoints": [
      1631.1916367296235,
      858.0,
      1631.1916367296235,
      858.0
     ],
     "source": [
      "obj-412",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1631.1916367296235,
      930.0,
      1311.0,
      930.0,
      1311.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-413",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-413",
      1
     ],
     "midpoints": [
      1631.1916367296235,
      882.0,
      1636.1916367296235,
      882.0
     ],
     "source": [
      "obj-414",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-416",
      0
     ],
     "midpoints": [
      1603.8583040122048,
      858.0,
      1603.8583040122048,
      858.0
     ],
     "source": [
      "obj-415",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1603.8583040122048,
      930.0,
      1311.0,
      930.0,
      1311.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-416",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-416",
      1
     ],
     "midpoints": [
      1603.8583040122048,
      882.0,
      1608.8583040122048,
      882.0
     ],
     "source": [
      "obj-417",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-419",
      0
     ],
     "midpoints": [
      1576.3006317454283,
      858.0,
      1576.3006317454283,
      858.0
     ],
     "source": [
      "obj-418",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1576.3006317454283,
      930.0,
      1311.0,
      930.0,
      1311.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-419",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-419",
      1
     ],
     "midpoints": [
      1576.3006317454283,
      882.0,
      1581.3006317454283,
      882.0
     ],
     "source": [
      "obj-420",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-422",
      0
     ],
     "midpoints": [
      1550.0954852676555,
      858.0,
      1550.0954852676555,
      858.0
     ],
     "source": [
      "obj-421",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1550.0954852676555,
      930.0,
      1311.0,
      930.0,
      1311.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-422",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-422",
      1
     ],
     "midpoints": [
      1550.0954852676555,
      882.0,
      1555.0954852676555,
      882.0
     ],
     "source": [
      "obj-423",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-425",
      0
     ],
     "midpoints": [
      1522.4416391138093,
      858.0,
      1522.4416391138093,
      858.0
     ],
     "source": [
      "obj-424",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1522.4416391138093,
      930.0,
      1311.0,
      930.0,
      1311.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-425",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-425",
      1
     ],
     "midpoints": [
      1522.4416391138093,
      882.0,
      1527.4416391138093,
      882.0
     ],
     "source": [
      "obj-426",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-405",
      0
     ],
     "midpoints": [
      1714.5249682549493,
      834.0,
      1714.5249682549493,
      834.0
     ],
     "source": [
      "obj-427",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-408",
      0
     ],
     "midpoints": [
      1686.5249688509957,
      834.0,
      1686.5249688509957,
      834.0
     ],
     "source": [
      "obj-428",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-411",
      0
     ],
     "midpoints": [
      1659.191636133577,
      834.0,
      1659.191636133577,
      834.0
     ],
     "source": [
      "obj-429",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-15",
      0
     ],
     "midpoints": [
      219.73409643769264,
      42.0,
      219.73409643769264,
      42.0
     ],
     "source": [
      "obj-43",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-414",
      0
     ],
     "midpoints": [
      1631.1916367296235,
      834.0,
      1631.1916367296235,
      834.0
     ],
     "source": [
      "obj-430",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-417",
      0
     ],
     "midpoints": [
      1603.8583040122048,
      834.0,
      1603.8583040122048,
      834.0
     ],
     "source": [
      "obj-431",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-420",
      0
     ],
     "midpoints": [
      1576.3006317454283,
      834.0,
      1576.3006317454283,
      834.0
     ],
     "source": [
      "obj-432",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-423",
      0
     ],
     "midpoints": [
      1550.0954852676555,
      834.0,
      1550.0954852676555,
      834.0
     ],
     "source": [
      "obj-433",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-426",
      0
     ],
     "midpoints": [
      1522.4416391138093,
      834.0,
      1522.4416391138093,
      834.0
     ],
     "source": [
      "obj-434",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-436",
      0
     ],
     "midpoints": [
      1494.5249682549493,
      858.0,
      1494.5249682549493,
      858.0
     ],
     "source": [
      "obj-435",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1494.5249682549493,
      930.0,
      1311.0,
      930.0,
      1311.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-436",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-436",
      1
     ],
     "midpoints": [
      1494.5249682549493,
      882.0,
      1498.0249682549493,
      882.0
     ],
     "source": [
      "obj-437",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-439",
      0
     ],
     "midpoints": [
      1466.5249688509957,
      858.0,
      1466.5249688509957,
      858.0
     ],
     "source": [
      "obj-438",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1466.5249688509957,
      930.0,
      1311.0,
      930.0,
      1311.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-439",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-24",
      0
     ],
     "midpoints": [
      1110.0954852676555,
      606.0,
      1110.0954852676555,
      606.0
     ],
     "source": [
      "obj-44",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-439",
      1
     ],
     "midpoints": [
      1466.5249688509957,
      882.0,
      1472.5249688509957,
      882.0
     ],
     "source": [
      "obj-440",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-442",
      0
     ],
     "midpoints": [
      1439.191636133577,
      858.0,
      1439.191636133577,
      858.0
     ],
     "source": [
      "obj-441",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1439.191636133577,
      930.0,
      1311.0,
      930.0,
      1311.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-442",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-442",
      1
     ],
     "midpoints": [
      1439.191636133577,
      882.0,
      1444.191636133577,
      882.0
     ],
     "source": [
      "obj-443",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-445",
      0
     ],
     "midpoints": [
      1411.1916367296235,
      858.0,
      1411.1916367296235,
      858.0
     ],
     "source": [
      "obj-444",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1411.1916367296235,
      930.0,
      1311.0,
      930.0,
      1311.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-445",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-445",
      1
     ],
     "midpoints": [
      1411.1916367296235,
      882.0,
      1416.1916367296235,
      882.0
     ],
     "source": [
      "obj-446",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-448",
      0
     ],
     "midpoints": [
      1383.8583040122048,
      858.0,
      1383.8583040122048,
      858.0
     ],
     "source": [
      "obj-447",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1383.8583040122048,
      930.0,
      1311.0,
      930.0,
      1311.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-448",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-448",
      1
     ],
     "midpoints": [
      1383.8583040122048,
      882.0,
      1388.8583040122048,
      882.0
     ],
     "source": [
      "obj-449",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-36",
      1
     ],
     "midpoints": [
      166.7415735721588,
      489.0,
      198.2415735721588,
      489.0
     ],
     "source": [
      "obj-45",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-451",
      0
     ],
     "midpoints": [
      1356.3006317454283,
      858.0,
      1356.3006317454283,
      858.0
     ],
     "source": [
      "obj-450",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1356.3006317454283,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-451",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-451",
      1
     ],
     "midpoints": [
      1356.3006317454283,
      882.0,
      1361.3006317454283,
      882.0
     ],
     "source": [
      "obj-452",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-454",
      0
     ],
     "midpoints": [
      1330.0954852676555,
      858.0,
      1330.0954852676555,
      858.0
     ],
     "source": [
      "obj-453",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1330.0954852676555,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-454",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-454",
      1
     ],
     "midpoints": [
      1330.0954852676555,
      882.0,
      1335.0954852676555,
      882.0
     ],
     "source": [
      "obj-455",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-457",
      0
     ],
     "midpoints": [
      1302.4416391138093,
      858.0,
      1302.4416391138093,
      858.0
     ],
     "source": [
      "obj-456",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1302.4416391138093,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-457",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-457",
      1
     ],
     "midpoints": [
      1302.4416391138093,
      882.0,
      1307.4416391138093,
      882.0
     ],
     "source": [
      "obj-458",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-437",
      0
     ],
     "midpoints": [
      1494.5249682549493,
      834.0,
      1494.5249682549493,
      834.0
     ],
     "source": [
      "obj-459",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-35",
      1
     ],
     "midpoints": [
      102.74157357215881,
      492.0,
      165.0,
      492.0,
      165.0,
      525.0,
      134.7415735721588,
      525.0
     ],
     "source": [
      "obj-46",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-440",
      0
     ],
     "midpoints": [
      1466.5249688509957,
      834.0,
      1466.5249688509957,
      834.0
     ],
     "source": [
      "obj-460",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-443",
      0
     ],
     "midpoints": [
      1439.191636133577,
      834.0,
      1439.191636133577,
      834.0
     ],
     "source": [
      "obj-461",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-446",
      0
     ],
     "midpoints": [
      1411.1916367296235,
      834.0,
      1411.1916367296235,
      834.0
     ],
     "source": [
      "obj-462",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-449",
      0
     ],
     "midpoints": [
      1383.8583040122048,
      834.0,
      1383.8583040122048,
      834.0
     ],
     "source": [
      "obj-463",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-452",
      0
     ],
     "midpoints": [
      1356.3006317454283,
      834.0,
      1356.3006317454283,
      834.0
     ],
     "source": [
      "obj-464",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-455",
      0
     ],
     "midpoints": [
      1330.0954852676555,
      834.0,
      1330.0954852676555,
      834.0
     ],
     "source": [
      "obj-465",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-458",
      0
     ],
     "midpoints": [
      1302.4416391138093,
      834.0,
      1302.4416391138093,
      834.0
     ],
     "source": [
      "obj-466",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-468",
      0
     ],
     "midpoints": [
      1274.5249682549493,
      858.0,
      1274.5249682549493,
      858.0
     ],
     "source": [
      "obj-467",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1274.5249682549493,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-468",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-468",
      1
     ],
     "midpoints": [
      1274.5249682549493,
      882.0,
      1278.0249682549493,
      882.0
     ],
     "source": [
      "obj-469",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-31",
      1
     ],
     "midpoints": [
      40.24157357215881,
      516.0,
      66.0,
      516.0,
      66.0,
      522.0,
      72.24157357215881,
      522.0
     ],
     "source": [
      "obj-47",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-471",
      0
     ],
     "midpoints": [
      1246.5249688509957,
      858.0,
      1246.5249688509957,
      858.0
     ],
     "source": [
      "obj-470",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1246.5249688509957,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-471",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-471",
      1
     ],
     "midpoints": [
      1246.5249688509957,
      882.0,
      1252.5249688509957,
      882.0
     ],
     "source": [
      "obj-472",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-474",
      0
     ],
     "midpoints": [
      1219.191636133577,
      858.0,
      1219.191636133577,
      858.0
     ],
     "source": [
      "obj-473",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1219.191636133577,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-474",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-474",
      1
     ],
     "midpoints": [
      1219.191636133577,
      882.0,
      1224.191636133577,
      882.0
     ],
     "source": [
      "obj-475",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-477",
      0
     ],
     "midpoints": [
      1191.1916367296235,
      858.0,
      1191.1916367296235,
      858.0
     ],
     "source": [
      "obj-476",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1191.1916367296235,
      930.0,
      1260.0,
      930.0,
      1260.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-477",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-477",
      1
     ],
     "midpoints": [
      1191.1916367296235,
      882.0,
      1196.1916367296235,
      882.0
     ],
     "source": [
      "obj-478",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-480",
      0
     ],
     "midpoints": [
      1163.8583040122048,
      858.0,
      1163.8583040122048,
      858.0
     ],
     "source": [
      "obj-479",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1163.8583040122048,
      930.0,
      1260.0,
      930.0,
      1260.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-480",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-480",
      1
     ],
     "midpoints": [
      1163.8583040122048,
      882.0,
      1168.8583040122048,
      882.0
     ],
     "source": [
      "obj-481",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-483",
      0
     ],
     "midpoints": [
      1136.3006317454283,
      858.0,
      1136.3006317454283,
      858.0
     ],
     "source": [
      "obj-482",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1136.3006317454283,
      930.0,
      1260.0,
      930.0,
      1260.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-483",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-483",
      1
     ],
     "midpoints": [
      1136.3006317454283,
      882.0,
      1141.3006317454283,
      882.0
     ],
     "source": [
      "obj-484",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-486",
      0
     ],
     "midpoints": [
      1110.0954852676555,
      858.0,
      1110.0954852676555,
      858.0
     ],
     "source": [
      "obj-485",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1110.0954852676555,
      930.0,
      1260.0,
      930.0,
      1260.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-486",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-486",
      1
     ],
     "midpoints": [
      1110.0954852676555,
      882.0,
      1115.0954852676555,
      882.0
     ],
     "source": [
      "obj-487",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-489",
      0
     ],
     "midpoints": [
      1082.4416391138093,
      858.0,
      1082.4416391138093,
      858.0
     ],
     "source": [
      "obj-488",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1082.4416391138093,
      930.0,
      1260.0,
      930.0,
      1260.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-489",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-50",
      0
     ],
     "midpoints": [
      328.70631924271584,
      546.0,
      328.70631924271584,
      546.0
     ],
     "order": 2,
     "source": [
      "obj-49",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-53",
      1
     ],
     "midpoints": [
      328.70631924271584,
      552.0,
      385.28965082764626,
      552.0
     ],
     "order": 0,
     "source": [
      "obj-49",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-53",
      0
     ],
     "midpoints": [
      328.70631924271584,
      552.0,
      370.28965082764626,
      552.0
     ],
     "order": 1,
     "source": [
      "obj-49",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-489",
      1
     ],
     "midpoints": [
      1082.4416391138093,
      882.0,
      1087.4416391138093,
      882.0
     ],
     "source": [
      "obj-490",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-469",
      0
     ],
     "midpoints": [
      1274.5249682549493,
      834.0,
      1274.5249682549493,
      834.0
     ],
     "source": [
      "obj-491",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-472",
      0
     ],
     "midpoints": [
      1246.5249688509957,
      834.0,
      1246.5249688509957,
      834.0
     ],
     "source": [
      "obj-492",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-475",
      0
     ],
     "midpoints": [
      1219.191636133577,
      834.0,
      1219.191636133577,
      834.0
     ],
     "source": [
      "obj-493",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-478",
      0
     ],
     "midpoints": [
      1191.1916367296235,
      834.0,
      1191.1916367296235,
      834.0
     ],
     "source": [
      "obj-494",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-481",
      0
     ],
     "midpoints": [
      1163.8583040122048,
      834.0,
      1163.8583040122048,
      834.0
     ],
     "source": [
      "obj-495",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-484",
      0
     ],
     "midpoints": [
      1136.3006317454283,
      834.0,
      1136.3006317454283,
      834.0
     ],
     "source": [
      "obj-496",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-487",
      0
     ],
     "midpoints": [
      1110.0954852676555,
      834.0,
      1110.0954852676555,
      834.0
     ],
     "source": [
      "obj-497",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-490",
      0
     ],
     "midpoints": [
      1082.4416391138093,
      834.0,
      1082.4416391138093,
      834.0
     ],
     "source": [
      "obj-498",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-500",
      0
     ],
     "midpoints": [
      1054.5249682549493,
      858.0,
      1054.5249682549493,
      858.0
     ],
     "source": [
      "obj-499",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1274.5249682549493,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-5",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-176",
      0
     ],
     "midpoints": [
      328.70631924271584,
      582.0,
      334.45631924271584,
      582.0
     ],
     "source": [
      "obj-50",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1054.5249682549493,
      930.0,
      1260.0,
      930.0,
      1260.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-500",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-500",
      1
     ],
     "midpoints": [
      1054.5249682549493,
      882.0,
      1058.0249682549493,
      882.0
     ],
     "source": [
      "obj-501",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-503",
      0
     ],
     "midpoints": [
      1026.5249688509957,
      858.0,
      1026.5249688509957,
      858.0
     ],
     "source": [
      "obj-502",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      1026.5249688509957,
      930.0,
      1260.0,
      930.0,
      1260.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-503",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-503",
      1
     ],
     "midpoints": [
      1026.5249688509957,
      882.0,
      1032.5249688509957,
      882.0
     ],
     "source": [
      "obj-504",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-506",
      0
     ],
     "midpoints": [
      999.191636133577,
      858.0,
      999.191636133577,
      858.0
     ],
     "source": [
      "obj-505",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      999.191636133577,
      930.0,
      1260.0,
      930.0,
      1260.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-506",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-506",
      1
     ],
     "midpoints": [
      999.191636133577,
      882.0,
      1004.191636133577,
      882.0
     ],
     "source": [
      "obj-507",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-509",
      0
     ],
     "midpoints": [
      971.1916367296235,
      858.0,
      971.1916367296235,
      858.0
     ],
     "source": [
      "obj-508",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      971.1916367296235,
      930.0,
      1260.0,
      930.0,
      1260.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-509",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-32",
      1
     ],
     "midpoints": [
      1082.4416391138093,
      630.0,
      1087.4416391138093,
      630.0
     ],
     "source": [
      "obj-51",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-509",
      1
     ],
     "midpoints": [
      971.1916367296235,
      882.0,
      976.1916367296235,
      882.0
     ],
     "source": [
      "obj-510",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-512",
      0
     ],
     "midpoints": [
      943.8583040122048,
      858.0,
      943.8583040122048,
      858.0
     ],
     "source": [
      "obj-511",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      943.8583040122048,
      930.0,
      1260.0,
      930.0,
      1260.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-512",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-512",
      1
     ],
     "midpoints": [
      943.8583040122048,
      882.0,
      948.8583040122048,
      882.0
     ],
     "source": [
      "obj-513",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-515",
      0
     ],
     "midpoints": [
      916.3006317454283,
      858.0,
      916.3006317454283,
      858.0
     ],
     "source": [
      "obj-514",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      916.3006317454283,
      930.0,
      1260.0,
      930.0,
      1260.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-515",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-515",
      1
     ],
     "midpoints": [
      916.3006317454283,
      882.0,
      921.3006317454283,
      882.0
     ],
     "source": [
      "obj-516",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-518",
      0
     ],
     "midpoints": [
      890.0954852676555,
      858.0,
      890.0954852676555,
      858.0
     ],
     "source": [
      "obj-517",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      890.0954852676555,
      930.0,
      1260.0,
      930.0,
      1260.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-518",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-518",
      1
     ],
     "midpoints": [
      890.0954852676555,
      882.0,
      895.0954852676555,
      882.0
     ],
     "source": [
      "obj-519",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-27",
      1
     ],
     "midpoints": [
      1169.37129360348,
      318.0,
      1191.3988189344454,
      318.0
     ],
     "source": [
      "obj-52",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-27",
      0
     ],
     "midpoints": [
      1160.37129360348,
      318.0,
      1157.3988189344454,
      318.0
     ],
     "source": [
      "obj-52",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-521",
      0
     ],
     "midpoints": [
      862.4416391138093,
      858.0,
      862.4416391138093,
      858.0
     ],
     "source": [
      "obj-520",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      0
     ],
     "midpoints": [
      862.4416391138093,
      930.0,
      1260.0,
      930.0,
      1260.0,
      921.0,
      1273.5249688509957,
      921.0
     ],
     "source": [
      "obj-521",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-521",
      1
     ],
     "midpoints": [
      862.4416391138093,
      882.0,
      867.4416391138093,
      882.0
     ],
     "source": [
      "obj-522",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-532",
      0
     ],
     "midpoints": [
      862.4416391138093,
      762.0,
      862.4416391138093,
      762.0
     ],
     "source": [
      "obj-523",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-501",
      0
     ],
     "midpoints": [
      1054.5249682549493,
      834.0,
      1054.5249682549493,
      834.0
     ],
     "source": [
      "obj-524",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-504",
      0
     ],
     "midpoints": [
      1026.5249688509957,
      834.0,
      1026.5249688509957,
      834.0
     ],
     "source": [
      "obj-525",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-507",
      0
     ],
     "midpoints": [
      999.191636133577,
      834.0,
      999.191636133577,
      834.0
     ],
     "source": [
      "obj-526",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-510",
      0
     ],
     "midpoints": [
      971.1916367296235,
      834.0,
      971.1916367296235,
      834.0
     ],
     "source": [
      "obj-527",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-513",
      0
     ],
     "midpoints": [
      943.8583040122048,
      834.0,
      943.8583040122048,
      834.0
     ],
     "source": [
      "obj-528",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-516",
      0
     ],
     "midpoints": [
      916.3006317454283,
      834.0,
      916.3006317454283,
      834.0
     ],
     "source": [
      "obj-529",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-535",
      0
     ],
     "midpoints": [
      370.28965082764626,
      582.0,
      370.28965082764626,
      582.0
     ],
     "source": [
      "obj-53",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-519",
      0
     ],
     "midpoints": [
      890.0954852676555,
      834.0,
      890.0954852676555,
      834.0
     ],
     "source": [
      "obj-530",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-522",
      0
     ],
     "midpoints": [
      862.4416391138093,
      834.0,
      862.4416391138093,
      834.0
     ],
     "source": [
      "obj-531",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-427",
      0
     ],
     "midpoints": [
      1325.5041391138093,
      792.0,
      1714.5249682549493,
      792.0
     ],
     "source": [
      "obj-532",
      31
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-428",
      0
     ],
     "midpoints": [
      1310.5666391138093,
      792.0,
      1686.5249688509957,
      792.0
     ],
     "source": [
      "obj-532",
      30
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-429",
      0
     ],
     "midpoints": [
      1295.6291391138093,
      792.0,
      1659.191636133577,
      792.0
     ],
     "source": [
      "obj-532",
      29
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-430",
      0
     ],
     "midpoints": [
      1280.6916391138093,
      792.0,
      1631.1916367296235,
      792.0
     ],
     "source": [
      "obj-532",
      28
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-431",
      0
     ],
     "midpoints": [
      1265.7541391138093,
      792.0,
      1603.8583040122048,
      792.0
     ],
     "source": [
      "obj-532",
      27
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-432",
      0
     ],
     "midpoints": [
      1250.8166391138093,
      792.0,
      1576.3006317454283,
      792.0
     ],
     "source": [
      "obj-532",
      26
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-433",
      0
     ],
     "midpoints": [
      1235.8791391138093,
      792.0,
      1550.0954852676555,
      792.0
     ],
     "source": [
      "obj-532",
      25
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-434",
      0
     ],
     "midpoints": [
      1220.9416391138093,
      792.0,
      1522.4416391138093,
      792.0
     ],
     "source": [
      "obj-532",
      24
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-459",
      0
     ],
     "midpoints": [
      1206.0041391138093,
      792.0,
      1494.5249682549493,
      792.0
     ],
     "source": [
      "obj-532",
      23
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-460",
      0
     ],
     "midpoints": [
      1191.0666391138093,
      792.0,
      1466.5249688509957,
      792.0
     ],
     "source": [
      "obj-532",
      22
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-461",
      0
     ],
     "midpoints": [
      1176.1291391138093,
      792.0,
      1439.191636133577,
      792.0
     ],
     "source": [
      "obj-532",
      21
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-462",
      0
     ],
     "midpoints": [
      1161.1916391138093,
      792.0,
      1411.1916367296235,
      792.0
     ],
     "source": [
      "obj-532",
      20
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-463",
      0
     ],
     "midpoints": [
      1146.2541391138093,
      792.0,
      1383.8583040122048,
      792.0
     ],
     "source": [
      "obj-532",
      19
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-464",
      0
     ],
     "midpoints": [
      1131.3166391138093,
      801.0,
      1356.3006317454283,
      801.0
     ],
     "source": [
      "obj-532",
      18
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-465",
      0
     ],
     "midpoints": [
      1116.3791391138093,
      801.0,
      1330.0954852676555,
      801.0
     ],
     "source": [
      "obj-532",
      17
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-466",
      0
     ],
     "midpoints": [
      1101.4416391138093,
      801.0,
      1302.4416391138093,
      801.0
     ],
     "source": [
      "obj-532",
      16
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-491",
      0
     ],
     "midpoints": [
      1086.5041391138093,
      798.0,
      1274.5249682549493,
      798.0
     ],
     "source": [
      "obj-532",
      15
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-492",
      0
     ],
     "midpoints": [
      1071.5666391138093,
      798.0,
      1246.5249688509957,
      798.0
     ],
     "source": [
      "obj-532",
      14
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-493",
      0
     ],
     "midpoints": [
      1056.6291391138093,
      798.0,
      1219.191636133577,
      798.0
     ],
     "source": [
      "obj-532",
      13
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-494",
      0
     ],
     "midpoints": [
      1041.6916391138093,
      798.0,
      1191.1916367296235,
      798.0
     ],
     "source": [
      "obj-532",
      12
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-495",
      0
     ],
     "midpoints": [
      1026.7541391138093,
      801.0,
      1163.8583040122048,
      801.0
     ],
     "source": [
      "obj-532",
      11
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-496",
      0
     ],
     "midpoints": [
      1011.8166391138093,
      801.0,
      1136.3006317454283,
      801.0
     ],
     "source": [
      "obj-532",
      10
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-497",
      0
     ],
     "midpoints": [
      996.8791391138093,
      798.0,
      1110.0954852676555,
      798.0
     ],
     "source": [
      "obj-532",
      9
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-498",
      0
     ],
     "midpoints": [
      981.9416391138093,
      801.0,
      1082.4416391138093,
      801.0
     ],
     "source": [
      "obj-532",
      8
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-524",
      0
     ],
     "midpoints": [
      967.0041391138093,
      801.0,
      1054.5249682549493,
      801.0
     ],
     "source": [
      "obj-532",
      7
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-525",
      0
     ],
     "midpoints": [
      952.0666391138093,
      801.0,
      1026.5249688509957,
      801.0
     ],
     "source": [
      "obj-532",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-526",
      0
     ],
     "midpoints": [
      937.1291391138093,
      801.0,
      999.191636133577,
      801.0
     ],
     "source": [
      "obj-532",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-527",
      0
     ],
     "midpoints": [
      922.1916391138093,
      798.0,
      971.1916367296235,
      798.0
     ],
     "source": [
      "obj-532",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-528",
      0
     ],
     "midpoints": [
      907.2541391138093,
      798.0,
      943.8583040122048,
      798.0
     ],
     "source": [
      "obj-532",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-529",
      0
     ],
     "midpoints": [
      892.3166391138093,
      798.0,
      916.3006317454283,
      798.0
     ],
     "source": [
      "obj-532",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-530",
      0
     ],
     "midpoints": [
      877.3791391138093,
      798.0,
      890.0954852676555,
      798.0
     ],
     "source": [
      "obj-532",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-531",
      0
     ],
     "midpoints": [
      862.4416391138093,
      792.0,
      862.4416391138093,
      792.0
     ],
     "source": [
      "obj-532",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-52",
      1
     ],
     "midpoints": [
      1177.0379626443982,
      165.0,
      1196.37129360348,
      165.0
     ],
     "order": 0,
     "source": [
      "obj-533",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-52",
      0
     ],
     "midpoints": [
      1177.0379626443982,
      159.0,
      1160.37129360348,
      159.0
     ],
     "order": 1,
     "source": [
      "obj-533",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-538",
      0
     ],
     "midpoints": [
      370.28965082764626,
      720.0,
      395.28965082764626,
      720.0
     ],
     "order": 1,
     "source": [
      "obj-535",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-582",
      1
     ],
     "order": 0,
     "source": [
      "obj-535",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-537",
      0
     ],
     "midpoints": [
      360.28965082764626,
      795.8493145704269,
      360.28965082764626,
      795.8493145704269
     ],
     "source": [
      "obj-536",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-534",
      0
     ],
     "midpoints": [
      360.28965082764626,
      825.8493145704269,
      317.11112254858017,
      825.8493145704269
     ],
     "source": [
      "obj-537",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-537",
      1
     ],
     "midpoints": [
      395.28965082764626,
      762.8493145704269,
      395.28965082764626,
      762.8493145704269
     ],
     "source": [
      "obj-538",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-4",
      0
     ],
     "midpoints": [
      1274.5249682549493,
      579.0,
      1274.5249682549493,
      579.0
     ],
     "source": [
      "obj-54",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-535",
      1
     ],
     "midpoints": [
      399.2618774473667,
      618.0,
      399.28965082764626,
      618.0
     ],
     "source": [
      "obj-540",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-554",
      0
     ],
     "midpoints": [
      1034.1789681054306,
      45.0,
      1034.1789681054306,
      45.0
     ],
     "source": [
      "obj-553",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-10",
      0
     ],
     "midpoints": [
      1034.1789681054306,
      75.0,
      1011.0,
      75.0,
      1011.0,
      123.0,
      1034.1789681054306,
      123.0
     ],
     "source": [
      "obj-554",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-552",
      1
     ],
     "midpoints": [
      1026.5122990645123,
      318.0,
      1048.5398243954778,
      318.0
     ],
     "source": [
      "obj-555",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-552",
      0
     ],
     "midpoints": [
      1017.5122990645123,
      318.0,
      1014.5398243954778,
      318.0
     ],
     "source": [
      "obj-555",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-8",
      0
     ],
     "midpoints": [
      1246.5249688509957,
      579.0,
      1246.5249688509957,
      579.0
     ],
     "source": [
      "obj-56",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-25",
      0
     ],
     "midpoints": [
      1219.191636133577,
      579.0,
      1219.191636133577,
      579.0
     ],
     "source": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-17",
      0
     ],
     "midpoints": [
      1191.1916367296235,
      579.0,
      1191.1916367296235,
      579.0
     ],
     "source": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-590",
      0
     ],
     "midpoints": [
      784.2077568287277,
      1024.1780589818954,
      784.2077568287277,
      1024.1780589818954
     ],
     "source": [
      "obj-589",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-20",
      0
     ],
     "midpoints": [
      1163.8583040122048,
      579.0,
      1163.8583040122048,
      579.0
     ],
     "source": [
      "obj-59",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-348",
      0
     ],
     "source": [
      "obj-590",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1246.5249688509957,
      666.0,
      1273.5249688509957,
      666.0
     ],
     "source": [
      "obj-6",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-23",
      0
     ],
     "midpoints": [
      1136.3006317454283,
      579.0,
      1136.3006317454283,
      579.0
     ],
     "source": [
      "obj-60",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-242",
      0
     ],
     "midpoints": [
      305.0518267452717,
      651.0,
      276.6510966873169,
      651.0
     ],
     "source": [
      "obj-62",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-62",
      0
     ],
     "midpoints": [
      292.23409500718117,
      615.0,
      305.0518267452717,
      615.0
     ],
     "source": [
      "obj-63",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-258",
      0
     ],
     "midpoints": [
      531.7565589249134,
      794.5616595745087,
      531.7565589249134,
      794.5616595745087
     ],
     "source": [
      "obj-64",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-28",
      0
     ],
     "midpoints": [
      1110.0954852676555,
      579.0,
      1110.0954852676555,
      579.0
     ],
     "source": [
      "obj-65",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-70",
      0
     ],
     "midpoints": [
      1330.3969571833659,
      45.0,
      1330.3969571833659,
      45.0
     ],
     "source": [
      "obj-68",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-51",
      0
     ],
     "midpoints": [
      1082.4416391138093,
      579.0,
      1082.4416391138093,
      579.0
     ],
     "source": [
      "obj-69",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-11",
      1
     ],
     "midpoints": [
      324.17854061722755,
      165.0,
      239.0674273967743,
      165.0
     ],
     "source": [
      "obj-7",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-11",
      0
     ],
     "midpoints": [
      211.95631828904152,
      165.0,
      203.0674273967743,
      165.0
     ],
     "source": [
      "obj-7",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-66",
      0
     ],
     "midpoints": [
      1330.3969571833659,
      75.0,
      1305.0,
      75.0,
      1305.0,
      123.0,
      1330.3969571833659,
      123.0
     ],
     "source": [
      "obj-70",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-67",
      1
     ],
     "midpoints": [
      1322.7302881424475,
      318.0,
      1344.757813473413,
      318.0
     ],
     "source": [
      "obj-71",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-67",
      0
     ],
     "midpoints": [
      1313.7302881424475,
      318.0,
      1310.757813473413,
      318.0
     ],
     "source": [
      "obj-71",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-6",
      1
     ],
     "midpoints": [
      1246.5249688509957,
      630.0,
      1252.5249688509957,
      630.0
     ],
     "source": [
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-81",
      0
     ],
     "midpoints": [
      1026.5249688509957,
      606.0,
      1026.5249688509957,
      606.0
     ],
     "source": [
      "obj-80",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      1026.5249688509957,
      675.0,
      1260.0,
      675.0,
      1260.0,
      669.0,
      1273.5249688509957,
      669.0
     ],
     "source": [
      "obj-81",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-81",
      1
     ],
     "midpoints": [
      1026.5249688509957,
      630.0,
      1032.5249688509957,
      630.0
     ],
     "source": [
      "obj-82",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-84",
      0
     ],
     "midpoints": [
      999.191636133577,
      606.0,
      999.191636133577,
      606.0
     ],
     "source": [
      "obj-83",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      999.191636133577,
      675.0,
      1260.0,
      675.0,
      1260.0,
      669.0,
      1273.5249688509957,
      669.0
     ],
     "source": [
      "obj-84",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-84",
      1
     ],
     "midpoints": [
      999.191636133577,
      624.0,
      1004.191636133577,
      624.0
     ],
     "source": [
      "obj-85",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-87",
      0
     ],
     "midpoints": [
      971.1916367296235,
      606.0,
      971.1916367296235,
      606.0
     ],
     "source": [
      "obj-86",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      971.1916367296235,
      675.0,
      1260.0,
      675.0,
      1260.0,
      669.0,
      1273.5249688509957,
      669.0
     ],
     "source": [
      "obj-87",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-87",
      1
     ],
     "midpoints": [
      971.1916367296235,
      630.0,
      976.1916367296235,
      630.0
     ],
     "source": [
      "obj-88",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-90",
      0
     ],
     "midpoints": [
      943.8583040122048,
      606.0,
      943.8583040122048,
      606.0
     ],
     "source": [
      "obj-89",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-6",
      0
     ],
     "midpoints": [
      1246.5249688509957,
      606.0,
      1246.5249688509957,
      606.0
     ],
     "source": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      943.8583040122048,
      675.0,
      1260.0,
      675.0,
      1260.0,
      669.0,
      1273.5249688509957,
      669.0
     ],
     "source": [
      "obj-90",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      1
     ],
     "midpoints": [
      943.8583040122048,
      630.0,
      948.8583040122048,
      630.0
     ],
     "source": [
      "obj-91",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-93",
      0
     ],
     "midpoints": [
      916.3006317454283,
      606.0,
      916.3006317454283,
      606.0
     ],
     "source": [
      "obj-92",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "midpoints": [
      916.3006317454283,
      675.0,
      1260.0,
      675.0,
      1260.0,
      669.0,
      1273.5249688509957,
      669.0
     ],
     "source": [
      "obj-93",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-93",
      1
     ],
     "midpoints": [
      916.3006317454283,
      630.0,
      921.3006317454283,
      630.0
     ],
     "source": [
      "obj-94",
      0
     ]
    }
   },
   {
    "patchline": {
     "color": [
      0.755644679069519,
      0.278636664152145,
      0.629967391490936,
      1.0
     ],
     "destination": [
      "obj-120",
      0
     ],
     "midpoints": [
      890.0954852676555,
      606.0,
      890.0954852676555,
      606.0
     ],
     "source": [
      "obj-95",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fx_lb",
      0
     ],
     "destination": [
      "fx_del",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fx_del",
      0
     ],
     "destination": [
      "fx_m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fx_m0",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fx_del",
      0
     ],
     "destination": [
      "fx_m1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fx_m1",
      0
     ],
     "destination": [
      "obj-240",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fx_del",
      0
     ],
     "destination": [
      "fx_m2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fx_m2",
      0
     ],
     "destination": [
      "obj-257",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fx_del",
      0
     ],
     "destination": [
      "fx_m3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fx_m3",
      0
     ],
     "destination": [
      "obj-345",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fx_del",
      0
     ],
     "destination": [
      "fx_m4",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fx_m4",
      0
     ],
     "destination": [
      "obj-367",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "mL",
      0
     ],
     "destination": [
      "lim",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "mR",
      0
     ],
     "destination": [
      "lim",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lim",
      0
     ],
     "destination": [
      "out",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lim",
      1
     ],
     "destination": [
      "out",
      1
     ]
    }
   }
  ],
  "parameters": {
   "obj-11": [
    "live.gain~[1]",
    "live.gain~",
    0
   ],
   "obj-238": [
    "live.gain~[2]",
    "live.gain~",
    0
   ],
   "obj-255": [
    "live.gain~[3]",
    "live.gain~",
    0
   ],
   "obj-343": [
    "live.gain~[4]",
    "live.gain~",
    0
   ],
   "obj-365": [
    "live.gain~[5]",
    "live.gain~",
    0
   ],
   "obj-52": [
    "live.gain~[7]",
    "live.gain~",
    0
   ],
   "obj-555": [
    "live.gain~[6]",
    "live.gain~",
    0
   ],
   "obj-71": [
    "live.gain~[8]",
    "live.gain~",
    0
   ],
   "parameterbanks": {},
   "inherited_shortname": 1
  },
  "dependency_cache": [
   {
    "name": "sample_vceA.maxpat",
    "bootpath": "~/Desktop/bryans sampler",
    "patcherrelativepath": ".",
    "type": "JSON",
    "implicit": 1
   },
   {
    "name": "sample_vceB.maxpat",
    "bootpath": "~/Desktop/bryans sampler",
    "patcherrelativepath": ".",
    "type": "JSON",
    "implicit": 1
   },
   {
    "name": "sample_vceC.maxpat",
    "bootpath": "~/Desktop/bryans sampler",
    "patcherrelativepath": ".",
    "type": "JSON",
    "implicit": 1
   },
   {
    "name": "sample_vceD.maxpat",
    "bootpath": "~/Desktop/bryans sampler",
    "patcherrelativepath": ".",
    "type": "JSON",
    "implicit": 1
   },
   {
    "name": "sample_vceE.maxpat",
    "bootpath": "~/Desktop/bryans sampler",
    "patcherrelativepath": ".",
    "type": "JSON",
    "implicit": 1
   },
   {
    "name": "sample_vceF.maxpat",
    "bootpath": "~/Desktop/bryans sampler",
    "patcherrelativepath": ".",
    "type": "JSON",
    "implicit": 1
   }
  ],
  "autosave": 0,
  "styles": [
   {
    "name": "Audiomix",
    "default": {
     "bgfillcolor": {
      "type": "gradient",
      "color1": [
       0.376471,
       0.384314,
       0.4,
       1.0
      ],
      "color2": [
       0.290196,
       0.309804,
       0.301961,
       1.0
      ],
      "color": [
       0.290196,
       0.309804,
       0.301961,
       1.0
      ],
      "angle": 270.0,
      "proportion": 0.39
     }
    },
    "parentstyle": "",
    "multi": 0
   },
   {
    "name": "Default 4 New Patchers",
    "default": {
     "fontsize": [
      10.0
     ]
    },
    "parentstyle": "",
    "multi": 0
   },
   {
    "name": "Max 12 Regular",
    "parentstyle": "",
    "multi": 0
   }
  ]
 }
}