# cerebras-api

Use this package when a program calls the API of [Cerebras Inference](https://inference-docs.cerebras.ai): chat completions, completions and models.

Class: composition.

Independent: not made by, endorsed by or affiliated with Cerebras Systems.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/cerebras-api", branch: "main")`
- `.product(name: "Cerebras", package: "cerebras-api")`
- `.product(name: "Cerebras HTTP Client", package: "cerebras-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Cerebras Streaming", package: "cerebras-api")`, which needs `traits: ["Streaming"]`
- `.product(name: "Cerebras Test Support", package: "cerebras-api")`

## Use

```swift
let cerebras = Cerebras.API(over: try Cerebras.client(token: token, over: client))
let reply = try await cerebras.v1.chat.completions.create(.init(), request)
let chunks = try await request.streamed(over: try Cerebras.client(token: token, over: client))
for try await chunk in chunks { … }
```

Give each message its `role`: the description fixes it but does not require it, so the package does not fill it in.

## Source

The contracts and types in `Sources/Cerebras/Generated` are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from Cerebras's own description, `openapi.yml` of [cerebras-cloud-sdk-python](https://github.com/cerebras/cerebras-cloud-sdk-python/blob/324dd2d264f6243c097490430974b0e8029646a7/openapi.yml) at commit `324dd2d`, fetched on 25 December 2026, licence Apache 2.0. The copy is `Tests/Fixtures/openapi.yml`. To write them again:

```
swift run --traits Generator "Cerebras Generator" generate --description Tests/Fixtures/openapi.yml
```

## Traits

- `HTTPClient`
- `Streaming`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27
