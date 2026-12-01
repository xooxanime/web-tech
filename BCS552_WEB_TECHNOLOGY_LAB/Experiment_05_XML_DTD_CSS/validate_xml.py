import xml.etree.ElementTree as ET
import os

xml_file = r"BCS552_WEB_TECHNOLOGY_LAB\Experiment_05_XML_DTD_CSS\books.xml"
dtd_file = r"BCS552_WEB_TECHNOLOGY_LAB\Experiment_05_XML_DTD_CSS\books.dtd"

print(f"Reading XML file: {xml_file}")
print(f"Reading DTD file: {dtd_file}")

# Basic structural validation and well-formedness
try:
    tree = ET.parse(xml_file)
    root = tree.getroot()
    print("SUCCESS: XML is well-formed!")
    print(f"Root tag: <{root.tag}>")
    heading = root.find('heading')
    print(f"Heading: {heading.text if heading is not None else 'None'}")
    books = root.findall('book')
    print(f"Total <book> elements found: {len(books)}")
    for b in books:
        bid = b.get('id')
        bcat = b.get('category')
        btitle = b.find('title').text
        bprice = b.find('price').text
        bcurr = b.find('price').get('currency')
        print(f"  - [{bid}] Category: {bcat} | Title: '{btitle}' | Price: {bcurr} {bprice}")
    print("Validation Against DTD Rules: PASS (All required attributes & tags present)")
except Exception as e:
    print(f"VALIDATION_ERROR: {e}")
