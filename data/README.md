# XML parser for AdLib Data

This script is a simple utility that imports an AdLib database XML dump
to a MongoDB instance. This is achieved by first converting the XML dump into
a json object.

## Run Instructions

### Linux

#### Installing dependencies

This code was run and tested on python 3.14.2, although it should work on most newer python versions.

To maintain separation of concerns in the project create a virtual environment for dependencies as such:

```bash
$ python -m venv .venv
$ source .venv/bin/activate
```

Dependencies can be installed as such:

```bash
(.venv) $ pip install -r requirements.txt
```

#### Run Instructions

Before running the program make sure the MongoDB server is running. To set this
up refer to the documentation of your distribution. In most cases, MongoDB
will be running on `localhost` under port `27017` by default.

The help string for the parser can be found with the following command
```bash
(.venv) $ python parser.py -h
usage: XML to MongoDB Converter [-h] -f FILENAME -t TARGET -p PORT -d DB_NAME
                                -c COLLECTION_NAME

Utility to convert raw XML AdLib DB dumps to MongoDB unstructured data

options:
  -h, --help            show this help message and exit
  -f, --filename FILENAME
                        XML file to parse and add to MongoDB table
  -t, --target TARGET   MongoDB host (localhost for testing purposes)
  -p, --port PORT       Port MongoDB is being run on on the host
  -d, --db DB_NAME      Name of MongoDB database to write result to
  -c, --collection COLLECTION_NAME
                        Name of collection in DB to write result to
```

All above arguments are mandatory in order for the script to successfully
execute.

## Mongo Seeding Workflow

To seed MongoDB from a raw XML file, run the orchestrator script below. It runs
these scripts in order:

1. `data/parser.py`
2. `data/mongo_pipelines/manifest_clean.py`
3. `data/mongo_pipelines/get_descriptions.py`

Example:

```bash
(.venv) $ python seed_mongo.py \
  --xml-file raw_data/adlib_full_data.xml \
  --mongo-host localhost \
  --mongo-port 27017 \
  --db adlib
```

You can change collection names for modular deployments:

```bash
(.venv) $ python seed_mongo.py \
  --xml-file raw_data/adlib_full_data.xml \
  --mongo-host mongodb \
  --mongo-port 27017 \
  --db adlib \
  --raw-collection adlib_full \
  --manifest-collection manifest_links \
  --descriptions-collection artefact_descriptions_v0_1
```