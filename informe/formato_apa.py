import re,sys
h=open(sys.argv[1],encoding='utf-8').read()
NOTA='<p class="nota"><i>Nota.</i> Elaboración propia con datos de UNALM (2026).</p>'
def cap(m):
    return f'<b>{m.group(1)} {m.group(2)}</b><br><i>{m.group(3).strip()}</i>'
# tablas: caption -> APA; nota debajo
h=re.sub(r'<caption>(?:<p>)?(Tabla) (\d+)\. (.*?)(?:</p>)?</caption>',lambda m:'<caption>'+cap(m)+'</caption>',h,flags=re.S)
h=re.sub(r'</table>','</table>\n'+NOTA,h)
# figuras: figcaption -> APA (column-reverse la pone arriba); nota debajo
def fig(m):
    inner=m.group(1)
    c=re.search(r'<figcaption[^>]*>(?:<p>)?(Figura) (\d+)\. (.*?)(?:</p>)?</figcaption>',inner,flags=re.S)
    img=re.sub(r'<figcaption.*?</figcaption>','',inner,flags=re.S)
    return '<figure>'+NOTA+img+'<p class="cap">'+cap(c)+'</p></figure>'
h=re.sub(r'<figure>(.*?)</figure>',fig,h,flags=re.S)
h=h.replace('<h1 class="referencias"','<h1 class="referencias"')
open(sys.argv[1],'w',encoding='utf-8').write(h)
