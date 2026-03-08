import argparse
from pymongo import MongoClient


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description=(
            "Normalize record IIIF manifest links into a dedicated collection."
        )
    )
    parser.add_argument("--mongo-host", default="localhost", help="MongoDB host")
    parser.add_argument(
        "--mongo-port", type=int, default=27017, help="MongoDB port"
    )
    parser.add_argument("--db", default="adlib", help="Database name")
    parser.add_argument(
        "--source-collection",
        default="adlib_full",
        help="Collection containing raw parsed records",
    )
    parser.add_argument(
        "--out-collection",
        default="manifest_links",
        help="Output collection for normalized manifest links",
    )
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    client = MongoClient(f"mongodb://{args.mongo_host}:{args.mongo_port}/")

    pipeline = [
        {
            "$unwind": {
                "path": "$record",
                "preserveNullAndEmptyArrays": False,
            }
        },
        {
            "$project": {
                "_id": 1,
                "id": "$record.priref",
                "link": {
                    "$ifNull": [
                        {
                            "$getField": {
                                "field": "IIIF.Manifestlink",
                                "input": "$record",
                            }
                        },
                        "",
                    ]
                },
            }
        },
        {
            "$group": {
                "_id": "$_id",
                "record": {
                    "$push": {
                        "id": "$id",
                        "link": "$link",
                    }
                },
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
        f"Wrote normalized manifest links to {args.db}.{args.out_collection} "
        f"from {args.db}.{args.source_collection}"
    )


if __name__ == "__main__":
    main()
