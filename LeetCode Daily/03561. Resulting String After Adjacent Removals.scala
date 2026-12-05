object Solution {
  def resultingString(s: String): String = {
    val stack = new Array[Char](s.length);
    var size = 0;
    var i = 0;
    while (i < s.length) {
      val current = s.charAt(i);
      val difference = if (size > 0) math.abs(stack(size - 1).toInt - current.toInt) else 0;
      if (size > 0 && (difference == 1 || difference == 25)) {
        size -= 1
      } else {
        stack(size) = current;
        size += 1
      };
      i += 1
    };
    new String(stack, 0, size)
  }
}
