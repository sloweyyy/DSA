class Solution {
    function kthDistinct($arr, $k) {
        $counts = array_count_values($arr);
        foreach ($arr as $word) {
            if ($counts[$word] === 1 && --$k === 0) {
                return $word;
            }
        }
        return "";
    }
}
