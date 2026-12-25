"""Puts names where the disassembly has bare numbers: fields of the game's records, hardware registers and
library calls. It also says at the end of a line which state or phase a number stands for.

The names assemble to the same numbers, so the program does not change. What a register points at is followed line
by line through each routine, starting from the conventions of the match code: A5 = player, A0 and A1 = teams,
A4 = another player, A6 = game_block in the menus. Offsets that are not in the record stay numbers."""
import re

# ---- records: offset -> name. fields(extra_time) returns the variant ----
PLAYER = {0:'x',2:'x_fraction',4:'y',6:'y_fraction',8:'heading',0xa:'speed',0xc:'state',0xe:'unused_0e',0x10:'frame',0x12:'half_heading',
  0x14:'number',0x16:'ball_distance',0x1c:'no_touch',0x1e:'hold',0x20:'radar_x',0x22:'radar_y',0x24:'skill_speed',0x28:'skill_accuracy',
  0x2a:'skill_stamina',0x2c:'skill_aggression',0x30:'speed_lost',0x32:'times_tired',0x34:'unused_34',0x36:'name',0x46:'place_x',0x48:'place_y',
  0x76:'our_kick_off_x',0x78:'our_kick_off_y',0x7a:'their_kick_off_x',0x7c:'their_kick_off_y',0x7e:'our_goal_kick_x',0x80:'our_goal_kick_y',
  0x82:'their_goal_kick_x',0x84:'their_goal_kick_y'}
PLAYER_COMMENT = {'x':'long, 16.16','y':'long, 16.16','heading':'direction 0-7','speed':'pixels a frame x 65.5','state':'see docs/PLAY.md',
  'frame':'animation counter, 8.8. -1 = finished','half_heading':'direction to his target in 16 steps, -1 = none','number':'0-10, 0 = goalkeeper',
  'ball_distance':'long, squared','no_touch':'frames before he may touch the ball again','hold':'frames he stays the owner without touching the ball',
  'skill_speed':'long, 16.16','speed_lost':'by a knock, given back 1 at a time','name':'16 bytes','place_x':'12 places, one for each ball zone: x, y',
  'target_x':'or a countdown, or 1 = this tackle has touched the ball','fouls':'running total with the referee','cards':'1 = booked, 2 = sent off',
  'timer':'long or word: how long he lies on the ground, or how far to keep away','action':"goalkeeper's action, 0 = use the state",
  'blit':'long: where he is drawn, 0 = nowhere','blit_source':'long','blit_shift':'word','radar_x':'his dot on the radar'}
TEAM = {0:'players',4:'owner',8:'end',0xa:'nearest',0xe:'second_nearest',0x12:'joystick',0x16:'controlled',0x1a:'bar',0x1e:'bar_left',0x20:'bar_right'}
TEAM_COMMENT = {'players':'long: the first of his 11','owner':'long: player who has the ball, 0 = none','end':'word: 0 = defends the top goal, 1 = the bottom one',
  'nearest':'long: outfield player nearest the ball','second_nearest':'long','joystick':'long: 0 = the computer plays','controlled':'long: player under the joystick',
  'bar':'long: where the bar under him is drawn, 0 = nowhere','bar_left':'word: its pixels','bar_right':'word','bar_left_2':'word: second bar, KICK AND RUN off',
  'formation':'word: which is loaded, -1 = none','name':'16 bytes'}
ROW = {0:'who',2:'played',4:'won',6:'drawn',8:'lost',0xa:'points',0xc:'position',0xe:'order'}
ROW_COMMENT = {'who':'0 = computer, 3 = a person; 1, 2 = his joystick, during the match','position':'0-7','order':'starting order, decides the fixtures'}
STRENGTH = {0:'speed',2:'accuracy',4:'stamina',8:'aggression',0xa:'keeper'}
BLIT = {0:'dest',4:'source',8:'shift'}

def records(et):
    p,t=dict(PLAYER),dict(TEAM)
    q=dict(target_x=0x8a,target_y=0x90,line_up_x=0x86,line_up_y=0x88,fouls=0x94,cards=0x96,timer=0x98,action=0x9c,blit=0x9e,blit_source=0xa2,blit_shift=0xa6)
    if et:
        q=dict(target_x=0x88,line_up_x=0x8c,line_up_y=0x8e,target_y=0x98,fouls=0x9c,cards=0x9e,timer=0xa0,action=0xa4,blit=0xa6,blit_source=0xaa,blit_shift=0xae,skill_control=0x2e)
        t.update({0x22:'bar_left_2',0x24:'bar_right_2',0x28:'formation',0x2a:'name',0x3a:'unused_3a'})
    else: t.update({0x24:'formation',0x26:'name',0x36:'unused_36'})
    p.update({v:k for k,v in q.items()})
    j={2:'fire'}
    if et: j[6]='fire_used'
    return {'pl':p,'tm':t,'js':j,'lr':ROW,'st':STRENGTH,'bl':BLIT}
SIZES={'pl':0x172,'lr':0x10}

CUSTOM = {0x02:'dmaconr',0x04:'vposr',0x06:'vhposr',0x0a:'joy0dat',0x0c:'joy1dat',0x1a:'dskbytr',0x1c:'intenar',0x1e:'intreqr',0x20:'dskpt',0x24:'dsklen',0x26:'dskdat',
  0x40:'bltcon0',0x42:'bltcon1',0x44:'bltafwm',0x46:'bltalwm',0x48:'bltcpt',0x4c:'bltbpt',0x50:'bltapt',0x54:'bltdpt',0x58:'bltsize',0x60:'bltcmod',0x62:'bltbmod',
  0x64:'bltamod',0x66:'bltdmod',0x70:'bltcdat',0x72:'bltbdat',0x74:'bltadat',0x7e:'dsksync',0x80:'cop1lc',0x84:'cop2lc',0x88:'copjmp1',0x8a:'copjmp2',0x8e:'diwstrt',0x90:'diwstop',
  0x92:'ddfstrt',0x94:'ddfstop',0x96:'dmacon',0x9a:'intena',0x9c:'intreq',0x9e:'adkcon',0xe0:'bplpt',0x100:'bplcon0',0x102:'bplcon1',0x104:'bplcon2',
  0x108:'bpl1mod',0x10a:'bpl2mod',0x120:'sprpt',0x180:'color'}
for _c in range(4):
    for _o,_n in ((0,'lc'),(4,'len'),(6,'per'),(8,'vol')): CUSTOM[0xa0+16*_c+_o]='aud%d%s'%(_c,_n)
CIA = {0xbfe001:'ciaa_pra',0xbfec01:'ciaa_sdr',0xbfed01:'ciaa_icr',0xbfee01:'ciaa_cra',0xbfd100:'ciab_prb',0xbfdd00:'ciab_icr'}
LVO = {0x1e:'Open',0x24:'Close',0x2a:'Read',0x30:'Write',0x84:'Forbid',0x96:'SuperState',0x9c:'UserState',0x198:'OldOpenLibrary'}

# ---- what a register points at ----
MATCH = {'animate','keeper','kicks','players','teams','rules','radar','panel'}
MENU = {'menus','scoreboard','league'}
ENTRY = {  # routine: registers that differ from the conventions on entry
 'team_set_state':{'a2':'tm'},'joystick_run':{'a2':'js'},'celebrate_goal':{'a2':'pl'},'corner_selector_run':{'a2':'js'},'corner_selector_loop':{'a2':'js'},
 'corner_chosen':{'a2':'js'},'menu_fire_test':{'a3':'js'},'button_wait':{'a4':'js'},'team_make_stats':{'a5':'pl'},'player_draw_xor':{'a3':'bl'},'xor_blit':{'a3':'bl'},'xor_erase':{'a3':'bl'},
 'blit_xor_clipped':{'a3':'bl'},'ball_draw_xor':{'a3':'bl'},'joystick_chip_test':{'a2':'js'},'joystick_knock_on':{'a2':'js'},'joystick_dribble_test':{'a2':'js'},
 'roll_midfield':{'a0':'st','a1':'st'},'roll_aggression':{'a0':'st','a1':'st'},'simulate_step':{'a0':'st','a1':'st'},'match_simulate':{'a0':'st','a1':'st'},
 'team_strength':{'a2':'pl','a3':'st'},'corner_selector_draw':{'a5':None},'load_corner_selector':{'a5':None},'radar_outline':{'a5':None},
 'disk_wait_blit':{'a2':'hw'},'disk_wait_dma':{'a0':'hw'},'keeper_penalty_guess':{'a2':'js'},'disk_blit_setup':{'a2':'hw'},'control_change':{'a3':'pl'},'name_edit_loop':{'a3':'js'},
 'st_flash_player':{'a2':'pl'},'show_scoreboard':{'a4':'hw'},
}
AFTER_CALL = {'frontend_load':{'a6':'gb'},'load_everything':{'a6':'gb'},'show_screen_4pl':{'a4':'hw'},'show_screen_5pl':{'a4':'hw'}}
TO_PLAYER = re.compile(r'^(last_player|last_kicker|fouled_player|fouling_player|corner_player|throw_in_player|panel_player|nearest_player|second_player|shot_player|team_[ab]|tm_(players|owner|nearest|second_nearest|controlled)\(a\d\)|near_\w+_player)$')
TO_TEAM = re.compile(r'^(last_team|other_team|fouled_team|fouling_team)$')
TO_JOY = re.compile(r'^(joystick_[ab]|tm_joystick\(a\d\)|gb_joystick_[ab]\(a6\))$')
LINE = re.compile(r'^(\t([a-z]+)(?:\.\w)?\t)(.*?)(\s*)(\t; .*)?$')
OFFSET = re.compile(r'(?<![\w$)#+-])(\$[0-9a-f]+|0)\((a[0-7])(?=[,)])')

def hw(o): return CUSTOM[o] if o in CUSTOM else CUSTOM[o-1]+'+1' if o-1 in CUSTOM and o<0x180 else None
def hwabs(m):
    o=int(m[1],16)
    if o==0: return 'custom'+(m[2] or '')
    if 0x180<=o<0x1c0: n='color+%d*2'%((o-0x180)//2) if o>0x180 else 'color'
    else: n=hw(o)
    return '(custom+%s)%s'%(n,m[2] or '') if n else m[0]

class Symbols:
    def __init__(s,extra_time,block):
        """block: list of (offset, label) in game_block"""
        s.et=extra_time; s.rec=records(extra_time); s.block=dict(block); s.left=[]; s.count=0
    def convert(s,file,lines,states=None):
        """lines of one source file -> the same with names"""
        base=file.split('/')[-1][:-2]; std={}
        if base in MATCH: std={'a0':'tm','a1':'tm','a4':'pl','a5':'pl'}
        if base in MENU: std={'a6':'gb'}
        reg=dict(std); out=[]
        for l in lines:
            m=re.match(r'^(\w+):',l)
            if m:
                if not re.match(r'loc_[0-9a-f]{5}$',m[1]):
                    keep={r:t for r,t in reg.items() if r in('a2','a3') and t=='js'}
                    reg={**keep,**std,**ENTRY.get(m[1],{})}
                out.append(l); continue
            m=LINE.match(l)
            if not m or m[2] in('dc','dcb','ds'): out.append(l); continue
            op,a,pad,c=m[2],m[3],m[4],m[5] or ''
            def off(k):
                o,r=int(k[1].replace('$',''),16),k[2]; t=reg.get(r)
                n=None
                if t=='hw': n=hw(o)
                elif t=='gb': n='gb_'+s.block[o] if o in s.block else None
                elif t: n=t+'_'+s.rec[t][o] if o in s.rec[t] else None
                if n: s.count+=1; return '%s(%s'%(n,r)
                if t and t!='hw': s.left.append((file,l.strip()))
                return k[0]
            b=OFFSET.sub(off,a)
            b=re.sub(r'(?<!#)-\$([0-9a-f]+)\(a6\)',lambda k:'_LVO%s(a6)'%LVO[int(k[1],16)] if int(k[1],16) in LVO else k[0],b)
            b=re.sub(r'(?<!#)\$dff([0-9a-f]{3})(\.l)?(?![0-9a-f])',hwabs,b)
            b=re.sub(r'(?<!#)\$(bf[de][0-9a-f]{3})(\.l)?(?![0-9a-f])',lambda k:'(%s)%s'%(CIA[int(k[1],16)],k[2] or '') if int(k[1],16) in CIA else k[0],b)
            if base in MATCH: b=re.sub(r'#\$(172|73a|d02)(?=,a)',lambda k:'#%spl_sizeof'%{'172':'','73a':'5*','d02':'9*'}[k[1]],b)
            # where does it point now?
            k=re.match(r'^(.*),(a[0-6])$',b)
            if k and op in('lea','movea','move'):
                src,r=k[1],k[2]; t=None
                if op=='lea':
                    if src in('$dff000.l','custom.l'): t='hw'
                    elif src=='game_block': t='gb'
                    elif re.match(r'team_[ab]$',src) or re.match(r'gb_team_[ab]\(a6\)$',src): t='tm'
                    elif re.match(r'joystick[12]$',src): t='js'
                    elif re.match(r'(ball|shadow|aim|corner_cursor)_blit$',src) or re.match(r'pl_blit\(a\d\)$',src): t='bl'
                    elif src=='league_table': t='lr'
                    elif re.match(r'strength_[ab]$',src): t='st'
                    elif re.match(r'(pl_x|0)\(a\d\)$',src): t=reg.get(src[-3:-1])
                elif src in('a0','a1','a2','a3','a4','a5'): t=reg.get(src)
                elif TO_PLAYER.match(src): t='pl'
                elif TO_TEAM.match(src): t='tm'
                elif TO_JOY.match(src): t='js'
                elif re.match(r'(gb_team_[ab])\(a6\)$',src): t='pl'
                elif re.match(r'd\d$',src): t='pl' if r=='a3' and base=='kicks' else 'js' if base=='keeper' and r=='a2' else None
                elif src=='$4.w': t=None
                elif re.search(r'\((a\d),d\d\.w\)$',src) and base in('kicks','players'): t='pl'
                reg[r]=t
            if op in('jsr','bsr') and a.split('(')[0] in AFTER_CALL: reg.update(AFTER_CALL[a.split('(')[0]])
            k=re.match(r'^#\$([0-9a-f]+),(a[0-5])$',b)
            if k and op in('adda','addq','suba') and reg.get(k[2]) in('pl','tm'):   # no longer the start of the record
                t=reg[k[2]]; o=int(k[1],16)
                if op=='adda' and o in s.rec[t]: b='#%s_%s,%s'%(t,s.rec[t][o],k[2])
                reg[k[2]]=None
            if b!=a: l=m[1]+(b.ljust(36) if c else b)+c
            out.append(l)
        return s.explain(base,out,states) if states else out
    def explain(s,base,L,states):
        """states: table name -> list of routine names"""
        pl,ke,ph=states
        def say(i,t):
            if t not in L[i] and re.search(r'; [0-9a-f]{5}$',L[i]): L[i]+='  '+t
        name=lambda T,n:T[n] if n<len(T) else None
        def state(n,keeper):
            T=ke if keeper or n>=len(pl) else pl
            return 'state %d: %s'%(n,T[n]) if n<len(T) else None
        for i,l in enumerate(L):
            m=re.match(r'^\t(?:move|cmpi)\.w\t#\$([0-9a-f]+),(pl_state\(a\d\)|pl_action\(a\d\)|match_phase)',l)
            if m:
                n=int(m[1],16)
                if m[2]=='match_phase': t='phase %d: %s'%(n,ph[n])
                else: t=state(n,base=='keeper' or m[2].startswith('pl_action'))
                if n==0 and m[2]!='match_phase': t='absent' if 'state' in m[2] else 'no action'
                if t: say(i,t)
            m=re.match(r'^\t(?:jsr|jmp)\t(teams_set_states(?:_2)?|team_set_state)\b',l)
            if m:
                for j in range(i-1,max(i-6,0),-1):
                    k=re.match(r'^\tmove\.w\t#\$([0-9a-f]+),(d[01]) ',L[j])
                    if k and (k[2]=='d0' or m[1]!='team_set_state'):
                        n=int(k[1],16); who='' if m[1]=='team_set_state' else ('team A: ','team B: ')[int(k[2][1])] if m[1]=='teams_set_states' else ('team A0: ','team A1: ')[int(k[2][1])]
                        say(j,who+'state %d: %s'%(n,pl[n] if 'bad' not in pl[n] else ke[n]))
        return L
    def structs(s):
        o=['; structs.i - records of the game, as offsets from an address register. See docs/DATA.md.','; Generated by tools/symbols.py']
        def rec(t,title,com):
            o.extend(['','; '+title])
            for a,n in sorted(s.rec[t].items()): o.append('%s_%s'%(t,n)+'\t'*max(1,3-len(t+'_'+n)//8)+'equ\t$%02x'%a+('\t; '+com[n] if n in com else ''))
            if t in SIZES: o.append('%s_sizeof\t\tequ\t$%x'%(t,SIZES[t]))
        rec('pl','Player: 22 of them in a row, A5 in the match code',PLAYER_COMMENT)
        rec('tm','Team: A0 = the team being updated, A1 = the other one',TEAM_COMMENT)
        rec('js','Joystick: direction 0-7 or -1 at offset 0',{'fire':'0, or -1 while FIRE is down','fire_used':'-1 = this press has done its work'})
        rec('lr','Row of league_table',ROW_COMMENT)
        rec('bl','Blit record: what xor_blit needs to know to take the image away again',{'dest':'long, in the players layer. 0 = not drawn','source':'long','shift':'word'})
        rec('st','Strength of a team, for match_simulate',{'keeper':"the goalkeeper's speed x 11"})
        o.extend(['','; game_block: A6 in the menus. The same variables the match uses by name'])
        for a,n in sorted(s.block.items()):
            if a<12: o.append('gb_%s\t\tequ\t$%02x\t; long: address of the routine'%(n,a)); continue
            o.append('gb_%s'%n+'\t'*max(1,3-len('gb_'+n)//8)+'equ\t%s-game_block'%n if not n.endswith('_name') else 'gb_%s'%n+'\t\tequ\tteam_%s-game_block+tm_name'%n[5])
        return '\n'.join(o)+'\n'
    def hardware(s):
        o=['; hardware.i - the hardware registers and library calls the game uses. Generated by tools/symbols.py','','custom\tequ\t$dff000','']
        o+=['%s\tequ\t$%03x'%(n,a) for a,n in sorted(CUSTOM.items())]+['']
        o+=['%s\tequ\t$%06x'%(n,a) for a,n in sorted(CIA.items(),reverse=True)]+['','; dos.library: Open to Write. exec.library: the others']
        o+=['_LVO%s\tequ\t-%d'%(n,a) for a,n in sorted(LVO.items())]
        return '\n'.join(o)+'\n'
