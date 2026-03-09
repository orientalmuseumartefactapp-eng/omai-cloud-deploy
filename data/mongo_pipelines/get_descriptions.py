import argparse
from pymongo import MongoClient


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Extract cleaned artefact descriptions into a dedicated collection."
    )
    parser.add_argument("--mongo-host", default="localhost", help="MongoDB host")
    parser.add_argument(
        "--mongo-port", type=int, default=27017, help="MongoDB port"
    )
    parser.add_argument("--mongo-user", help="MongoDB username")
    parser.add_argument("--mongo-password", help="MongoDB password")
    parser.add_argument("--mongo-uri", help="Full MongoDB connection URI")
    parser.add_argument("--db", default="adlib", help="Database name")
    parser.add_argument(
        "--source-collection",
        default="adlib_full",
        help="Collection containing raw parsed records",
    )
    parser.add_argument(
        "--out-collection",
        default="artefact_descriptions_v0_1",
        help="Output collection for cleaned descriptions",
    )
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    if args.mongo_uri:
        client = MongoClient(args.mongo_uri)
    else:
        credentials = f"{args.mongo_user}:{args.mongo_password}@" if args.mongo_user and args.mongo_password else ""
        client = MongoClient(f"mongodb://{credentials}{args.mongo_host}:{args.mongo_port}/")

    pipeline = [
        {
            "$unwind": {
                "path": "$record",
            }
        },
        {
            "$project": {
                "_id": 0,
                "priref": "$record.priref",
                "description_text": {
                    "$cond": [
                        {"$eq": [{"$type": "$record.description"}, "array"]},
                        {
                            "$trim": {
                                "input": {
                                    "$reduce": {
                                        "input": "$record.description",
                                        "initialValue": "",
                                        "in": {
                                            "$concat": ["$$value", " ", "$$this"]
                                        },
                                    }
                                }
                            }
                        },
                        {
                            "$cond": [
                                {"$eq": [{"$type": "$record.description"}, "string"]},
                                "$record.description",
                                "",
                            ]
                        },
                    ]
                },
            }
        },
        {
            "$match": {
                "description_text": {
                    "$nin": ["", None],
                }
            }
        },
        {
            "$out": {
                "db": args.db,
                "coll": args.out_collection,
            }
        },
    ]

    client[args.db][args.source_collection].aggregate(pipeline)
    print(
        f"Wrote descriptions to {args.db}.{args.out_collection} "
        f"from {args.db}.{args.source_collection}"
    )


if __name__ == "__main__":
    main()