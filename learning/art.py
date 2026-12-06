"""Original line drawings for the learning site."""

PERSON = '''
<path d="M-11 -39 C-14 -52 0 -59 10 -51 C21 -43 14 -30 3 -30 C-6 -30 -11 -34 -11 -39Z"
      fill="#fffdf4"/>
<path d="M2 -30 L0 0 M1 -24 L-16 -11 -23 -16 M1 -24 L16 -16 24 -26 M0 0 L-12 19 -20 20 M0 0 L10 18 17 19"/>
<path d="M-2 -43 h.3 M6 -43 h.3 M1 -38 q3 3 7 -1"/>
'''

HERO = '''
<path d="M28 203 Q222 191 487 203 M33 209 Q190 204 320 208" stroke="#648579" opacity=".44"/>
<path d="M92 124 C157 144 205 81 260 86 S326 166 425 110" stroke="#496d62" stroke-dasharray="3 7"/>
<g fill="#fdfbf2">
  <path d="M85 105 l48 -2 2 48 -49 1z" transform="rotate(-8 109 127)" fill="#f6dc91"/>
  <path d="M149 99 l45 -2 2 48 -46 1z" transform="rotate(10 172 122)"/>
  <path d="M220 82 l47 -1 1 48 -47 2z" transform="rotate(-13 244 104)" fill="#e0cef9"/>
  <path d="M286 108 l49 -1 -1 49 -48 -2z" transform="rotate(11 310 132)"/>
  <path d="M364 90 l50 -3 1 49 -49 1z" transform="rotate(-8 390 112)" fill="#f6dc91"/>
</g>
<g stroke="none" fill="#1d3e34" font-family="Georgia,serif" text-anchor="middle" font-size="37" font-style="italic">
  <text x="109" y="139" transform="rotate(-8 109 127)">3.</text>
  <text x="173" y="135" transform="rotate(10 172 122)">1</text>
  <text x="243" y="117" transform="rotate(-13 244 104)">4</text>
  <text x="311" y="146" transform="rotate(11 310 132)">1</text>
  <text x="390" y="126" transform="rotate(-8 390 112)">5</text>
  <text x="262" y="57" font-size="58">π</text>
  <text x="455" y="105" font-size="50">?</text>
</g>
<path d="M238 63 q21 5 43 0 M180 43 v15 m-7 -7 h14 M326 59 v17 m-8 -9 h16 M427 149 v16 m-8 -8 h16" stroke="#814cab"/>
<g transform="translate(54 180) scale(1.05)">PERSON</g>
<path d="M77 151 L110 125" stroke="#385b4f"/>
<g transform="translate(440 181) scale(-.79 .79)">PERSON</g>
<path d="M38 86 q-9 -14 5 -23 q13 -6 21 5 q6 13 -8 20 l-1 10 -8 -1 -1 -10z" fill="#f6dc91"/>
<path d="M43 103 l14 1 M37 55 l-5 -6 M53 52 l1 -9 M69 57 l7 -5 M30 69 l-9 -3" stroke="#996425"/>
'''

SCENES = {
    "digits": '<path d="M102 46h113v49H102z M126 46v49 M157 46v49 M187 46v49"/><text x="106" y="78">0 . 6 2 5</text>',
    "blocks": '<path d="M103 58h115v33H103z M132 58v33 M161 58v33 M190 58v33"/><path d="M130 52q29-17 62 0 M103 98q25 15 57 0"/><text x="110" y="82">0 1 0 1</text>',
    "construct": '<path d="M105 75l20-27 24 12 19-20 25 18 25-22 M105 83l20 7 24-11 19 12 25-15 25 5" stroke-dasharray="2 4"/><text x="108" y="69">1 2 3 4 5</text>',
    "borel": '<path d="M107 100h104 M116 100V49m0 31h13v20m9 0V60h13v40m10 0V68h13v32m10 0V64h13v36"/><path d="M115 67h98" stroke-dasharray="3 4"/>',
    "wall": '<path d="M106 75h109 M114 68v14 m28-14v14 m28-14v14 m28-14v14 M142 75h28" /><circle cx="142" cy="75" r="4" fill="#26473c"/><circle cx="170" cy="75" r="4" fill="#fffaf0"/><text x="130" y="62">37</text>',
    "weyl": '<circle cx="158" cy="70" r="33"/><path d="M121 70h75 M158 34v73 M158 70l22-19 -8 1 m8-1-1 8"/><circle cx="158" cy="70" r="2"/>',
    "stoneham": '<path d="M116 92c-20-22 0-52 34-48 28 3 61 13 57 35-4 22-59 30-77 17 l11-1m-11 1 7 8"/><text x="124" y="77">1 2 4 8</text>',
    "dynamics": '<path d="M105 100h113 M121 97V61 m27 36V42 m28 55V67 m27 30V51"/><path d="M121 58q13-24 27-19q18 0 28 25q10-18 27-16" stroke-dasharray="3 4"/><circle cx="121" cy="59" r="3"/><circle cx="148" cy="40" r="3"/><circle cx="176" cy="65" r="3"/><circle cx="203" cy="49" r="3"/>',
    "information": '<path d="M105 75h27l11-25h31l12 25h30 M143 92h31 M120 64v22 m82-22v22"/><text x="148" y="75">H</text>',
    "approximation": '<path d="M106 58h112v34H106z M135 58v34 m27-34v34 m28-34v34 M137 100q38 16 80 0"/><text x="114" y="82">1 0 0 0</text>',
    "domination": '<path d="M106 100h113 M114 100V77h17v23 M141 100V58h17v42 M168 100V70h17v30 M195 100V83h17v17"/><path d="M108 47h108" stroke-dasharray="3 4"/><text x="182" y="41">C</text>',
    "absolute": '<path d="M99 49h119v54H99z M116 59h87v34h-87z M137 67h46v18h-46z"/><circle cx="161" cy="76" r="3" fill="#26473c"/>',
    "open-questions": '<path d="M105 78h44 m0 0 34-29 m-34 29 34 26"/><text x="183" y="53">2</text><text x="183" y="112">10</text><text x="210" y="82">?</text>',
    "pi": '<path d="M139 89c-6-11-4-26 7-37s27-10 37-1 13 24 6 35l14 17-8 6-14-17c-14 10-31 7-42-3z"/><text x="151" y="80">π</text>',
}


def drawing(scene):
    if scene == "hero":
        body = HERO.replace("PERSON", PERSON)
        bounds = "0 0 510 235"
    else:
        body = (f'<path d="M20 111q103 -5 220 0" opacity=".32"/>'
                f'<g transform="translate(60 92) scale(.74)">{PERSON}</g>'
                + SCENES[scene])
        bounds = "0 0 256 125"
    return (f'<svg viewBox="{bounds}" fill="none" stroke="#26473c" stroke-width="1.8" '
            f'stroke-linecap="round" stroke-linejoin="round" aria-hidden="true" '
            f'focusable="false">{body}</svg>')
