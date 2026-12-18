public class Solution {
    public long MinimumCost(int[] nums, int[] cost, int k) {
        int n = nums.Length;
        long[] prefix = new long[n + 1];
        long[] suffix = new long[n + 1];
        long[] dp = new long[n + 1];
        for (int i = 0; i < n; i++) {
            prefix[i + 1] = prefix[i] + nums[i];
        }
        for (int i = n - 1; i >= 0; i--) {
            suffix[i] = suffix[i + 1] + cost[i];
        }
        for (int i = n - 1; i >= 0; i--) {
            long best = long.MaxValue;
            for (int j = i; j < n; j++) {
                long candidate = prefix[j + 1] * (suffix[i] - suffix[j + 1])
                    + (long)k * suffix[i] + dp[j + 1];
                if (candidate < best) best = candidate;
            }
            dp[i] = best;
        }
        return dp[0];
    }
}
