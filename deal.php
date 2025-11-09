<?php
// UTF-8, LF line endings
header('Content-Type: text/plain; charset=utf-8');

// Read parameter n (from GET or POST)
$n = $_GET['n'] ?? $_POST['n'] ?? null;

// Validate input
if ($n === null || $n === '' || !is_numeric($n) || intval($n) <= 0) {
    echo "Input value does not exist or value is invalid";
    exit;
}

$n = intval($n);

// Build deck (52 cards)
$suits = ['S', 'H', 'D', 'C'];
$ranks = range(1, 13);
$deck = [];

foreach ($suits as $suit) {
    foreach ($ranks as $rank) {
        $deck[] = ['suit' => $suit, 'rank' => $rank];
    }
}

// Shuffle the deck randomly
shuffle($deck);

// Prepare players array
$players = array_fill(0, $n, []);

// Deal cards round-robin
$index = 0;
foreach ($deck as $card) {
    $players[$index][] = $card;
    $index = ($index + 1) % $n;
}

// Convert rank number to letter/symbol
function formatRank($r) {
    switch ($r) {
        case 1:  return 'A';
        case 10: return 'X';
        case 11: return 'J';
        case 12: return 'Q';
        case 13: return 'K';
        default: return strval($r);
    }
}

// Build output lines (no trailing LF)
$output = [];
foreach ($players as $cards) {
    $parts = [];
    foreach ($cards as $c) {
        $parts[] = $c['suit'] . '-' . formatRank($c['rank']);
    }
    $output[] = implode(',', $parts);
}

// Print output
echo implode("\n", $output);
