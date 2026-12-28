import "./pkg-embed.mjs";
import variant from "./wasm-shim.mjs";
globalThis.__cmdVariant = variant;
await import("./dist/cli.mjs");
