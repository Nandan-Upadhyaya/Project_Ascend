class Solution:
    def longestConsecutive(self, nums: List[int]) -> int:
        seq_set = set(nums)
        longest = 0
        for num in seq_set:
            if num - 1 not in seq_set:
                cur = num
                length = 1
                while cur + 1 in seq_set:
                    cur += 1
                    length += 1
                longest = max(longest, length)
        return longest
