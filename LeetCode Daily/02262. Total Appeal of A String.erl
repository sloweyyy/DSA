-spec appeal_sum(unicode:unicode_binary()) -> integer().
appeal_sum(S) ->
    appeal(S, 0, #{}, 0, 0).

appeal(<<>>, _, _, _, Total) ->
    Total;
appeal(<<Char, Rest/binary>>, Index, Last, Ending, Total) ->
    Next = Ending + Index - maps:get(Char, Last, -1),
    appeal(Rest, Index + 1, maps:put(Char, Index, Last), Next, Total + Next).
