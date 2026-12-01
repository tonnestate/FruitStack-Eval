import random
src=open('tiles.py').read(); g={}; exec(src[:src.index('random.seed(5)')],g)
solve,refutes=g['solve'],g['refutes']
random.seed(9); n=0; bad=0
for _ in range(400):
    N=random.choice((10,12,14,16)); C=[tuple(random.sample(range(N),3)) for _ in range(round(random.choice((0.6,0.7,0.8))*N))]
    if not solve(N,C,False)[0]: continue
    n+=1; bad+=refutes(N,C,4)
print('SAT instances',n,'wrongly refuted at k=4:',bad)
