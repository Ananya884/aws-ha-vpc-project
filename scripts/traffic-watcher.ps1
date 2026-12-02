# Sends a request every second and prints which instance answered
$url = "http://<ALB-DNS-NAME>"
while ($true) {
  try {
    $r = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 2
    $id = [regex]::Match($r.Content, 'i-[0-9a-f]+').Value
    "{0}  {1}  {2}" -f (Get-Date -Format HH:mm:ss), $r.StatusCode, $id
  } catch { "{0}  ERROR" -f (Get-Date -Format HH:mm:ss) }
  Start-Sleep -Seconds 1
}
