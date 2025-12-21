# -*- encoding: utf-8 -*-
"""
Copyright (c) 2019 - present AppSeed.us
"""

from apps import db


class Crops(db.Model):

    __tablename__ = 'crops'

    id = db.Column(db.Integer, primary_key=True)
    name_en = db.Column(db.String(50), nullable=False)
    name_bn = db.Column(db.String(50), nullable=False)
    code = db.Column(db.String(20), unique=True)


class Divisions(db.Model):

    __tablename__ = 'divisions'

    id = db.Column(db.Integer, primary_key=True)
    name_en = db.Column(db.String(50), nullable=False)
    name_bn = db.Column(db.String(50), nullable=False)
    code = db.Column(db.String(10), unique=True)


class Districts(db.Model):

    __tablename__ = 'districts'

    id = db.Column(db.Integer, primary_key=True)
    division_id = db.Column(db.Integer)
    name_en = db.Column(db.String(50), nullable=False)
    name_bn = db.Column(db.String(50), nullable=False)
    code = db.Column(db.String(10), unique=True)


class Upazilas(db.Model):

    __tablename__ = 'upazilas'

    id = db.Column(db.Integer, primary_key=True)
    district_id = db.Column(db.Integer)
    name_en = db.Column(db.String(50), nullable=False)
    name_bn = db.Column(db.String(50), nullable=False)
    code = db.Column(db.String(10), unique=True)


class FarmerStock(db.Model):

    __tablename__ = 'farmer_stock'

    id = db.Column(db.Integer, primary_key=True)
    farmer_id = db.Column(db.Integer)
    crop_id = db.Column(db.Integer)
    quantity = db.Column(db.Numeric(10, 2), nullable=False)
    unit = db.Column(db.String(20), default='kg')
    expected_price = db.Column(db.Numeric(10, 2))
    district_id = db.Column(db.Integer)
    upazila_id = db.Column(db.Integer)
    location_details = db.Column(db.Text)
    photo_url = db.Column(db.String(255))
    description = db.Column(db.Text)
    status = db.Column(db.String(20), default='active')
    created_at = db.Column(db.DateTime)
    updated_at = db.Column(db.DateTime)


class BuyerRequests(db.Model):

    __tablename__ = 'buyer_requests'

    id = db.Column(db.Integer, primary_key=True)
    buyer_id = db.Column(db.Integer)
    crop_id = db.Column(db.Integer)
    quantity = db.Column(db.Numeric(10, 2), nullable=False)
    unit = db.Column(db.String(20), default='kg')
    expected_price = db.Column(db.Numeric(10, 2))
    district_id = db.Column(db.Integer)
    upazila_id = db.Column(db.Integer)
    contact_phone = db.Column(db.String(20))
    contact_email = db.Column(db.String(64))
    description = db.Column(db.Text)
    status = db.Column(db.String(20), default='active')
    created_at = db.Column(db.DateTime)
    updated_at = db.Column(db.DateTime)
