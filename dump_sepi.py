#!/usr/bin/env python3
import sys
from parse_manifest import parse_asn1_tlv, decode_node, dump_tree, format_value

path = "/mnt/iscpreboot/SFR/current/apticket.der"
with open(path, 'rb') as f:
    data = f.read()

tree = decode_node(data)

def find_tag(nodes, tag_name):
    for n in nodes:
        if n.get('children'):
            if len(n['children']) == 2 and n['children'][0]['tag_byte'] == 0x16:
                name = n['children'][0]['raw_value'].decode('ascii', errors='replace')
                if name == tag_name:
                    return n['children'][1]
            res = find_tag(n['children'], tag_name)
            if res:
                return res
    return None

sepi_node = find_tag(tree, 'sepi')
if sepi_node:
    print("=== FOUND SEPI NODE ===")
    dump_tree([sepi_node])
    # Decode children of raw_value if constructed or octet string
    val = sepi_node['raw_value']
    inner = decode_node(val)
    print("=== DECODED SEPI INNER ===")
    dump_tree(inner)
else:
    print("SEPI node not found")
