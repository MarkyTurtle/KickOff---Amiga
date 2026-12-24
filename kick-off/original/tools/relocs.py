#!/usr/bin/env python3
"""Decode the GEMDOS relocation table left on the disk behind the deleted copy of the game.
First long = offset of the first address in the text; then one byte per step, 1 = move on 254, 0 = end."""
import struct
def decode(t):
    a=struct.unpack('>I',t[:4])[0]; r=[a]
    for i,c in enumerate(t[4:]):
        if c==0: return r,i+5
        a+=254 if c==1 else c
        if c!=1: r.append(a)
    raise SystemExit('no end marker')
