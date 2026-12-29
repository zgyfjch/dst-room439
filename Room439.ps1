$ErrorActionPreference='Stop'
$root=Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'Klei\DoNotStarveTogether'
$dest="$root\Room439Transfer"
$name='dontstarve_dedicated_server_nullrenderer_x64'
$flag="$dest\stop.request"
$utf=New-Object System.Text.UTF8Encoding($false)
function WriteText($path,$value){[IO.File]::WriteAllText($path,$value,$utf)}
if($args -contains 'stop'){
 if(Test-Path "$dest\running.txt"){WriteText $flag 'stop'; Write-Host '已请求保存并停服，请等待开服窗口确认。'}else{Write-Host '未找到正在运行的脚本。'}
 return
}
function CheckIdle {
 if(Get-Process -Name $name -ErrorAction SilentlyContinue){throw '检测到饥荒服务器正在运行。请等玩家离开并正常退房后再开服。'}
}
CheckIdle
$base=(Get-ItemProperty HKCU:\Software\Valve\Steam).SteamPath
$libs=@($base)
foreach($line in Get-Content "$base\steamapps\libraryfolders.vdf" -Encoding UTF8){
 if($line -match '"path"\s+"([^"]+)"'){$libs+=$Matches[1].Replace('\\','\')}
}
foreach($lib in $libs){
 $steam="$lib\steamapps"
 $bin="$steam\common\Don't Starve Together\bin64"
 if(Test-Path "$bin\$name.exe"){break}
}
if(!(Test-Path "$bin\$name.exe")){throw '请先用 Steam 安装并运行一次饥荒联机版。'}
foreach($id in '2078243581','375859599','378160973'){
 if(!(Test-Path "$steam\workshop\content\322330\$id\modinfo.lua")){throw "请先订阅并下载模组 https://steamcommunity.com/sharedfiles/filedetails/?id=$id"}
}
if(!(Test-Path $dest)){
 New-Item -Type Directory -Force $root | Out-Null
 $tmp="$dest-$(New-Guid)"
 Copy-Item "$PSScriptRoot\World" $tmp -Recurse -Force
 foreach($w in 'Master','Caves'){if(!(Test-Path "$tmp\$w\save\session")){throw '存档不完整'}}
 $secret=Read-Host '设置房间密码（6 到 20 位英文字母或数字，隐藏输入）' -AsSecureString
 $pw=([Net.NetworkCredential]::new('',$secret)).Password
 if($pw -cnotmatch '^[a-zA-Z0-9]{6,20}$'){throw '请重新启动并输入符合提示的密码'}
 $ini=[IO.File]::ReadAllText("$tmp\cluster.ini").Replace('__PASSWORD__',$pw).Replace('__KEY__',[guid]::NewGuid().ToString('N'))
 WriteText "$tmp\cluster.ini" $ini
 WriteText "$tmp\transfer439.marker" '439'
 Move-Item $tmp $dest
}
if(!(Test-Path "$dest\transfer439.marker")){throw '目标已有其他存档，已停止。'}
if(!(Test-Path "$dest\cluster_token.txt")){
 Write-Host '请从 https://accounts.klei.com/account/game/servers?game=DontStarveTogether 获取独立服务器令牌。不要发到聊天里。'
 $secret=Read-Host '在此粘贴令牌并回车（隐藏输入）' -AsSecureString
 $token=([Net.NetworkCredential]::new('',$secret)).Password.Trim()
 if(!$token){throw '没有输入令牌'}
 WriteText "$dest\cluster_token.txt" $token
 $token=$null
}
CheckIdle
if(Test-Path $flag){Remove-Item -LiteralPath $flag}
$servers=@()
try{
 foreach($shard in 'Master','Caves'){
  $p=New-Object Diagnostics.Process
  $p.StartInfo.FileName="$bin\$name.exe"
  $p.StartInfo.WorkingDirectory=$bin
  $p.StartInfo.Arguments='-console -cluster Room439Transfer -shard '+$shard+' -ugc_directory "'+$steam+'\workshop"'
  $p.StartInfo.UseShellExecute=$false
  $p.StartInfo.RedirectStandardInput=$true
  [void]$p.Start()
  $servers+=$p
 }
 WriteText "$dest\running.txt" "$PID"
 Write-Host '地面与洞穴启动中。请查看日志确认联网成功。保持本窗口打开，使用 Stop.cmd 保存退出。'
 while(!(Test-Path $flag)){
  Start-Sleep 2
  foreach($p in $servers){if($p.HasExited){throw '分片已退出，请检查 Room439Transfer 下的 server_log.txt。'}}
 }
}finally{
 foreach($p in $servers){if(!$p.HasExited){try{$p.StandardInput.WriteLine('c_shutdown(true)');$p.StandardInput.Flush()}catch{Write-Warning $_}}}
 foreach($p in $servers){if(!$p.WaitForExit(60000)){Write-Warning '仍在运行，请检查日志，勿强制结束。';$p.WaitForExit()}}
 Remove-Item -LiteralPath "$dest\running.txt" -ErrorAction SilentlyContinue
 Write-Host '服务端进程已退出。'
}





