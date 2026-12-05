param(
    $sourcefile = 'example-input.txt'
)

$sourcePath = Join-Path $PSScriptRoot $sourcefile

echo "using $sourcePath"

$MAP = @{}
foreach ($line in [System.IO.File]::ReadLines($sourcePath)) {
    if([string]::IsNullOrWhiteSpace($line)) {continue}
    $id = [int]$line.Trim()
    if (-not $MAP.ContainsKey($id)) {$MAP[$id]=0}
    $MAP[$id]++
}
$MAP

# $SORTED_MAP = [ordered]@{}
$SORTED_MAP = @{}
foreach ($id in $MAP.Keys) {
    $count = $MAP[$id]
    if(-not $SORTED_MAP.ContainsKey($count)) {
        $SORTED_MAP[$count] = @()
    }
    $SORTED_MAP[$count] += $id
}
$SORTED_MAP

$cache = @()
:OuterLoop foreach ($count in ($SORTED_MAP.keys|Sort-Object -Descending)) {
    $FOUND = $SORTED_MAP[$count]
    # echo $($ids -join ', ')
    foreach ($num in $FOUND) {
        # echo "n: $num"
        $cache += $num
        if($cache.Length -eq 3) { break OuterLoop}
    }
}
$n1, $n2, $n3 = $cache
echo $($n1 * $n2 * $n3)