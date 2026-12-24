"""What build_disk.py, pack_files.py and check_disk.py need to know about a game. Kick Off, unless DISK_PROFILE names a
module file, as extra-time/enhanced/build.sh does."""
import importlib.util,os
LABEL='KickOff'
SIGNATURE=b'KICK OFF PROGRAM DISK. Do not use this sector. '    # main.s has the first 8 letters
LEFT_OUT=('backup.pic','kload')                                 # never loaded; no longer needed
FORMATIONS=('tact',)                                            # starts of names: into FORMATIONS.DAT
START=('pitch.dat','panel.iff','fonts.bl3','cornsel')           # into START.DAT, with FORMATIONS.DAT
LEAGUE=('lmenu','topleague','mainleague')                       # into LEAGUE.DAT
ASSEMBLED=('kick-off','START.DAT','LEAGUE.DAT')                 # taken from builddir, not from the original disk
# in the order they are loaded, then the rest by name: fewer head movements
LOADING='kick-off start.dat fbgraph4.iff title sounds fbgraph.new fbgraph2.new league.dat scoreboa.iff'.split()
OWN=os.path.join(os.path.dirname(os.path.abspath(__file__)),'../disk')   # our startup-sequence
if os.environ.get('DISK_PROFILE'):
    _s=importlib.util.spec_from_file_location('game_profile',os.environ['DISK_PROFILE']); _m=importlib.util.module_from_spec(_s); _s.loader.exec_module(_m)
    globals().update({k:v for k,v in vars(_m).items() if k.isupper()})
