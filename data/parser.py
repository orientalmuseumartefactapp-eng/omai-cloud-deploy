import xmltodict
import argparse
from pymongo import MongoClient


def main(args: argparse.Namespace):
    in_path = args.filename

    print(f'Reading XML data from {in_path}')
    file = open(in_path, "r", encoding='utf-8')
    xml_data = file.read()
    file.close()

    print('Converting XML data to json')
    json_data = xmltodict.parse(xml_data)['adlibXML']['recordList']

    print('Connecting to MongoDB instance...')
    client = None
    try:
        if hasattr(args, 'mongo_uri') and args.mongo_uri:
            client = MongoClient(args.mongo_uri)
        else:
            credentials = f"{args.user}:{args.password}@" if args.user and args.password else ""
            client = MongoClient(f'mongodb://{credentials}{args.target}:{args.port}/')
    except Exception as e:
        print(e)
        return

    print('Successfully connnected to mongodb instance')
    db = client[args.db_name]
    print(db)
    collection = db[args.collection_name]

    collection.insert_many([json_data])


if __name__ == '__main__':
    parser = argparse.ArgumentParser(
        prog='XML to MongoDB Converter', description='Utility to convert raw XML AdLib DB dumps to MongoDB unstructured data')
    parser.add_argument('-f', '--filename',
                        help='XML file to parse and add to MongoDB table', required=True)
    parser.add_argument(
        '-t', '--target', help='MongoDB host (localhost for testing purposes)', required=True)
    parser.add_argument(
        '-p', '--port', help='Port MongoDB is being run on on the host', required=True)
    parser.add_argument('-u', '--user', help='MongoDB user')
    parser.add_argument('--password', help='MongoDB password')
    parser.add_argument('-U', '--mongo-uri', help='Full MongoDB connection URI')
    parser.add_argument('-d', '--db', dest='db_name',
                        help='Name of MongoDB database to write result to', required=True)
    parser.add_argument('-c', '--collection', dest='collection_name',
                        help='Name of collection in DB to write result to', required=True)

    main(parser.parse_args())
