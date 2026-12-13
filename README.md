# Prokrust connector protocol

[ConnectorService](proto/prokrust/connector/v1/connector.proto) defines the
runtime API that providers implement. [TableProfileService](proto/prokrust/profile/v1/profile.proto)
defines the Web API for profiling tables. Each RPC includes request and response examples.

The Rust crate `prokrust-connector-proto` reexports both services and their
messages, and provides helpers for canonical ProtoJSON artifacts and caller
identities. Cargo fetches the generated bindings from the public
[Buf Schema Registry](https://buf.build/prokrust/connector).

## Development

Install Buf 1.76.0, Python 3.11 or later and the Rust toolchain specified in
[rust-toolchain.toml](rust-toolchain.toml). Run all checks from the repository root.

```sh
sh scripts/check.sh
```

The reference check compares the local schema and comments with the Buf commit
pinned in [Cargo.toml](Cargo.toml). It also checks the generated dependency
versions, RPC examples and enum metadata. After updating the schema and binding
pins, run `python3 scripts/check-reference.py --update` to refresh the metadata.

## License

[Apache License 2.0](LICENSE)

## Publishing

This repository owns the schemas. SDK and Web API releases can adopt a
protocol revision independently. For a schema change, push the reviewed
schema to Buf's main label, then pin its full commit and both generated
Rust dependency versions in Cargo.toml. Refresh Cargo.lock and run the
reference check before merging.

For a release, tag the merged commit with the crate version prefixed by
`v`. The protected tag workflow compares the Git sources with the pinned
Buf commit and publishes the same label on that commit. A Rust-only change
can share a Buf commit with an earlier release. Existing version labels
cannot be reassigned by the workflow.
