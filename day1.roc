
import "input/day1.txt" as input : Str

names = ["Arthur", "Leo"]

main! = |_args| {
  echo!(input)
  result = format(input)
  |> Try.map_ok(countElements)
  |> Try.map_ok(Dict.to_list)
  |> Try.map_ok(|x| List.sort_by_reversed(x, |t| t.1))
  |> Try.map_ok(|x| List.take_first(x, 3))
  |> Try.map_ok(|x| x.map(fst))
  |> Try.map_ok(|x| x.fold(1, U32.times))
  echo!(Str.inspect(result))
  Ok({})
}

fst : (a,b) -> a
fst = |t| t.0

format : Str -> Try(List(U32), [U32.BadNumStr])
format = |s| {
  Str.split_on(s, "\n")
      |> List.drop_if(Str.is_empty)
      |> List.map_try(U32.from_str)
}

countElements : List(k) -> Dict(k, U8)
  where [k.is_eq : k, k -> Bool, k.to_hash : k, Hasher -> Hasher]
countElements = |list| {
    countElementsAux(list, Dict.empty())
}

countElementsAux : List(k), Dict(k, U8) -> Dict(k, U8)
  where [k.is_eq : k, k -> Bool, k.to_hash : k, Hasher -> Hasher]
countElementsAux = |list dict| {
    match list {
        [] => dict
        [head, .. as tail] => countElementsAux(tail, upsert(head, dict))
    }
}

upsert : k, Dict(k, U8) -> Dict(k, U8)
  where [k.is_eq : k, k -> Bool, k.to_hash : k, Hasher -> Hasher]
upsert = |key dict| {
    Dict.update(dict, key, |try| {
        match try {
            Ok(value) => Ok(value + 1)
            Err(_) => Ok(1)
        }
    })
}
