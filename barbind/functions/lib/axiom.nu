
export const bindingSeparator = ':';
export const modifierDelimiter = '&';

export def parseBinding [
    modMap: record,
    specialKeyMap: record,
    escapeMap: record,
]: string -> record<key: string, modifiers: list<string>, isSpecialKey: bool> {
    let split = $in
    | split column -n 2 $bindingSeparator key modifiers
    | first;
    let key = $split.key;
    let modifiers = $split.modifiers?
    | if ($in | is-not-empty) {
        split row $modifierDelimiter
    } else {
        []
    }
    | each {|rawMod|
        $modMap | get $rawMod -o | default $rawMod
    };
    let specialKey = $specialKeyMap | get $key -o;
    let isSpecialKey = specialKey != null;
    let key = $specialKey | default $key;
    let key = $escapeMap
    | transpose target sequence
    | reduce -f $key {|keyStr, escape|
        $keyStr | str replace $escape.target $"($escape.sequence)($escape.target)" --all
    };
    { key: $key, modifiers: $modifiers, isSpecialKey: $isSpecialKey }
}

export def expressBinding []: record<key: string, modifiers: list<string>> -> string {
    let binding = $in;
    $binding.key
    | append (
        $binding.modifiers | if ($in | is-not-empty) {
            $"($bindingSeparator)($in | str join $modifierDelimiter)"
        } else { '' }
    )
    | str join
}

export def applyShift []: record<key: string, modifiers: list<string>> -> record<key: string, modifiers: list<string>> {
    let capture = $in;
    if ('shift' not-in $capture.modifiers) {
        return capture;
    }
}