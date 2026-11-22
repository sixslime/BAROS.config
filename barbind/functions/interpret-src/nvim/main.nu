#!/env nu

const selfDir = (path self | path expand | path dirname);
use ($selfDir | path join '.../lib/axiom.nu') [
    parseBinding
];

def main [capture: string] {
    print -n ($capture | transform);
}

const modMap = {
    shift: 'S',
    control: 'C',
    meta: 'D',
    # alt/altgr A/M are read as the same in nvim.
    alt: 'A',
    altgr: 'M',
};

let specialKeyMap = [
    'space',
    'enter',
    'tab',
    'esc',
    'up',
    'down',
    'left',
    'right',
    'insert',
]
| append (1..12 | each { $"f($in)" })
| each { { $in: ($in | str capitalize) } }
| into record
| merge {
    backspace: 'BS',
    delete: 'Del',
    '<': 'lt',
    '\': 'Bslash',
    '|': 'Bar',
};

# because keys will be quoted in lua, need to escape '\' and '"'
const escapeMap = {
    '\': '\'
    '"': '\'
}

def transform []: string -> string {
    let binding = $in | parseBinding $modMap $specialKeyMap $escapeMap;
    $binding.modifiers
    | append $binding.key
    | str join '-'
    | if ($binding.modifiers | is-not-empty) or $binding.isSpecialKey {
        $"<($in)>"
    } else {
        $in
    }
}