from pymongo import MongoClient

'''
This aggregate pipeline takes the raw adlib data and normalizes record.IIIF.Manifestlink
field (i.e. fields that don't have images assciated with them) and writes the
results to a new collection called manifest_links
'''

# Requires the PyMongo package.
# https://api.mongodb.com/python/current

client = MongoClient('mongodb://localhost:27017/')
result = client['adlib']['adlib_full'].aggregate([
    {
        '$unwind': {
            'path': '$record',
            'preserveNullAndEmptyArrays': False
        }
    }, {
        '$set': {
            'record': {
                'manifestLink': {
                    '$getField': {
                        'field': 'IIIF.Manifestlink',
                        'input': '$record'
                    }
                }
            }
        }
    }, {
        '$fill': {
            'output': {
                'record.manifestLink': {
                    'value': ''
                }
            }
        }
    }, {
        '$group': {
            '_id': '$_id',
            'record': {
                '$push': {
                    'id': '$record.priref',
                    'link': '$record.manifestLink'
                }
            }
        }
    }, {
        '$out': {
            'db': 'adlib',
            'coll': 'manifest_links'
        }
    }
])
