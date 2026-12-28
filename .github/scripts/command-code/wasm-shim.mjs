import wasmUrl from "@jitl/quickjs-wasmfile-release-sync/wasm" with { type: "file" };
import { newVariant } from "quickjs-emscripten-core";
import baseVariant from "@jitl/quickjs-wasmfile-release-sync";

// Under bun --compile the emscripten loader resolves its .wasm next to a
// virtual $bunfs import.meta.url; pin it to the bundled asset instead.
const variant = newVariant(baseVariant, { wasmLocation: wasmUrl });

export default variant;
