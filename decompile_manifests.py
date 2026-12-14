#!/usr/bin/env python3
import os
import sys
import hashlib
from parse_manifest import decode_node, extract_manifest_dict, format_value

def summarize_file(path, label):
    with open(path, 'rb') as f:
        data = f.read()
    tree = decode_node(data)
    props = extract_manifest_dict(tree)
    
    print(f"\n================================================================================")
    print(f" {label}: {os.path.basename(path)}")
    print(f" Path: {path}")
    print(f" Size: {len(data)} bytes | SHA256: {hashlib.sha256(data).hexdigest()[:16]}...")
    print(f"================================================================================")
    
    # Selected highlights
    keys_order = ['CHIP', 'BORD', 'ECID', 'vuid', 'kuid', 'nsih', 'lpnh', 'rpnh', 'spih', 'stng', 'BNCH', 'DGST', 'ibot', 'sepi']
    for k in keys_order:
        if k in props:
            print(f"  {k:6s} -> {format_value(props[k])}")
            
    # Print other unique tags
    other_keys = [k for k in sorted(props.keys()) if k not in keys_order]
    print(f"  Other tags ({len(other_keys)}): {', '.join(other_keys)}")

print("################################################################################")
print("#            APPLE SILICON MANIFEST & POLICY DECOMPILATION REPORT              #")
print("################################################################################")

# 1. macOS Local Policy
summarize_file("/home/httperry/QuickTouch/extracted_manifests/macos/7E19A1D4E4E56A45C480BC8C2170BB87E8FE0C4B5ECC14D7CF6E02FB4B320AB99047053A82A455951F43D7F161B0D85F.img4", "macOS LocalPolicy (7E19)")
summarize_file("/home/httperry/QuickTouch/extracted_manifests/macos/2383A4B1B050F830C7F086CD434B2137064B5BE675413FF578158B5D8186FAF4F6A84811DA46789205F0B23111B39E65.img4", "macOS LocalPolicy (2383)")

# 2. Asahi Local Policy
summarize_file("/home/httperry/QuickTouch/extracted_manifests/asahi/7E19A1D4E4E56A45C480BC8C2170BB87E8FE0C4B5ECC14D7CF6E02FB4B320AB99047053A82A455951F43D7F161B0D85F.img4", "Asahi LocalPolicy (7E19)")
summarize_file("/home/httperry/QuickTouch/extracted_manifests/asahi/2383A4B1B050F830C7F086CD434B2137064B5BE675413FF578158B5D8186FAF4F6A84811DA46789205F0B23111B39E65.img4", "Asahi LocalPolicy (2383)")

# 3. iBoot Tickets (Generic vs Personalized)
summarize_file("/home/httperry/QuickTouch/manifests/asahi_ibot.im4m", "Asahi Generic iBoot Ticket (Manifests folder)")
summarize_file("/home/httperry/QuickTouch/extracted_manifests/asahi_ibot_personalized.im4m", "Asahi Personalized iBoot Ticket (Disk)")
summarize_file("/home/httperry/QuickTouch/extracted_manifests/macos_ibot_personalized.im4m", "macOS Personalized iBoot Ticket (Disk)")

# 4. SFR SEP Ticket
summarize_file("/home/httperry/QuickTouch/extracted_manifests/sfr_sep_apticket.der", "SFR SEP Firmware Ticket (Disk)")

