# Inter

Inter 4.1's variable font, cut down to Latin, Latin Extended and Vietnamese, with the weight axis (100 through 900) and the optical size fixed at text size (14). Made from `InterVariable.ttf` in the release with fontTools:

```sh
pyftsubset InterVariable.ttf --layout-features='*' --output-file=subset.ttf \
  --unicodes="U+0000-00FF,U+0100-024F,U+02B0-02FF,U+0300-036F,U+1E00-1EFF,U+2000-206F,U+20A0-20CF,U+2190-21FF,U+2200-22FF,U+2300-23FF,U+25A0-25FF,U+2122,U+2212,U+FEFF,U+FFFD"
fonttools varLib.instancer subset.ttf opsz=14 -o Inter.ttf
```

Other scripts use the system's fonts. Nothing downloads at runtime.

[Inter project](https://github.com/rsms/inter) · [SIL Open Font License 1.1](OFL.txt)
