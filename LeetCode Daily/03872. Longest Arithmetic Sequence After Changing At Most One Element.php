class Solution {
    function longestArithmetic($nums) {
        $n = count($nums);
        $left = array_fill(0, $n, 1);
        $right = array_fill(0, $n, 1);
        for ($i = 1; $i < $n; $i++) {
            $left[$i] = $i > 1 && $nums[$i] - $nums[$i - 1] == $nums[$i - 1] - $nums[$i - 2]
                ? $left[$i - 1] + 1 : 2;
        }
        for ($i = $n - 2; $i >= 0; $i--) {
            $right[$i] = $i + 2 < $n && $nums[$i + 1] - $nums[$i] == $nums[$i + 2] - $nums[$i + 1]
                ? $right[$i + 1] + 1 : 2;
        }
        $best = min($n, max($left) + 1);
        for ($i = 1; $i + 1 < $n; $i++) {
            $gap = $nums[$i + 1] - $nums[$i - 1];
            if ($gap % 2 != 0) continue;
            $diff = intdiv($gap, 2);
            $before = $i > 1 && $nums[$i - 1] - $nums[$i - 2] == $diff ? $left[$i - 1] : 1;
            $after = $i + 2 < $n && $nums[$i + 2] - $nums[$i + 1] == $diff ? $right[$i + 1] : 1;
            $best = max($best, $before + $after + 1);
        }
        return $best;
    }
}
