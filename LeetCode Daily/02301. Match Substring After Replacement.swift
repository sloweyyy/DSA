class Solution {
    func matchReplacement(_ s: String, _ sub: String, _ mappings: [[Character]]) -> Bool {
        let text = Array(s.utf8)
        let pattern = Array(sub.utf8)
        guard pattern.count <= text.count else { return false }
        var allowed = [Bool](repeating: false, count: 128 * 128)
        for pair in mappings {
            let from = Int(pair[0].asciiValue!)
            let to = Int(pair[1].asciiValue!)
            allowed[from * 128 + to] = true
        }
        for start in 0...(text.count - pattern.count) {
            var offset = 0
            while offset < pattern.count {
                let from = pattern[offset]
                let to = text[start + offset]
                if from != to && !allowed[Int(from) * 128 + Int(to)] {
                    break
                }
                offset += 1
            }
            if offset == pattern.count {
                return true
            }
        }
        return false
    }
}
