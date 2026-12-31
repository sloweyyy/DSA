class Solution {
    func findCenter(_ edges: [[Int]]) -> Int {
        let first = edges[0]
        let second = edges[1]
        return first[0] == second[0] || first[0] == second[1] ? first[0] : first[1]
    }
}
