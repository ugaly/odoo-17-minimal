from odoo import models, fields, api


class MiniShopProduct(models.Model):
    _name = 'mini_shop.product'
    _description = 'Mini Shop Product'

    name = fields.Char(required=True)
    list_price = fields.Float(string='Price')
    active = fields.Boolean(default=True)
