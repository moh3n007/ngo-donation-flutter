/**
 * OpenAPI Generator emits a low Dart SDK floor; json_serializable in this project
 * requires ^3.8.0. Run after each `openapi-generator-cli generate`.
 */
const fs = require("fs");

const pubspecPath = "lib/generated/api_client/pubspec.yaml";
let text = fs.readFileSync(pubspecPath, "utf8");
const patched = text.replace(
  /sdk:\s*'>=3\.5\.0 <4\.0\.0'/,
  "sdk: ^3.8.0",
);
if (patched === text) {
  console.warn(
    "patch_generated_api_pubspec: expected SDK line not found; skip or update script.",
  );
} else {
  fs.writeFileSync(pubspecPath, patched);
}
