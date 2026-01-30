import requests
import shutil
import time
import pymongo
import argparse
import os
import re
import json

if __name__ == '__main__':
    parser = argparse.ArgumentParser(
        description='Utility to scrape images off durham library website using manifest links in adlib data. Make sure to import raw adlib xml data and to run the manifest_clean aggregate pipeline before using.')
    parser.add_argument(
        '-t', '--target', help='hostname of mongodb database', required=True)
    parser.add_argument(
        '-p', '--port', help='port mongodb is running on', required=True)
    parser.add_argument('-d', '--directory',
                        help='folder to save dataset into', required=True)

    args = parser.parse_args()

    if not os.path.isdir(args.directory):
        print(f'Directory {args.directory} not found, creating...')
        os.mkdir(args.directory)

    dataset_path = os.path.join(args.directory)

    print('Connecting to MongoDB instance...')
    client = pymongo.MongoClient(f'mongodb://{args.target}:{args.port}/')
    print('Successfully connected to MongoDB instance')

    manifest_links = client['adlib']['manifest_links'].find_one()

    for artefact in manifest_links['record']:
        if artefact['link'] == '':
            continue
        image_path = os.path.join(dataset_path, artefact['id'])
        if not os.path.isdir(image_path):
            os.makedirs(image_path)

        clean_id = artefact['id'].zfill(5)
        match = re.match(r'^((..)(..).*)$', clean_id)
        if match:
            p1, p2 = match.group(2), match.group(3)

        req_str = f"https://iiif.durham.ac.uk/manifests/trifle/museum/object/{p1}/{p2}/{clean_id}/manifest"
        try:
            print(f'fetching images from {artefact['id']}')
            print(f'\tlink: {req_str}')
            r = requests.get(req_str)
            print(f'\tsuccessfully received object from {req_str}')
            data = json.loads(r.text)

            i = 0
            for canvas in data['sequences'][0]["canvases"]:
                for image in canvas["images"]:
                    response = requests.get(image["resource"]["@id"], stream=True)
                    with open(os.path.join(image_path, f'img_{i}.jpg'), 'wb') as out:
                        shutil.copyfileobj(response.raw, out)
                    del response
                    i += 1
                    time.sleep(0.5)
        except KeyboardInterrupt:
            print('stopping...')
            break
        except:
            with open('log.txt', 'w') as f:
                f.write(f'failed {artefact['id']}\n')
            print(f'could not fetch {req_str}')
