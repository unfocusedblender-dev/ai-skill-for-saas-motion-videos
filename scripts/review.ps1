param(
 [Parameter(Mandatory)][string]$Video,
 [Parameter(Mandatory)][string]$OutDir,
 [string]$FFmpeg="ffmpeg",
 [string]$FFprobe="ffprobe"
)
$ErrorActionPreference="Stop"
$inputPath=(Resolve-Path -LiteralPath $Video).Path
if(Test-Path -LiteralPath $OutDir){
 if(Get-ChildItem -LiteralPath $OutDir -Force){throw "Choose an empty review directory."}
}else{New-Item -ItemType Directory -Path $OutDir | Out-Null}
$target=(Resolve-Path -LiteralPath $OutDir).Path
$metadata=& $FFprobe -v error -show_streams -show_format -of json $inputPath
if($LASTEXITCODE){throw "Could not probe video"}
$metadata | Set-Content (Join-Path $target 'streams.json') -Encoding utf8
$info=$metadata | ConvertFrom-Json
if(-not ($info.streams | Where-Object codec_type -eq video)){throw "No video stream"}
$log=Join-Path $target 'decode.log'
$opts=@('-nostats','-hide_banner','-xerror','-n','-i',$inputPath,'-map','0:v:0','-vf','blackdetect=d=0.15,fps=4,scale=256:144:force_original_aspect_ratio=decrease,pad=256:144:(ow-iw)/2:(oh-ih)/2,tile=5x4','-q:v','2',(Join-Path $target 'sheet-%03d.jpg'))
if($info.streams | Where-Object codec_type -eq audio){$opts+=@('-map','0:a:0','-af','ebur128=peak=true:framelog=verbose','-f','null','-')}
& $FFmpeg @opts 2> $log
if($LASTEXITCODE){throw "Decode failed. Inspect $log"}
$shots=Get-ChildItem -LiteralPath $target -Filter 'sheet-*.jpg'
if(!$shots){throw "No review sheets produced"}
$shots|ForEach-Object { [pscustomobject]@{Sheet=$_.Name;StartSeconds=([int]$_.BaseName.Substring(6)-1)*5;IntervalSeconds=0.25} }|Export-Csv (Join-Path $target 'index.csv') -NoTypeInformation
"Decoded $($info.format.duration) seconds. $($shots.Count) sheets, read across then down."
