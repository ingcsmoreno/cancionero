ChordPro

```bash
docker run --rm -it -v $(pwd):/songs -w /songs chordpro/chordpro:latest bash
```
ó
```bash
docker run --rm -v $(pwd):/songs -w /songs chordpro/chordpro:latest ./build.sh 
```


```bash
find ./ -type f -name "*.cho" > files.tmp
chordpro --filelist=files.tmp --config=config.json --output cancionero.pdf
rm -rf files.tmp
```


Canciones:
Kilometro 11
Entre a mi Hogar
Brindis - la sole
rosa de los vientos - mago de oz
mujer amante - rata blanca