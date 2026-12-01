#include <numeric>

class Solution {
public:
    int nthUglyNumber(int n, int a, int b, int c) {
        auto lcm = [](long long x, long long y) {
            return x / std::gcd(x, y) * y;
        };
        long long ab = lcm(a, b), ac = lcm(a, c), bc = lcm(b, c);
        long long abc = lcm(ab, c);
        long long low = 1, high = 2000000000LL;
        while (low < high) {
            long long mid = low + (high - low) / 2;
            long long count = mid / a + mid / b + mid / c
                            - mid / ab - mid / ac - mid / bc + mid / abc;
            if (count >= n) high = mid;
            else low = mid + 1;
        }
        return static_cast<int>(low);
    }
};
