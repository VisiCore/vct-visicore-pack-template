# Prints each Source and the Pipelines of all Routes that name its datatype or __packsource.
.routes as $routes | .inputs | to_entries[]
| [.value.metadata[] | select(.name | IN("datatype", "__packsource")).value] as $labels
| [.key, ([$routes[] | select(.disabled != true and (.filter | contains($labels[]))).pipeline] | unique[])] | join(" ")
