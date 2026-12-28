# Prints one table row. Only the pack's Pipeline adds an index, so an index proves that it ran.
map(select((.cribl_pipe | index($pipeline)) and .index and .sourcetype == .datatype | not)) as $wrong
| if . == [] then "Failed: no events"
  elif $wrong != [] then "Failed: \($wrong[0] | {cribl_pipe, index, sourcetype, datatype})"
  else "Passed" end as $result
| "| `\($name)` | \($pipeline) | \(length) | \($result) |"
