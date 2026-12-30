class Solution:
    def isValidSudoku(self, board: List[List[str]]) -> bool:
        for i in range(len(board)):
            for j in range(len(board)):
                if board[i][j] != ".":
                    if not self.isValid(board[i][j], board, i, j):
                        return False
        return True

    def isValid(self, num: str, board: List[List[str]], row: int, col: int) -> bool:
        for i in range(9):
            if i != col and board[row][i] == num:
                return False

            if i != row and board[i][col] == num:
                return False

            if (3 * (row // 3) + i//3 != row or
                3 * (col // 3) + i%3 != col) and board[3 * (row // 3) + i//3][3 * (col // 3) + i%3] == num:
                return False

        return True