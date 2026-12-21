defmodule Solution do
  @spec possibly_equals(String.t(), String.t()) :: boolean()
  def possibly_equals(s1, s2) do
    {answer, _seen} = search(s1, s2, 0, MapSet.new())
    answer
  end

  defp search("", "", 0, seen), do: {true, seen}

  defp search(a, b, delta, seen) do
    key = {a, b, delta}

    if MapSet.member?(seen, key) do
      {false, seen}
    else
      seen = MapSet.put(seen, key)

      left =
        if delta <= 0 do
          for {rest, count} <- lengths(a, 0), do: {rest, b, delta + count}
        else
          []
        end

      right =
        if delta >= 0 do
          for {rest, count} <- lengths(b, 0), do: {a, rest, delta - count}
        else
          []
        end

      letters =
        case {a, b, delta} do
          {<<x, ar::binary>>, <<y, br::binary>>, 0} when x in ?a..?z and x == y ->
            [{ar, br, 0}]

          {_, <<y, br::binary>>, d} when d > 0 and y in ?a..?z ->
            [{a, br, d - 1}]

          {<<x, ar::binary>>, _, d} when d < 0 and x in ?a..?z ->
            [{ar, b, d + 1}]

          _ ->
            []
        end

      Enum.reduce_while(left ++ right ++ letters, {false, seen}, fn {na, nb, nd}, {false, memo} ->
        case search(na, nb, nd, memo) do
          {true, memo} -> {:halt, {true, memo}}
          {false, memo} -> {:cont, {false, memo}}
        end
      end)
    end
  end

  defp lengths(<<digit, rest::binary>>, value) when digit in ?1..?9 do
    count = value * 10 + digit - ?0
    [{rest, count} | lengths(rest, count)]
  end

  defp lengths(_, _), do: []
end
