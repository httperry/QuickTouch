#!/usr/bin/env python3
"""
Apple Silicon Manifest & LocalPolicy Parser / Decompiler
Parses IMG4, IM4M, IM4P ASN.1 DER structures and decodes all Apple FourCC tags,
cryptographic digests, volume UUIDs, and policy properties.
"""

import sys
import struct
import binascii

def parse_asn1_tlv(data, offset=0):
    """Simple DER TLV parser."""
    if offset >= len(data):
        return None
    
    tag_byte = data[offset]
    idx = offset + 1
    
    # Handle multi-byte tag
    if (tag_byte & 0x1F) == 0x1F:
        tag_val = 0
        while idx < len(data):
            b = data[idx]
            idx += 1
            tag_val = (tag_val << 7) | (b & 0x7F)
            if not (b & 0x80):
                break
        tag = (tag_byte, tag_val)
    else:
        tag = (tag_byte, tag_byte & 0x1F)
        
    # Handle length
    if idx >= len(data):
        return None
    len_byte = data[idx]
    idx += 1
    
    if len_byte < 0x80:
        length = len_byte
    else:
        num_len_bytes = len_byte & 0x7F
        if idx + num_len_bytes > len(data):
            return None
        length = int.from_bytes(data[idx:idx+num_len_bytes], 'big')
        idx += num_len_bytes
        
    value = data[idx:idx+length]
    next_offset = idx + length
    
    is_constructed = bool(tag_byte & 0x20)
    tag_class = (tag_byte & 0xC0) >> 6  # 0=univ, 1=app, 2=ctx, 3=priv
    
    return {
        'offset': offset,
        'tag_byte': tag_byte,
        'tag_class': tag_class,
        'is_constructed': is_constructed,
        'tag_num': tag[1],
        'header_len': idx - offset,
        'length': length,
        'value': value,
        'next_offset': next_offset
    }

def decode_node(data, offset=0, max_len=None):
    nodes = []
    end = offset + max_len if max_len is not None else len(data)
    curr = offset
    
    while curr < end:
        tlv = parse_asn1_tlv(data, curr)
        if not tlv or tlv['next_offset'] > end:
            break
            
        node = {
            'offset': tlv['offset'],
            'tag_byte': tlv['tag_byte'],
            'tag_class': tlv['tag_class'],
            'is_constructed': tlv['is_constructed'],
            'tag_num': tlv['tag_num'],
            'length': tlv['length'],
            'raw_value': tlv['value']
        }
        
        # If constructed (or SEQUENCE/SET/priv/ctx that contains children)
        if tlv['is_constructed'] or tlv['tag_byte'] in (0x30, 0x31):
            children = decode_node(tlv['value'], 0, len(tlv['value']))
            node['children'] = children
        else:
            node['children'] = None
            
        nodes.append(node)
        curr = tlv['next_offset']
        
    return nodes

def format_value(node):
    tb = node['tag_byte']
    val = node['raw_value']
    
    if tb == 0x02: # INTEGER
        num = int.from_bytes(val, 'big')
        return f"INTEGER: {num} (0x{num:x})"
    elif tb == 0x01: # BOOLEAN
        return f"BOOLEAN: {bool(val[0] if val else 0)}"
    elif tb in (0x16, 0x13, 0x0C): # IA5String, PrintableString, UTF8String
        try:
            return f"STRING: '{val.decode('ascii', errors='replace')}'"
        except:
            pass
    elif tb == 0x04: # OCTET STRING
        # Check if it looks like an ASCII FourCC or UUID or hash
        if len(val) == 4 and all(0x20 <= b <= 0x7E for b in val):
            return f"OCTET STRING (FourCC): '{val.decode('ascii')}' (0x{val.hex()})"
        elif len(val) == 16:
            u = binascii.hexlify(val).decode()
            uuid_str = f"{u[0:8]}-{u[8:12]}-{u[12:16]}-{u[16:20]}-{u[20:32]}"
            return f"OCTET STRING (UUID/16B): {uuid_str} (hex: {val.hex()})"
        elif len(val) in (32, 48, 64):
            return f"HASH/DIGEST ({len(val)}B): {val.hex()}"
        else:
            if len(val) <= 32:
                return f"OCTET STRING ({len(val)}B): {val.hex()}"
            else:
                return f"OCTET STRING ({len(val)}B): {val[:16].hex()}...{val[-16:].hex()}"
                
    if len(val) > 0 and all(0x20 <= b <= 0x7E for b in val):
        return f"ASCII: '{val.decode('ascii')}'"
    return f"HEX ({len(val)}B): {val[:32].hex()}{'...' if len(val) > 32 else ''}"

def dump_tree(nodes, depth=0):
    for n in nodes:
        indent = "  " * depth
        tag_str = f"[0x{n['tag_byte']:02x} cl={n['tag_class']} num={n['tag_num']}]"
        
        if n['children'] is not None:
            if len(n['children']) == 2 and n['children'][0]['tag_byte'] == 0x16:
                tag_name = n['children'][0]['raw_value'].decode('ascii', errors='replace')
                val_repr = format_value(n['children'][1])
                print(f"{indent}+-- {tag_name}: {val_repr}")
                if n['children'][1]['children']:
                    dump_tree(n['children'][1]['children'], depth + 1)
            elif len(n['children']) >= 1 and n['children'][0]['tag_byte'] == 0x16 and len(n['children'][0]['raw_value']) == 4:
                tag_name = n['children'][0]['raw_value'].decode('ascii', errors='replace')
                print(f"{indent}+-- TAG '{tag_name}' (len={n['length']}):")
                dump_tree(n['children'][1:], depth + 1)
            else:
                print(f"{indent}+-- {tag_str} cons (len={n['length']}):")
                dump_tree(n['children'], depth + 1)
        else:
            val_repr = format_value(n)
            print(f"{indent}+-- {tag_str} prim (len={n['length']}): {val_repr}")

def extract_manifest_dict(nodes):
    entries = {}
    def walk(n):
        if n.get('children'):
            if len(n['children']) == 2 and n['children'][0]['tag_byte'] == 0x16:
                key = n['children'][0]['raw_value'].decode('ascii', errors='replace')
                val_node = n['children'][1]
                entries[key] = val_node
            for ch in n['children']:
                walk(ch)
    for node in nodes:
        walk(node)
    return entries

if __name__ == '__main__':
    if len(sys.argv) < 2:
        print(f"Usage: {sys.argv[0]} <manifest.img4 / manifest.im4m / lpol.img4>")
        sys.exit(1)
        
    path = sys.argv[1]
    with open(path, 'rb') as f:
        data = f.read()
        
    print(f"================================================================")
    print(f"File: {path} ({len(data)} bytes)")
    import hashlib
    print(f"SHA256: {hashlib.sha256(data).hexdigest()}")
    print(f"================================================================")
    
    tree = decode_node(data)
    dump_tree(tree)
    
    print("\n---------------- KEY PROPERTIES FOUND ----------------")
    prop_dict = extract_manifest_dict(tree)
    for k, v in sorted(prop_dict.items()):
        print(f"  {k:8s} -> {format_value(v)}")
