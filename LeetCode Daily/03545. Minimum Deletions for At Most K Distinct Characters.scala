object Solution {
  def minDeletion(s: String, k: Int): Int = {
    val frequencies = Array.fill(26)(0);
    s.foreach { c =>
      frequencies(c - 'a') += 1
    };
    frequencies.sorted.take(26 - k).sum
  }
}
