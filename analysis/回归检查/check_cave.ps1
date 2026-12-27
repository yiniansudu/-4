Add-Type -AssemblyName System.Drawing
foreach ($f in $args) {
 $im=[System.Drawing.Bitmap]::new($f)
 try {
  $hash=[Security.Cryptography.SHA256]::Create()
  $stream=New-Object System.IO.MemoryStream
  foreach ($x in @(335,402,469,536,603)) {
   for ($y=25;$y -lt 45;$y++) {
    for ($i=$x-9;$i -le $x+9;$i++) {
     $v=$im.GetPixel($i,$y)
     $stream.WriteByte([byte]([int]$v.R -lt 80))
    }
   }
  }
  [BitConverter]::ToString($hash.ComputeHash($stream.ToArray())).Replace('-','')
 } finally { $im.Dispose() }
}
