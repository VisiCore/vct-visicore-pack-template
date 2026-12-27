# VisiCore - Example

> This is a template. Select **Use this template**, rename `example`
> everywhere, replace the text in each section, and delete this note. The
> rules behind it are in the [VisiCore Cribl pack skill][skill].
>
> - In `package.json`, list every `useCase` that applies: `reduction`,
>   `routing`, `filtering`, `enrichment`, or `aggregation`.
> - Put a heading or text between two tables. Cribl shows them joined otherwise.
> - Each new version becomes a GitHub release. To also upload it to Cribl's
>   Dispensary, set the repository variable `PUBLISH_TO_DISPENSARY` to `true`.
>   This also needs the variable `DISPENSARY_ENDPOINT` and the secret
>   `PACKS_API_TOKEN`, both from Cribl.

## About this Pack

Say what the Pack does, who it helps, and which product it collects from.

| Source | Collects |
| --- | --- |
| `vct_in_example` | New lines from `/var/log/example/*.log` |

## Deployment

The oldest Cribl version that works is `minLogStreamVersion` in `package.json`.

1. In Cribl, open **Processing > Packs** and add the Pack.
2. Open the Pack's **Sources** and turn on the ones you need.
3. Commit and deploy, then check the events in **Live Data**.

### Send the events to your Destination

1. In your Fleet, open **More > Data Routes** and select **Add Route**.
2. Set these fields, then drag the Route above the `default` Route:

   | Field | Value |
   | --- | --- |
   | Filter | `__srcPack=='vct-visicore-edge-example-io'` |
   | Pipeline | `passthru` |
   | Destination | Yours |

3. In the Destination, turn on a [persistent queue][queue] and set its **Mode** to
   **Always On**. It keeps the events while the Destination is down.

### Use your own datatype

Every Source sets a `datatype`, and the Pack's Routes use it. To use your own
name, change `vct_datatype_example` under **Knowledge > Variables**. The Route
follows.

### If you use Splunk

Splunk stores events in an `index` and labels them with a `sourcetype`. The
Pack leaves both out by default. To add them, set `vct_enable_splunk_fields` to
`true`. The `sourcetype` is then the same as the `datatype`. The index is
`main` by default; change it with `vct_index_example`.

## Sample events

Events are captured before any Pipeline. Only personal and machine details
are replaced with example values.

## Upgrades

See [Upgrade an Existing Pack][upgrade] in the Cribl docs.

## Release Notes

### Version 0.1.0 - 2026-12-21

- Initial release
- One line for each main function of the Pack

## Authors

- Your Name - <you@visicoretech.com>
- VisiCore Tech - <CriblPacks@VisiCoreTech.com>

## Contributing to the Pack

Open an issue or a pull request in the [Pack's repository][repository].

## License

This Pack uses the following license: [Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0).

[queue]: https://docs.cribl.io/edge/persistent-queues-destinations/
[repository]: https://github.com/VisiCore/vct-visicore-edge-example-io
[skill]: https://github.com/VisiCore/vct-cribl-pack-validator/tree/main/skills/visicore-cribl-packs
[upgrade]: https://docs.cribl.io/edge/packs/#upgrading
