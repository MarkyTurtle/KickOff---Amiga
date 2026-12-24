"""Extra Time on one disk: see kick-off/enhanced/tools/disk_profile.py"""
import os
LABEL='ExtraTime'
SIGNATURE=b'EXTRA TIME PROGRAM DISK. Do not use this sector. '
FORMATIONS=('4-2-4','4-3-3','4-4-2','5-3-2','blitz','criscros','lockout','wingplay')
OWN=os.path.join(os.path.dirname(os.path.abspath(__file__)),'../disk')
