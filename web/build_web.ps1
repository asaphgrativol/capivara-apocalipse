$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

$proj = 'C:\Users\samuel\.gemini\antigravity\scratch\capivara-apocalipse'
$sprDir = "$proj\assets\sprites"
$tplPath = "$proj\web\template.html"
$outPath = "$proj\web\CapivaraApocalipse.html"

$files = Get-ChildItem -Path $sprDir -Filter '*.png' | Sort-Object Name
$entries = New-Object System.Collections.Generic.List[string]

foreach ($f in $files) {
  $key = [System.IO.Path]::GetFileNameWithoutExtension($f.Name)
  $maxDim = 320
  if ($key -match '^(arma_|chave_|heart_|pao|pocao_|maca_fresca|melancia_fresca|icon_paw|cap_foot)') { $maxDim = 112 }
  elseif ($key -match '^(capivara_portrait|cap_arm_)') { $maxDim = 130 }
  elseif ($key -match '^(cap_head_)') { $maxDim = 160 }
  elseif ($key -match '^(cap_torso|prop_barril)') { $maxDim = 180 }
  elseif ($key -match '^(maca_podre|banana_podre|uva_podre|bau_|prop_arbusto|prop_pedras|prop_poste)') { $maxDim = 200 }
  elseif ($key -match '^(capivara|chefe_abacaxi)') { $maxDim = 250 }

  $src = [System.Drawing.Bitmap]::FromFile($f.FullName)
  try {
    $scale = [math]::Min(1.0, [double]$maxDim / [math]::Max($src.Width, $src.Height))
    $nw = [math]::Max(8, [int][math]::Round($src.Width * $scale))
    $nh = [math]::Max(8, [int][math]::Round($src.Height * $scale))

    $ms = New-Object System.IO.MemoryStream
    if ($scale -lt 0.99) {
      $dst = New-Object System.Drawing.Bitmap($nw, $nh, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
      $g = [System.Drawing.Graphics]::FromImage($dst)
      $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
      $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
      $g.DrawImage($src, 0, 0, $nw, $nh)
      $g.Dispose()
      $dst.Save($ms, [System.Drawing.Imaging.ImageFormat]::Png)
      $dst.Dispose()
    } else {
      $bytesRaw = [System.IO.File]::ReadAllBytes($f.FullName)
      $ms.Write($bytesRaw, 0, $bytesRaw.Length)
    }
    $b64 = [System.Convert]::ToBase64String($ms.ToArray())
    $ms.Dispose()
    $entries.Add('"' + $key + '":"data:image/png;base64,' + $b64 + '"')
  } finally {
    $src.Dispose()
  }
}

$json = '{' + ($entries -join ',') + '}'
$html = [System.IO.File]::ReadAllText($tplPath, [System.Text.Encoding]::UTF8)
if (-not $html.Contains('/*__SPRITES_JSON__*/')) {
  throw 'Placeholder /*__SPRITES_JSON__*/ not found in template.html'
}
$finalHtml = $html.Replace('/*__SPRITES_JSON__*/', $json)
[System.IO.File]::WriteAllText($outPath, $finalHtml, [System.Text.Encoding]::UTF8)

Write-Output ("SPRITES_EMBEDDED=" + $entries.Count)
Write-Output ("OUT_BYTES=" + (Get-Item $outPath).Length)
Write-Output ("OUT_MB=" + [math]::Round((Get-Item $outPath).Length / 1MB, 2))
