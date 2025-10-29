import xml.etree.ElementTree as ET
import random
import string

def generate_random_filename():
    """Generate a random filename with .xml extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.xml"

def create_book_xml(title, author, isbn, filename):
    """Create an XML file representing a book"""
    # Create the root element
    root = ET.Element("book")
    
    # Create child elements
    title_elem = ET.SubElement(root, "title")
    title_elem.text = title
    
    author_elem = ET.SubElement(root, "author")
    author_elem.text = author
    
    isbn_elem = ET.SubElement(root, "isbn")
    isbn_elem.text = isbn
    
    # Create the XML tree
    tree = ET.ElementTree(root)
    
    # Write to file
    tree.write(filename, encoding="utf-8", xml_declaration=True)
    print(f"Book XML saved to {filename}")

# Generate a random filename
filename = generate_random_filename()

# Create book XML with sample data
create_book_xml("The Great Gatsby", "F. Scott Fitzgerald", "978-0-7432-7356-5", filename)