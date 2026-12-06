
Input := {data : Str}.{

    lines : Input -> List(Str)
    lines = |i| {
        Str.split_on(i.data, "\n")
            |> List.drop_if(Str.is_empty)
    }

    lines_as : Input, (Str -> a) -> List(a)
    lines_as = |i, f| {
        List.map(i.lines(), f)
    }

    try_lines_as : Input, (Str -> Try(a, bad)) -> Try(List(a), bad)
    try_lines_as = |i, f| {
        List.map_try(i.lines(), f)
    }
}
