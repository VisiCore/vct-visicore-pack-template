# VisiCore - Example

> This is a template. Select **Use this template**, rename `example`
> everywhere, replace the text in each section, and delete this note. The
> rules behind it are in the [VisiCore Cribl pack skill][skill].
>
> - Set up your Sources and Collectors by the [norms in Cribl's own
>   packs][norms].
> - Write for a Cribl admin: only what is special about this pack.
> - In a long Pipeline, put related Functions in groups. Start each group with a
>   Comment.
> - In `package.json`, list every `useCase` that applies: `reduction`,
>   `routing`, `filtering`, `enrichment`, or `aggregation`.
> - Write every email address as `First Last <first.last@example.com>`. The
>   `author` in `package.json` is `First Last - VisiCore Tech`, without one.
> - Put a heading or text between two tables. Cribl shows them joined otherwise.
> - From 1.0.0 on, list under Upgrades the Source fields that a release adds,
>   changes, or removes, and what to change in each clone.
> - `.github/workflows/test.yml` tests every sample event. If your Sources run on
>   macOS, set `macs` there to test them too, for example
>   `'["macos-26", "macos-15"]'`. Show the result here with the workflow's
>   [status badge][badge].
> - Each new version becomes a GitHub release. To also upload it to Cribl's
>   Dispensary, set the repository variable `PUBLISH_TO_DISPENSARY` to `true`.
>   This also needs the variable `DISPENSARY_ENDPOINT` and the secret
>   `PACKS_API_TOKEN`, both from Cribl.

## About this Pack

Say what the pack does, who it helps, and which product it collects from.

| Source | Collects |
| --- | --- |
| `_vct_in_example` | New lines from `/var/log/example/*.log` |

## Deployment

1. Clone each Source you need. Name the clone without the leading `_`.
2. Turn on the clone. Leave the original off and unchanged.
3. Route the events to your Destination by `datatype` or by `__packsource`,
   which is `vct-visicore-edge-example-io.example`.

These variables are optional:

| Variable | Default | Used for |
| --- | --- | --- |
| `vct_datatype_example` | `example:logs` | The `datatype`, which the pack's Route follows |
| `vct_enable_ocsf_fields` | `false` | Adds OCSF fields |
| `vct_enable_splunk_fields` | `false` | Adds `index`, and a `sourcetype` that equals the `datatype` |
| `vct_index_example` | `main` | The Splunk index |

## Sample events

Events are captured before any Pipeline. Only personal and machine details
are replaced with example values.

## Upgrades

See [Upgrade an Existing Pack][upgrade] in the Cribl docs.

An upgrade updates the originals, but not your clones. After each upgrade,
compare your clones with the originals.

## Release Notes

### Version 0.1.0 - 2026-12-21

- Initial release
- One line for each main function of the pack

## Authors

- First Last <first.last@example.com>
- VisiCore Tech <CriblPacks@VisiCoreTech.com>

## Contributing to the Pack

Open an issue or a pull request in the [pack's repository][repository].

## License

This pack uses the following license: [Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0).

[badge]: https://docs.github.com/en/actions/how-tos/monitor-workflows/add-a-status-badge
[norms]: https://github.com/VisiCore/vct-cribl-pack-validator/blob/main/skills/cribl/references/pack-norms.md
[repository]: https://github.com/VisiCore/vct-visicore-edge-example-io
[skill]: https://github.com/VisiCore/vct-cribl-pack-validator/tree/main/skills/visicore-cribl-packs
[upgrade]: https://docs.cribl.io/edge/packs/#upgrading
