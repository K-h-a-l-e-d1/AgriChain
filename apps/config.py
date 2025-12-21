# -*- encoding: utf-8 -*-
"""
Copyright (c) 2019 - present AppSeed.us
"""

import os
from decouple import config

try:
    import psycopg2  # noqa: F401
    _HAS_PSYCOPG2 = True
except Exception:
    _HAS_PSYCOPG2 = False

_REQUESTED_DB_ENGINE = str(config('DB_ENGINE', default='')).strip().lower()
if _REQUESTED_DB_ENGINE in ('postgresql', 'postgres') and not _HAS_PSYCOPG2:
    raise RuntimeError(
        "DB_ENGINE is set to postgresql but psycopg2 is not installed. "
        "Install it in your venv: python -m pip install psycopg2-binary"
    )

class Config(object):

    basedir = os.path.abspath(os.path.dirname(__file__))

    # Set up the App SECRET_KEY
    SECRET_KEY = config('SECRET_KEY', default='S#perS3crEt_007')

    # This will create a file in <app> FOLDER
    if _REQUESTED_DB_ENGINE in ('postgresql', 'postgres'):
        SQLALCHEMY_DATABASE_URI = '{}://{}:{}@{}:{}/{}'.format(
            config('DB_ENGINE', default='postgresql'),
            config('DB_USERNAME', default='appseed'),
            config('DB_PASS', default='pass'),
            config('DB_HOST', default='localhost'),
            config('DB_PORT', default=5432),
            config('DB_NAME', default='appseed-flask')
        )
    else:
        SQLALCHEMY_DATABASE_URI = 'sqlite:///' + os.path.join(basedir, 'db.sqlite3')
    SQLALCHEMY_TRACK_MODIFICATIONS = False

    GOOGLE_MAPS_API_KEY = config('GOOGLE_MAPS_API_KEY', default='')


class ProductionConfig(Config):
    DEBUG = False

    # Security
    SESSION_COOKIE_HTTPONLY = True
    REMEMBER_COOKIE_HTTPONLY = True
    REMEMBER_COOKIE_DURATION = 3600


class DebugConfig(Config):
    DEBUG = True

    _db_engine = config('DB_ENGINE', default='')
    if _db_engine:
        SQLALCHEMY_DATABASE_URI = '{}://{}:{}@{}:{}/{}'.format(
            config('DB_ENGINE', default='postgresql'),
            config('DB_USERNAME', default='postgres'),
            config('DB_PASS', default=''),
            config('DB_HOST', default='localhost'),
            config('DB_PORT', default=5432),
            config('DB_NAME', default='crop_price_db')
        )


# Load all possible configurations
config_dict = {
    'Production': ProductionConfig,
    'Debug': DebugConfig
}
