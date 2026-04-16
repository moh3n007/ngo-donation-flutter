/**
 * OpenAPI Generator emits a low Dart SDK floor. json_serializable output uses
 * language features that must match the package SDK (see ngo_donation_api).
 * Run after each `openapi-generator-cli generate`.
 */
const fs = require("fs");

const pubspecPath = "lib/generated/api_client/pubspec.yaml";
let text = fs.readFileSync(pubspecPath, "utf8");
let patched = text.replace(
  /sdk:\s*'>=3\.5\.0 <4\.0\.0'/,
  "sdk: ^3.10.0",
);
patched = patched.replace(/^  sdk: \^3\.8\.0$/m, "  sdk: ^3.10.0");
if (patched === text) {
  console.warn(
    "patch_generated_api_pubspec: expected SDK line not found; skip or update script.",
  );
} else {
  fs.writeFileSync(pubspecPath, patched);
}
