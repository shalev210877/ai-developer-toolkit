$source = "C:/claudepro2/nexusforge/scripts"
$dest = "C:/claudepro2/nexusforge/assets/nexusforge-scripts.zip"
Compress-Archive -Path "$source/*" -DestinationPath $dest -Force