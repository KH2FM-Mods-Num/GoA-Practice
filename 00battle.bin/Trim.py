f = open('FmlvList - Copy.yml').readlines()
g = open('FmlvList.yml','w')

for i in f:
    if '  Experience: ' in i:
        g.write('  Experience: 9999999\n')
    else:
        g.write(i)

g.close()

f = open('LvupList - Copy.yml').readlines()
g = open('LvupList.yml','w')

for i in f:
    if '    Exp: ' in i:
        g.write('    Exp: 9999999\n')
    else:
        g.write(i)

g.close()
