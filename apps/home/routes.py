# -*- encoding: utf-8 -*-
"""
Copyright (c) 2019 - present AppSeed.us
"""

from apps.home import blueprint
from flask import render_template, request
from flask_login import login_required
from jinja2 import TemplateNotFound


@blueprint.route('/')
@blueprint.route('/index')
def index():
    """Homepage - No login required"""
    return render_template('home/index-crop.html', segment='index')

@blueprint.route('/price-dashboard')
def price_dashboard():
    """Market Price Dashboard"""
    return render_template('home/price-dashboard.html', segment='price-dashboard')

@blueprint.route('/price-prediction')
def price_prediction():
    """Price Prediction Page"""
    return render_template('home/price-prediction.html', segment='price-prediction')

@blueprint.route('/marketplace')
def marketplace():
    """Buyer-Farmer Marketplace"""
    return render_template('home/marketplace.html', segment='marketplace')

@blueprint.route('/map')
def map_page():
    """Bangladesh Map"""
    return render_template('home/map.html', segment='map')

@blueprint.route('/crop-info')
@blueprint.route('/crop-info/<crop_name>')
def crop_info(crop_name=None):
    """Crop Information Page"""
    # Crop data mapping (will be replaced with database query later)
    crop_data = {
        'rice': {
            'name_bn': 'চাল',
            'name_en': 'rice',
            'season': 'বোরো, আমন, আউশ',
            'production_cost': '৫০,০০০',
            'storage_tips': ['শুকনো, ঠান্ডা জায়গায় সংরক্ষণ করুন', 'আর্দ্রতা থেকে দূরে রাখুন', 'কীটনাশক ব্যবহার করুন'],
            'cultivation_tips': [
                {'title': 'বীজ নির্বাচন', 'description': 'উচ্চ ফলনশীল এবং রোগ প্রতিরোধী বীজ ব্যবহার করুন'},
                {'title': 'মাটি প্রস্তুতি', 'description': 'সমতল এবং জল ধারণক্ষম মাটি নির্বাচন করুন'}
            ],
            'max_price': 65,
            'min_price': 55,
            'avg_price': 60,
            'max_price_district': 'সিলেট',
            'min_price_district': 'রংপুর',
            'district_prices': [
                {'district': 'ঢাকা', 'min': 58, 'max': 62, 'avg': 60, 'trend': 1},
                {'district': 'চট্টগ্রাম', 'min': 60, 'max': 64, 'avg': 62, 'trend': 0},
                {'district': 'রাজশাহী', 'min': 56, 'max': 60, 'avg': 58, 'trend': -1},
                {'district': 'খুলনা', 'min': 57, 'max': 61, 'avg': 59, 'trend': 1}
            ]
        },
        'lentil': {
            'name_bn': 'ডাল',
            'name_en': 'lentil',
            'season': 'রবি',
            'production_cost': '৩৫,০০০',
            'storage_tips': ['বায়ুরোধী পাত্রে রাখুন', 'শুকনো পরিবেশে সংরক্ষণ করুন'],
            'cultivation_tips': [
                {'title': 'বীজ বপণ', 'description': 'অক্টোবর-নভেম্বর মাসে বীজ বপন করুন'},
                {'title': 'সেচ', 'description': 'নিয়মিত সেচ প্রদান করুন'}
            ],
            'max_price': 120,
            'min_price': 100,
            'avg_price': 110,
            'max_price_district': 'ঢাকা',
            'min_price_district': 'রাজশাহী',
            'district_prices': [
                {'district': 'ঢাকা', 'min': 115, 'max': 125, 'avg': 120, 'trend': 1},
                {'district': 'রাজশাহী', 'min': 95, 'max': 105, 'avg': 100, 'trend': 0}
            ]
        },
        'potato': {
            'name_bn': 'আলু',
            'name_en': 'potato',
            'season': 'রবি',
            'production_cost': '৪০,০০০',
            'storage_tips': ['ঠান্ডা, অন্ধকার, বায়ু চলাচলযুক্ত জায়গায় রাখুন', 'আর্দ্রতা নিয়ন্ত্রণ করুন'],
            'cultivation_tips': [
                {'title': 'বীজ আলু', 'description': 'রোগমুক্ত বীজ আলু ব্যবহার করুন'},
                {'title': 'মাটি', 'description': 'বেলে দোআঁশ মাটি উপযুক্ত'}
            ],
            'max_price': 35,
            'min_price': 25,
            'avg_price': 30,
            'max_price_district': 'চট্টগ্রাম',
            'min_price_district': 'রাজশাহী',
            'district_prices': [
                {'district': 'ঢাকা', 'min': 28, 'max': 32, 'avg': 30, 'trend': 0},
                {'district': 'চট্টগ্রাম', 'min': 30, 'max': 35, 'avg': 33, 'trend': 1}
            ]
        },
        'onion': {
            'name_bn': 'পেঁয়াজ',
            'name_en': 'onion',
            'season': 'রবি',
            'production_cost': '৪৫,০০০',
            'storage_tips': ['শুকনো, ঠান্ডা, অন্ধকার জায়গায় রাখুন', 'বায়ু চলাচল নিশ্চিত করুন'],
            'cultivation_tips': [
                {'title': 'বীজ', 'description': 'উচ্চ মানের বীজ ব্যবহার করুন'},
                {'title': 'রোপণ', 'description': 'নভেম্বর-ডিসেম্বর মাসে রোপণ করুন'}
            ],
            'max_price': 90,
            'min_price': 70,
            'avg_price': 80,
            'max_price_district': 'চট্টগ্রাম',
            'min_price_district': 'ঢাকা',
            'district_prices': [
                {'district': 'ঢাকা', 'min': 70, 'max': 75, 'avg': 73, 'trend': -1},
                {'district': 'চট্টগ্রাম', 'min': 85, 'max': 90, 'avg': 88, 'trend': 1}
            ]
        },
        'wheat': {
            'name_bn': 'গম',
            'name_en': 'wheat',
            'season': 'রবি',
            'production_cost': '৩৮,০০০',
            'storage_tips': ['আর্দ্রতামুক্ত পরিবেশে সংরক্ষণ করুন', 'কীটনাশক ব্যবহার করুন'],
            'cultivation_tips': [
                {'title': 'বীজ বপণ', 'description': 'নভেম্বর-ডিসেম্বর মাসে বীজ বপন করুন'},
                {'title': 'সার', 'description': 'সুষম সার ব্যবহার করুন'}
            ],
            'max_price': 45,
            'min_price': 38,
            'avg_price': 42,
            'max_price_district': 'রংপুর',
            'min_price_district': 'খুলনা',
            'district_prices': [
                {'district': 'রংপুর', 'min': 42, 'max': 45, 'avg': 44, 'trend': 1},
                {'district': 'খুলনা', 'min': 38, 'max': 40, 'avg': 39, 'trend': 0}
            ]
        },
        'green_chili': {
            'name_bn': 'কাঁচা মরিচ',
            'name_en': 'green_chili',
            'season': 'খরিফ, রবি',
            'production_cost': '৪২,০০০',
            'storage_tips': ['শ্বাস-প্রশ্বাসযোগ্য ব্যাগে ফ্রিজে রাখুন', 'দ্রুত ব্যবহার করুন'],
            'cultivation_tips': [
                {'title': 'চারা রোপণ', 'description': 'মার্চ-এপ্রিল বা অক্টোবর-নভেম্বর মাসে'},
                {'title': 'সেচ', 'description': 'নিয়মিত সেচ প্রদান করুন'}
            ],
            'max_price': 150,
            'min_price': 100,
            'avg_price': 125,
            'max_price_district': 'ঢাকা',
            'min_price_district': 'খুলনা',
            'district_prices': [
                {'district': 'ঢাকা', 'min': 140, 'max': 150, 'avg': 145, 'trend': 1},
                {'district': 'খুলনা', 'min': 100, 'max': 110, 'avg': 105, 'trend': -1}
            ]
        }
    }
    
    # Default crop if none specified or not found
    if not crop_name or crop_name not in crop_data:
        crop_name = 'rice'
    
    crop_info = crop_data.get(crop_name, crop_data['rice'])
    
    return render_template('home/crop-info.html', 
                         segment='crop-info',
                         crop_name_en=crop_info['name_en'],
                         crop_name_bangla=crop_info['name_bn'],
                         crop_season=crop_info['season'],
                         production_cost=crop_info['production_cost'],
                         storage_tips=crop_info['storage_tips'],
                         cultivation_tips=crop_info['cultivation_tips'],
                         max_price=crop_info['max_price'],
                         min_price=crop_info['min_price'],
                         avg_price=crop_info['avg_price'],
                         max_price_district=crop_info['max_price_district'],
                         min_price_district=crop_info['min_price_district'],
                         district_prices=crop_info['district_prices'])


@blueprint.route('/<template>')
@login_required
def route_template(template):

    try:

        if not template.endswith('.html'):
            template += '.html'

        # Detect the current page
        segment = get_segment(request)

        # Serve the file (if exists) from app/templates/home/FILE.html
        return render_template("home/" + template, segment=segment)

    except TemplateNotFound:
        return render_template('home/page-404.html'), 404

    except:
        return render_template('home/page-500.html'), 500


# Helper - Extract current page name from request
def get_segment(request):

    try:

        segment = request.path.split('/')[-1]

        if segment == '':
            segment = 'index'

        return segment

    except:
        return None
