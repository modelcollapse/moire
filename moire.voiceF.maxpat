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
   858.0,
   303.0,
   788.0,
   1000.0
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
     "id": "in",
     "maxclass": "newobj",
     "text": "in 1",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "hit",
     "maxclass": "newobj",
     "text": "t b b b b",
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang"
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "poly",
     "maxclass": "newobj",
     "text": "thispoly~",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "int",
      "int"
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "busy",
     "maxclass": "message",
     "text": "1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "wake",
     "maxclass": "message",
     "text": "mute 0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "r-pos",
     "maxclass": "newobj",
     "text": "receive vpos_F",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "pos",
     "maxclass": "newobj",
     "text": "f 0.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "r-rate",
     "maxclass": "newobj",
     "text": "receive vrate_F",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "rate",
     "maxclass": "newobj",
     "text": "f 1.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "r-time",
     "maxclass": "newobj",
     "text": "receive vtime_F",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "time",
     "maxclass": "newobj",
     "text": "f 1000.",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "rate-sig",
     "maxclass": "newobj",
     "text": "sig~ 0.",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "player",
     "maxclass": "newobj",
     "text": "groove~ sampleF 2 @loop 0",
     "numinlets": 3,
     "numoutlets": 3,
     "outlettype": [
      "signal",
      "signal",
      "signal"
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "timing",
     "maxclass": "newobj",
     "text": "t f f",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "float",
      "float"
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "fade",
     "maxclass": "newobj",
     "text": "expr min(5.\\,$f1/4.)",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "fadeat",
     "maxclass": "newobj",
     "text": "expr max(0.\\,$f1-2.*min(5.\\,$f1/4.))",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "envpack",
     "maxclass": "newobj",
     "text": "pack f f",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "envmsg",
     "maxclass": "message",
     "text": "0, 1 $1 1 $2 0 $1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "env",
     "maxclass": "newobj",
     "text": "line~",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "bang"
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "clear-receive",
     "maxclass": "newobj",
     "text": "receive vclear_F",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "clear-release",
     "maxclass": "message",
     "text": "0 5",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "free",
     "maxclass": "message",
     "text": "0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "sleep",
     "maxclass": "message",
     "text": "mute 1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "amp0",
     "maxclass": "newobj",
     "text": "*~",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "out0",
     "maxclass": "newobj",
     "text": "out~ 1",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "amp1",
     "maxclass": "newobj",
     "text": "*~",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      "signal"
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "out1",
     "maxclass": "newobj",
     "text": "out~ 2",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "id": "lb",
     "maxclass": "newobj",
     "text": "loadbang",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      400,
      300,
      170,
      22
     ]
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "in",
      0
     ],
     "destination": [
      "hit",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hit",
      3
     ],
     "destination": [
      "busy",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "busy",
      0
     ],
     "destination": [
      "poly",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hit",
      3
     ],
     "destination": [
      "wake",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wake",
      0
     ],
     "destination": [
      "poly",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r-pos",
      0
     ],
     "destination": [
      "pos",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hit",
      1
     ],
     "destination": [
      "pos",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r-rate",
      0
     ],
     "destination": [
      "rate",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hit",
      2
     ],
     "destination": [
      "rate",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r-time",
      0
     ],
     "destination": [
      "time",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hit",
      0
     ],
     "destination": [
      "time",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rate",
      0
     ],
     "destination": [
      "rate-sig",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pos",
      0
     ],
     "destination": [
      "player",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rate-sig",
      0
     ],
     "destination": [
      "player",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "time",
      0
     ],
     "destination": [
      "timing",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "timing",
      1
     ],
     "destination": [
      "fadeat",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fadeat",
      0
     ],
     "destination": [
      "envpack",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "timing",
      0
     ],
     "destination": [
      "fade",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fade",
      0
     ],
     "destination": [
      "envpack",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "envpack",
      0
     ],
     "destination": [
      "envmsg",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "envmsg",
      0
     ],
     "destination": [
      "env",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "clear-receive",
      0
     ],
     "destination": [
      "clear-release",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "clear-release",
      0
     ],
     "destination": [
      "env",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "env",
      1
     ],
     "destination": [
      "free",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "env",
      1
     ],
     "destination": [
      "sleep",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "free",
      0
     ],
     "destination": [
      "poly",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sleep",
      0
     ],
     "destination": [
      "poly",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "player",
      0
     ],
     "destination": [
      "amp0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "env",
      0
     ],
     "destination": [
      "amp0",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "amp0",
      0
     ],
     "destination": [
      "out0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "player",
      1
     ],
     "destination": [
      "amp1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "env",
      0
     ],
     "destination": [
      "amp1",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "amp1",
      0
     ],
     "destination": [
      "out1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lb",
      0
     ],
     "destination": [
      "sleep",
      0
     ]
    }
   }
  ],
  "dependency_cache": [],
  "autosave": 0
 }
}