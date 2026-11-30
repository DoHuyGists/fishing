-- Target project: qxgiisntmkiehpptjsud (verified against VITE_SUPABASE_URL).
-- User-authorized insertion of 10 US fishing areas; existing rows are preserved.
-- Boundary points are percentages of the 1664x936 scene images.
-- Map coordinates are representative locations, not a survey of the generated view.
-- UUIDs and timestamps use table defaults. Zone and country UUIDs are resolved by code.
WITH input AS (
  SELECT * FROM jsonb_to_recordset($areas$[
  {
    "title": "Lake Okeechobee",
    "location": {
      "k": 25,
      "lat": 26.94869,
      "lon": -80.79658
    },
    "timezone": "America/New_York",
    "zone_code": "LAKES",
    "scene_path": "/area/US/Lake Okeechobee",
    "fishing_boundary": [
      {
        "x": 15,
        "y": 44
      },
      {
        "x": 85,
        "y": 44
      },
      {
        "x": 87,
        "y": 65
      },
      {
        "x": 86,
        "y": 80
      },
      {
        "x": 75,
        "y": 85
      },
      {
        "x": 25,
        "y": 85
      },
      {
        "x": 14,
        "y": 80
      },
      {
        "x": 13,
        "y": 65
      }
    ]
  },
  {
    "title": "Lake Erie",
    "location": {
      "k": 25,
      "lat": 42.248,
      "lon": -81.148
    },
    "timezone": "America/New_York",
    "zone_code": "LAKES",
    "scene_path": "/area/US/Lake Erie",
    "fishing_boundary": [
      {
        "x": 5,
        "y": 42
      },
      {
        "x": 70,
        "y": 42
      },
      {
        "x": 94,
        "y": 45
      },
      {
        "x": 94,
        "y": 76
      },
      {
        "x": 86,
        "y": 84
      },
      {
        "x": 14,
        "y": 84
      },
      {
        "x": 6,
        "y": 76
      }
    ]
  },
  {
    "title": "Kenai River",
    "location": {
      "k": 25,
      "lat": 60.4922,
      "lon": -149.8099
    },
    "timezone": "America/Anchorage",
    "zone_code": "RIVERLANDS",
    "scene_path": "/area/US/Kenai River",
    "fishing_boundary": [
      {
        "x": 24,
        "y": 49
      },
      {
        "x": 65,
        "y": 51
      },
      {
        "x": 94,
        "y": 54
      },
      {
        "x": 94,
        "y": 78
      },
      {
        "x": 83,
        "y": 85
      },
      {
        "x": 17,
        "y": 85
      },
      {
        "x": 7,
        "y": 78
      },
      {
        "x": 7,
        "y": 55
      }
    ]
  },
  {
    "title": "Lake Champlain",
    "location": {
      "k": 25,
      "lat": 44.47616,
      "lon": -73.22152
    },
    "timezone": "America/New_York",
    "zone_code": "LAKES",
    "scene_path": "/area/US/Lake Champlain",
    "fishing_boundary": [
      {
        "x": 31,
        "y": 44
      },
      {
        "x": 94,
        "y": 44
      },
      {
        "x": 94,
        "y": 74
      },
      {
        "x": 85,
        "y": 82
      },
      {
        "x": 17,
        "y": 82
      },
      {
        "x": 7,
        "y": 75
      },
      {
        "x": 7,
        "y": 48
      }
    ]
  },
  {
    "title": "Columbia River",
    "location": {
      "k": 25,
      "lat": 45.71902,
      "lon": -121.50279
    },
    "timezone": "America/Los_Angeles",
    "zone_code": "RIVERLANDS",
    "scene_path": "/area/US/Columbia River",
    "fishing_boundary": [
      {
        "x": 5,
        "y": 49
      },
      {
        "x": 32,
        "y": 49
      },
      {
        "x": 49,
        "y": 47
      },
      {
        "x": 65,
        "y": 49
      },
      {
        "x": 95,
        "y": 49
      },
      {
        "x": 95,
        "y": 77
      },
      {
        "x": 85,
        "y": 85
      },
      {
        "x": 15,
        "y": 85
      },
      {
        "x": 5,
        "y": 76
      }
    ]
  },
  {
    "title": "Florida Keys",
    "location": {
      "k": 25,
      "lat": 24.6561,
      "lon": -81.2792
    },
    "timezone": "America/New_York",
    "zone_code": "COASTAL",
    "scene_path": "/area/US/Florida Keys",
    "fishing_boundary": [
      {
        "x": 20,
        "y": 41
      },
      {
        "x": 75,
        "y": 41
      },
      {
        "x": 88,
        "y": 47
      },
      {
        "x": 88,
        "y": 72
      },
      {
        "x": 80,
        "y": 83
      },
      {
        "x": 20,
        "y": 83
      },
      {
        "x": 12,
        "y": 72
      },
      {
        "x": 12,
        "y": 52
      }
    ]
  },
  {
    "title": "Lake Powell",
    "location": {
      "k": 25,
      "lat": 36.93997,
      "lon": -111.49493
    },
    "timezone": "America/Phoenix",
    "zone_code": "LAKES",
    "scene_path": "/area/US/Lake Powell",
    "fishing_boundary": [
      {
        "x": 4,
        "y": 41
      },
      {
        "x": 95,
        "y": 41
      },
      {
        "x": 95,
        "y": 71
      },
      {
        "x": 85,
        "y": 83
      },
      {
        "x": 15,
        "y": 83
      },
      {
        "x": 5,
        "y": 71
      }
    ]
  },
  {
    "title": "Yellowstone River",
    "location": {
      "k": 25,
      "lat": 45.59721,
      "lon": -110.5665
    },
    "timezone": "America/Denver",
    "zone_code": "RIVERLANDS",
    "scene_path": "/area/US/Yellowstone River",
    "fishing_boundary": [
      {
        "x": 20,
        "y": 49
      },
      {
        "x": 45,
        "y": 49
      },
      {
        "x": 70,
        "y": 52
      },
      {
        "x": 95,
        "y": 52
      },
      {
        "x": 95,
        "y": 76
      },
      {
        "x": 85,
        "y": 83
      },
      {
        "x": 15,
        "y": 83
      },
      {
        "x": 5,
        "y": 76
      },
      {
        "x": 5,
        "y": 52
      }
    ]
  },
  {
    "title": "Lake Fork",
    "location": {
      "k": 25,
      "lat": 32.80417,
      "lon": -95.53944
    },
    "timezone": "America/Chicago",
    "zone_code": "LAKES",
    "scene_path": "/area/US/Lake Fork",
    "fishing_boundary": [
      {
        "x": 20,
        "y": 43
      },
      {
        "x": 80,
        "y": 43
      },
      {
        "x": 88,
        "y": 51
      },
      {
        "x": 92,
        "y": 70
      },
      {
        "x": 86,
        "y": 82
      },
      {
        "x": 14,
        "y": 82
      },
      {
        "x": 8,
        "y": 70
      },
      {
        "x": 12,
        "y": 51
      }
    ]
  },
  {
    "title": "Chesapeake Bay",
    "location": {
      "k": 25,
      "lat": 38.6833,
      "lon": -76.5
    },
    "timezone": "America/New_York",
    "zone_code": "COASTAL",
    "scene_path": "/area/US/Chesapeake Bay",
    "fishing_boundary": [
      {
        "x": 28,
        "y": 42
      },
      {
        "x": 70,
        "y": 42
      },
      {
        "x": 93,
        "y": 47
      },
      {
        "x": 93,
        "y": 74
      },
      {
        "x": 84,
        "y": 84
      },
      {
        "x": 19,
        "y": 84
      },
      {
        "x": 12,
        "y": 73
      },
      {
        "x": 12,
        "y": 50
      }
    ]
  }
]$areas$::jsonb)
    AS x(title text, location jsonb, timezone text, zone_code text, scene_path text, fishing_boundary jsonb)
), inserted AS (
  INSERT INTO public.fishing_areas (
    country_id, title, location, scene_path, fishing_boundary,
    zone_id, timezone, is_available, max_depth, allow_depth_tool, survival_mode
  )
  SELECT c.id, i.title, i.location, i.scene_path, i.fishing_boundary,
    z.id, i.timezone, true, NULL, false, false
  FROM input i
  JOIN public.countries c ON c.code = 'US'
  JOIN public.zones z ON z.code = i.zone_code
  WHERE NOT EXISTS (
    SELECT 1 FROM public.fishing_areas a
    WHERE (a.country_id = c.id AND lower(trim(a.title)) = lower(i.title))
      OR rtrim(a.scene_path, '/') = i.scene_path
  )
  RETURNING id, title, country_id, scene_path, timezone, zone_id, is_available
)
SELECT * FROM inserted ORDER BY title;
