from itertools import product
from collections import Counter
def dist(name, rule):
    c=Counter(rule(*x) for x in product(range(3),repeat=5))
    tot=sum(c.values())
    print(f"{name}: {len(c)} Muster, max {max(c.values())/tot:.0%} | " + ", ".join(f"{k} {v/tot:.0%}" for k,v in c.most_common()))

# Schwarm: freq[none,occ,reg] reaction[no,friendly,diff] clarity[nothing,amb,pos] blockade[barely,unclear,self] direction[not,hard,slow]
def crush(f,r,c,b,d):
    if c==2 and b==2: return 'crush_self_block*'
    if r==0 or c==0: return 'crush_from_afar*' if (f==0 or b==0) else 'crush_no_echo*'
    if c==2: return 'emotional_openness_no_action'
    return 'inconsistent_warmth'
# Kennenlernen: init[me,eq,them] interest[res,hard,gen] consist[breaks,waves,stable] blockade[little,distance,unclear] dir[stag,hard,fwd]
def talking(i,q,k,b,d):
    if i==0 and q!=2: return 'reactive_interest'
    if d==0: return 'stalled_momentum*'
    if q==2 and k!=0: return 'slow_but_real*'
    if i==2: return 'they_lead*'
    return 'inconsistent_warmth'
# Situationship: clarity[never,hinted,both] avoid[them,both,me] balance[me,eq,they] stay[real,fear,hope] dir[circles,hard,slow]
def situ(c,a,bal,s,d):
    if s==1: return 'stay_out_of_fear*'
    if bal==0 and c!=2: return 'one_sided_investment*'
    if a==1: return 'mutual_avoidance*'
    if c==2: return 'named_but_open*'
    return 'emotional_openness_no_action'
# Ex: init[me,mutual,them] contact[none,spor,reg] unresolved[nothing,feel,conflict] stand[moving,back,want] dir[clearer,unclear,pulling]
def ex(i,k,u,s,d):
    if s==0 and d!=2: return 'letting_go*'
    if k==2 and s!=0: return 'ex_contact_loop*'
    if i==2 and (s!=0 or u==1): return 'abandoned'
    if i!=2 and s!=0: return 'mutual_dissolution'
    if u==2: return 'generic_misalignment'
    return 'breakup_unfinished (=alte projection_bias-Texte)'
# Beziehung: change[stable,drifted,tensions] conflict[address,avoid,escalate] close[close,fluct,distant] doubt[same,oneChanged,foundation] dir[working,hard,drifting]
def rel(ch,co,cl,do,d):
    if co==2 or (ch==2 and cl==2): return 'high_tension_relationship'
    if cl==0 and co!=1 and d!=2: return 'stable_with_question*'
    if do==1: return 'one_changed*'
    return 'silent_drift'
for n,r in [('Schwarm',crush),('Kennenlernen',talking),('Situationship',situ),('Ex',ex),('Beziehung',rel)]: dist(n,r)
