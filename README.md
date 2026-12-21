# VisiCore - Example

> This is a template. Select **Use this template**, rename `example`
> everywhere, replace the text in each section, and delete this note. The
> rules behind it are in the [VisiCore Cribl pack skill][skill].

## About this Pack

Say what the Pack does, who it helps, and which product it collects from.

| Source | Collects |
| --- | --- |
| `vct_in_example` | New lines from `/var/log/example/*.log` |

## Deployment

1. In Cribl, open **Processing > Packs** and add the Pack.
2. Open the Pack's **Sources** and turn on the ones you need.
3. Optional: change the index under **Knowledge > Variables**.
4. Commit and deploy, then check the events in **Live Data**.

Every Source sets `datatype`. Each Route and Pipeline is named `vct_` plus the
`datatype` it handles. The Pipeline sets:

- `index`: the `vct_index_example` variable, `main` by default.
- `sourcetype`: kept if it is already set, otherwise copied from `datatype`.

## Sample events

Events are captured before any Pipeline. Only personal and machine details
are replaced with example values.

## Upgrades

Export your copy before you upgrade, and note your changes.

## Release Notes

### Version 0.1.0 - 2026-12-21

- Initial release

## Contributing to the Pack

Open an issue or a pull request in this repository.

## License

This Pack uses the following license: [Apache 2.0](LICENSE).

[skill]: https://github.com/VisiCore/vct-cribl-pack-validator/tree/main/skills/visicore-cribl-packs
