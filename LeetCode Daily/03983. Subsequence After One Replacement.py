class Solution(object):
    def canMakeSubsequence(self, s, t):
        matched = 0
        changed = 0
        n = len(s)
        for char in t:
            if changed < n and s[changed] == char:
                changed += 1
            if matched < n:
                changed = max(changed, matched + 1)
                if s[matched] == char:
                    matched += 1
        return changed == n
