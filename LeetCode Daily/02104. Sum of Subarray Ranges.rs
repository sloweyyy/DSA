impl Solution {
    pub fn sub_array_ranges(nums: Vec<i32>) -> i64 {
        let n = nums.len();
        let mut minima: Vec<usize> = Vec::new();
        let mut maxima: Vec<usize> = Vec::new();
        let mut answer = 0i64;

        for right in 0..=n {
            while let Some(&index) = minima.last() {
                if right < n && nums[index] < nums[right] {
                    break;
                }
                minima.pop();
                let left_count = minima.last().map_or(index + 1, |&left| index - left);
                answer -= nums[index] as i64 * left_count as i64 * (right - index) as i64;
            }
            while let Some(&index) = maxima.last() {
                if right < n && nums[index] > nums[right] {
                    break;
                }
                maxima.pop();
                let left_count = maxima.last().map_or(index + 1, |&left| index - left);
                answer += nums[index] as i64 * left_count as i64 * (right - index) as i64;
            }
            if right < n {
                minima.push(right);
                maxima.push(right);
            }
        }

        answer
    }
}
