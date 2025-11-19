import xml.etree.ElementTree as ET

def parse_xml(xml_file_path: str):

    tree = ET.parse(xml_file_path)

    root = tree.getroot().find('recordList')

    for record in root:
        print(f"tags for record: {record.find('priref').text}")
        print("==============================================================================")
        for child in record:
            print(f"{child.tag}: {str(child.text).strip()}")
        print("==============================================================================")

def main():
    parse_xml("./raw_data/sample_full_data.xml")

if __name__ == '__main__':
    main()
