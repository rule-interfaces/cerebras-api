# cerebras-api

Use this package when a program calls the API of [Cerebras Inference](https://inference-docs.cerebras.ai): chat completions, completions and models.

Class: composition.

Independent: not made by, endorsed by or affiliated with Cerebras Systems.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

The API description `Tests/Fixtures/openapi.yml` keeps its vendor's licence, Apache 2.0 (`Tests/Fixtures/LICENSE-APACHE`, with `Tests/Fixtures/NOTICE.md`). Our AGPL and commercial licence cover only what we add.

## Install

- `.package(url: "https://github.com/rule-interfaces/cerebras-api", branch: "main")`
- `.product(name: "Cerebras", package: "cerebras-api")`
- `.product(name: "Cerebras HTTP Client", package: "cerebras-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Cerebras Test Support", package: "cerebras-api")`

## Use

```swift
let cerebras = Cerebras.API(over: try Cerebras.client(token: token, over: client))
let reply = try await cerebras.v1.chat.completions.create(.init(), request)
for try await chunk in try await cerebras.v1.chat.completions.createStream(.init(), request) { … }
```

Each message carries its `role` by itself: the description fixes it, so it is no argument.

The streamed calls end at `[DONE]`; a stream cut before it throws `Cerebras.Failure.unreachable`, and an error sent in the stream throws the refusal.

## Source

The contracts in `Sources/Cerebras/Generated` and the types in `Sources/Cerebras Types/Generated` are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from Cerebras's own description, `openapi.yml` of [cerebras-cloud-sdk-python](https://github.com/cerebras/cerebras-cloud-sdk-python/blob/324dd2d264f6243c097490430974b0e8029646a7/openapi.yml) at commit `324dd2d`, fetched on 25 December 2026, licence Apache 2.0. The copy is `Tests/Fixtures/openapi.yml`. To write them again:

```
swift run --traits Generator "Cerebras Generator" generate --description Tests/Fixtures/openapi.yml
```

## Traits

- `HTTPClient`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27
