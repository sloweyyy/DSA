class Solution {
    public int secondHighest(String s) {
        int largest = -1, second = -1;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c < '0' || c > '9') {
                continue;
            }
            int digit = c - '0';
            if (digit > largest) {
                second = largest;
                largest = digit;
            } else if (digit < largest && digit > second) {
                second = digit;
            }
        }
        return second;
    }
}
