class Solution {
    function findFarmland($land) {
        $rows = count($land);
        $cols = count($land[0]);
        $answer = [];
        for ($row = 0; $row < $rows; $row++) {
            for ($col = 0; $col < $cols; $col++) {
                if ($land[$row][$col] === 0 ||
                    ($row > 0 && $land[$row - 1][$col] === 1) ||
                    ($col > 0 && $land[$row][$col - 1] === 1)) {
                    continue;
                }
                $bottom = $row;
                while ($bottom + 1 < $rows && $land[$bottom + 1][$col] === 1) {
                    $bottom++;
                }
                $right = $col;
                while ($right + 1 < $cols && $land[$row][$right + 1] === 1) {
                    $right++;
                }
                $answer[] = [$row, $col, $bottom, $right];
            }
        }
        return $answer;
    }
}
