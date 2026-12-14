#!/usr/bin/env python3
from dump_sepi import find_tag, tree
from parse_manifest import decode_node, dump_tree
import binascii

sepi_node = find_tag(tree, 'sepi')
val = sepi_node['raw_value']
inner = decode_node(val)
tbms_node = find_tag(inner, 'tbms')
tbms_bytes = tbms_node['raw_value']
print("tbms length:", len(tbms_bytes))
print(binascii.hexlify(tbms_bytes).decode())

# Check if tbms_bytes has ASN1 TLV
sub = decode_node(tbms_bytes)
print("decoded nodes:", len(sub))
dump_tree(sub)
