class Solution:
    def isPrefixString(self, s, words):
        position = 0
        for word in words:
            if not s.startswith(word, position):
                return False
            position += len(word)
            if position == len(s):
                return True
        return False
