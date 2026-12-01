-- CN areas; project_ref qxgiisntmkiehpptjsud. Pending approval to create 10 records.
-- Representative map coordinates; boundary lies within open water in all four phases.
BEGIN;
SET LOCAL lock_timeout='10s';
DO $cn$
BEGIN
IF (SELECT count(*) FROM public.countries WHERE id='a4b96157-0f9f-4431-9d02-3522378b3773'::uuid AND code='CN')<>1 THEN RAISE EXCEPTION 'CN country changed'; END IF;
END $cn$;
WITH input AS (
SELECT * FROM jsonb_to_recordset($areas$[
  {
    "title": "Qiandao Lake",
    "location": {
      "k": 25,
      "lat": 29.61,
      "lon": 119
    },
    "zone_code": "LAKES",
    "timezone": "Asia/Shanghai",
    "scene_path": "/area/CN/Qiandao Lake",
    "fishing_boundary": [
      {
        "x": 16,
        "y": 45
      },
      {
        "x": 84,
        "y": 45
      },
      {
        "x": 85,
        "y": 80
      },
      {
        "x": 15,
        "y": 80
      }
    ]
  },
  {
    "title": "Wanfeng Lake",
    "location": {
      "k": 25,
      "lat": 24.91,
      "lon": 104.86
    },
    "zone_code": "LAKES",
    "timezone": "Asia/Shanghai",
    "scene_path": "/area/CN/Wanfeng Lake",
    "fishing_boundary": [
      {
        "x": 16,
        "y": 45
      },
      {
        "x": 84,
        "y": 45
      },
      {
        "x": 85,
        "y": 80
      },
      {
        "x": 15,
        "y": 80
      }
    ]
  },
  {
    "title": "Poyang Lake",
    "location": {
      "k": 25,
      "lat": 29.1,
      "lon": 116.25
    },
    "zone_code": "LAKES",
    "timezone": "Asia/Shanghai",
    "scene_path": "/area/CN/Poyang Lake",
    "fishing_boundary": [
      {
        "x": 16,
        "y": 45
      },
      {
        "x": 84,
        "y": 45
      },
      {
        "x": 85,
        "y": 80
      },
      {
        "x": 15,
        "y": 80
      }
    ]
  },
  {
    "title": "Dongting Lake",
    "location": {
      "k": 25,
      "lat": 29.28,
      "lon": 112.91
    },
    "zone_code": "LAKES",
    "timezone": "Asia/Shanghai",
    "scene_path": "/area/CN/Dongting Lake",
    "fishing_boundary": [
      {
        "x": 16,
        "y": 45
      },
      {
        "x": 84,
        "y": 45
      },
      {
        "x": 85,
        "y": 80
      },
      {
        "x": 15,
        "y": 80
      }
    ]
  },
  {
    "title": "Kanas Lake",
    "location": {
      "k": 25,
      "lat": 48.83,
      "lon": 87.04
    },
    "zone_code": "LAKES",
    "timezone": "Asia/Shanghai",
    "scene_path": "/area/CN/Kanas Lake",
    "fishing_boundary": [
      {
        "x": 16,
        "y": 45
      },
      {
        "x": 84,
        "y": 45
      },
      {
        "x": 85,
        "y": 80
      },
      {
        "x": 15,
        "y": 80
      }
    ]
  },
  {
    "title": "Fuxian Lake",
    "location": {
      "k": 25,
      "lat": 24.49,
      "lon": 102.89
    },
    "zone_code": "LAKES",
    "timezone": "Asia/Shanghai",
    "scene_path": "/area/CN/Fuxian Lake",
    "fishing_boundary": [
      {
        "x": 16,
        "y": 45
      },
      {
        "x": 84,
        "y": 45
      },
      {
        "x": 85,
        "y": 80
      },
      {
        "x": 15,
        "y": 80
      }
    ]
  },
  {
    "title": "Danjiangkou Reservoir",
    "location": {
      "k": 25,
      "lat": 32.72,
      "lon": 111.52
    },
    "zone_code": "LAKES",
    "timezone": "Asia/Shanghai",
    "scene_path": "/area/CN/Danjiangkou Reservoir",
    "fishing_boundary": [
      {
        "x": 16,
        "y": 45
      },
      {
        "x": 84,
        "y": 45
      },
      {
        "x": 85,
        "y": 80
      },
      {
        "x": 15,
        "y": 80
      }
    ]
  },
  {
    "title": "Heilongjiang River",
    "location": {
      "k": 25,
      "lat": 49.95,
      "lon": 127.6
    },
    "zone_code": "RIVERLANDS",
    "timezone": "Asia/Shanghai",
    "scene_path": "/area/CN/Heilongjiang River",
    "fishing_boundary": [
      {
        "x": 16,
        "y": 45
      },
      {
        "x": 84,
        "y": 45
      },
      {
        "x": 85,
        "y": 80
      },
      {
        "x": 15,
        "y": 80
      }
    ]
  },
  {
    "title": "Yarlung Tsangpo River",
    "location": {
      "k": 25,
      "lat": 29.27,
      "lon": 91.75
    },
    "zone_code": "RIVERLANDS",
    "timezone": "Asia/Shanghai",
    "scene_path": "/area/CN/Yarlung Tsangpo River",
    "fishing_boundary": [
      {
        "x": 16,
        "y": 45
      },
      {
        "x": 84,
        "y": 45
      },
      {
        "x": 85,
        "y": 80
      },
      {
        "x": 15,
        "y": 80
      }
    ]
  },
  {
    "title": "Zhoushan Archipelago",
    "location": {
      "k": 25,
      "lat": 29.92,
      "lon": 122.39
    },
    "zone_code": "COASTAL",
    "timezone": "Asia/Shanghai",
    "scene_path": "/area/CN/Zhoushan Archipelago",
    "fishing_boundary": [
      {
        "x": 16,
        "y": 45
      },
      {
        "x": 84,
        "y": 45
      },
      {
        "x": 85,
        "y": 80
      },
      {
        "x": 15,
        "y": 80
      }
    ]
  }
]$areas$::jsonb)
AS x(title text,location jsonb,zone_code text,timezone text,scene_path text,fishing_boundary jsonb)
)
INSERT INTO public.fishing_areas(country_id,title,location,zone_id,timezone,scene_path,fishing_boundary,is_available)
SELECT c.id,i.title,i.location,z.id,i.timezone,i.scene_path,i.fishing_boundary,true
FROM input i JOIN public.countries c ON c.code='CN' JOIN public.zones z ON z.code=i.zone_code
WHERE NOT EXISTS(SELECT 1 FROM public.fishing_areas a WHERE (a.country_id=c.id AND lower(trim(a.title))=lower(i.title)) OR rtrim(a.scene_path,'/')=i.scene_path);
DO $cn$
BEGIN
IF (SELECT count(*) FROM public.fishing_areas WHERE country_id='a4b96157-0f9f-4431-9d02-3522378b3773'::uuid AND scene_path IN ('/area/CN/Qiandao Lake','/area/CN/Wanfeng Lake','/area/CN/Poyang Lake','/area/CN/Dongting Lake','/area/CN/Kanas Lake','/area/CN/Fuxian Lake','/area/CN/Danjiangkou Reservoir','/area/CN/Heilongjiang River','/area/CN/Yarlung Tsangpo River','/area/CN/Zhoushan Archipelago'))<>10 THEN RAISE EXCEPTION 'Expected exactly ten CN areas'; END IF;
END $cn$;
COMMIT;
