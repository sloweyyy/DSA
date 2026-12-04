#include <string>

class Solution {
public:
    int firstMatchingIndex(std::string s) {
        int n = static_cast<int>(s.size());
        for (int i = 0; i <= (n - 1) / 2; ++i) {
            if (s[i] == s[n - 1 - i]) {
                return i;
            }
        }
        return -1;
    }
};
