
import "../input/day1.txt" as input_text : Str
import shared/Input

names = ["Arthur", "Leo"]

main! = |_args| {

  input : Input
  input = {data: input_text}

  result = input.try_lines_as(U32.from_str)
    |> Try.map_ok(|x| countElements(x)
        |> Dict.to_list
        |> List.sort_by(snd)
        |> List.take_first(3)
        |> List.map(fst)
        |> List.fold(1, U32.times)
        )
  echo!(Str.inspect(result))
  Ok({})
}

fst : (a,b) -> a
fst = |t| t.0

snd : (a,b) -> b
snd = |t| t.1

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
