class Solution:
    def isAnagram(self, s: str, t: str) -> bool:
        if len(s) != len(t):
            return False

        freq_list = {}

        for char in s:
            freq_list[char] = freq_list.get(char, 0) + 1

        for char in t:
            freq_list[char] = freq_list.get(char, 0) - 1

            if freq_list[char] < 0:
                return False

        return True

