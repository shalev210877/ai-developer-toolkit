$source = "C:/claudepro2/nexusforge/prompts"
$dest = "C:/claudepro2/nexusforge/assets/nexusforge-prompts.zip"
Compress-Archive -Path "$source/*" -DestinationPath $dest -Force