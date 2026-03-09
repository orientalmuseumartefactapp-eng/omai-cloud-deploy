import argparse
import subprocess
import sys
from pathlib import Path


def run_step(command: list[str]) -> None:
    print("Running:", " ".join(command))
    subprocess.run(command, check=True)


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description=(
            "Seed MongoDB from a raw AdLib XML file by running parser and "
            "pipeline scripts in order."
        )
    )
    parser.add_argument(
        "--xml-file",
        required=True,
        help="Path to raw AdLib XML file (for example data/raw_data/adlib_full_data.xml)",
    )
    parser.add_argument("--mongo-host", default="localhost", help="MongoDB host")
    parser.add_argument("--mongo-port", type=int, default=27017, help="MongoDB port")
    parser.add_argument("--mongo-user", help="MongoDB username")
    parser.add_argument("--mongo-password", help="MongoDB password")
    parser.add_argument("--mongo-uri", help="Full MongoDB connection URI (overrides other connection settings)")
    parser.add_argument("--db", default="adlib", help="Database name")
    parser.add_argument(
        "--raw-collection",
        default="adlib_full",
        help="Collection to store parsed raw XML records",
    )
    parser.add_argument(
        "--manifest-collection",
        default="manifest_links",
        help="Output collection for manifest links",
    )
    parser.add_argument(
        "--descriptions-collection",
        default="artefact_descriptions_v0_1",
        help="Output collection for cleaned artefact descriptions",
    )
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    base_dir = Path(__file__).resolve().parent

    parser_script = base_dir / "parser.py"
    manifest_script = base_dir / "mongo_pipelines" / "manifest_clean.py"
    descriptions_script = base_dir / "mongo_pipelines" / "get_descriptions.py"

    shared = [
        "--mongo-host",
        args.mongo_host,
        "--mongo-port",
        str(args.mongo_port),
        "--db",
        args.db,
    ]
    if args.mongo_uri:
        shared.extend(["--mongo-uri", args.mongo_uri])
    else:
        if args.mongo_user:
            shared.extend(["--mongo-user", args.mongo_user])
        if args.mongo_password:
            shared.extend(["--mongo-password", args.mongo_password])

    parser_cmd = [
        sys.executable,
        str(parser_script),
        "--filename",
        args.xml_file,
        "--target",
        args.mongo_host,
        "--port",
        str(args.mongo_port),
        "--db",
        args.db,
        "--collection",
        args.raw_collection,
    ]
    if args.mongo_uri:
        parser_cmd.extend(["--mongo-uri", args.mongo_uri])
    else:
        if args.mongo_user:
            parser_cmd.extend(["--user", args.mongo_user])
        if args.mongo_password:
            parser_cmd.extend(["--password", args.mongo_password])

    run_step(parser_cmd)

    run_step(
        [
            sys.executable,
            str(manifest_script),
            *shared,
            "--source-collection",
            args.raw_collection,
            "--out-collection",
            args.manifest_collection,
        ]
    )

    run_step(
        [
            sys.executable,
            str(descriptions_script),
            *shared,
            "--source-collection",
            args.raw_collection,
            "--out-collection",
            args.descriptions_collection,
        ]
    )

    print("MongoDB seeding complete.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
