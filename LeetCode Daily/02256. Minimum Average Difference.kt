class Solution {
    fun minimumAverageDifference(nums: IntArray): Int {
        var total = 0L;
        for (value in nums) {
            total += value.toLong();
        };
        var prefix = 0L;
        var bestDifference = Long.MAX_VALUE;
        var answer = 0;
        for (i in nums.indices) {
            prefix += nums[i].toLong();
            val leftAverage = prefix / (i + 1);
            val rightAverage = if (i == nums.lastIndex) 0L else (total - prefix) / (nums.size - i - 1);
            val difference = kotlin.math.abs(leftAverage - rightAverage);
            if (difference < bestDifference) {
                bestDifference = difference;
                answer = i;
            };
        };
        return answer;
    }
}
