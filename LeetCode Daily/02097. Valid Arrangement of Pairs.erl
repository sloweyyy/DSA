-spec valid_arrangement(Pairs :: [[integer()]]) -> [[integer()]].
valid_arrangement(Pairs) ->
    {Graph, Balance} = lists:foldl(
        fun([From, To], {G, D}) ->
            G1 = maps:update_with(From, fun(Edges) -> [To | Edges] end, [To], G),
            D1 = maps:update_with(From, fun(Value) -> Value + 1 end, 1, D),
            D2 = maps:update_with(To, fun(Value) -> Value - 1 end, -1, D1),
            {G1, D2}
        end,
        {#{}, #{}},
        Pairs
    ),
    [[First, _] | _] = Pairs,
    Start = maps:fold(
        fun(Node, Degree, Candidate) ->
            case Degree of
                1 -> Node;
                _ -> Candidate
            end
        end,
        First,
        Balance
    ),
    Route = walk([Start], Graph, []),
    pair_up(Route, []).

walk([], _Graph, Route) ->
    Route;
walk([Node | Rest] = Stack, Graph, Route) ->
    case maps:get(Node, Graph, []) of
        [Next | Edges] ->
            walk([Next | Stack], maps:put(Node, Edges, Graph), Route);
        [] ->
            walk(Rest, Graph, [Node | Route])
    end.

pair_up([From, To | Rest], Acc) ->
    pair_up([To | Rest], [[From, To] | Acc]);
pair_up([_], Acc) ->
    lists:reverse(Acc).
