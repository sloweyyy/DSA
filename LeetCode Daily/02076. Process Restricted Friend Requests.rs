impl Solution {
    pub fn friend_requests(
        n: i32,
        restrictions: Vec<Vec<i32>>,
        requests: Vec<Vec<i32>>,
    ) -> Vec<bool> {
        fn find(parent: &mut [usize], mut x: usize) -> usize {
            while parent[x] != x {
                parent[x] = parent[parent[x]];
                x = parent[x];
            }
            x
        }
        let mut parent: Vec<usize> = (0..n as usize).collect();
        let mut size = vec![1; n as usize];
        let mut answer = Vec::new();
        for request in requests {
            let mut a = find(&mut parent, request[0] as usize);
            let mut b = find(&mut parent, request[1] as usize);
            let mut allowed = true;
            if a != b {
                for pair in &restrictions {
                    let x = find(&mut parent, pair[0] as usize);
                    let y = find(&mut parent, pair[1] as usize);
                    if (x == a && y == b) || (x == b && y == a) {
                        allowed = false;
                        break;
                    }
                }
                if allowed {
                    if size[a] < size[b] {
                        std::mem::swap(&mut a, &mut b);
                    }
                    parent[b] = a;
                    size[a] += size[b];
                }
            }
            answer.push(allowed);
        }
        answer
    }
}
