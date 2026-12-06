
import "../input/day2.txt" as input : Str

main! = |_args| {
  chars = Str.to_utf8(Str.trim(input))

  initialState : State
  initialState = {current_index: 0, step_count:0}

  finalState = chars.fold_try(initialState, State.step_to)
  echo!(Str.inspect(finalState))
  Ok({})
}

Char : U8
Index : U64

waypoints : List(Char)
waypoints = ['r', 'o', 'y', 'g', 'b', 'v']

State := {current_index: Index, step_count: U64}.{

    step_to : State, Char -> Try(State, [InvalidWaypoint(Char)])
    step_to = |state, waypoint| {
        var $return_value = Err(InvalidWaypoint(waypoint))

        for n in 1..=6 {
            new_index = (state.current_index + n) % 6
            if (waypoints.get(new_index) == Ok(waypoint)) {
                $return_value = Ok({current_index: new_index, step_count:state.step_count + n})
                break
            }
        }

        $return_value
    }
}
