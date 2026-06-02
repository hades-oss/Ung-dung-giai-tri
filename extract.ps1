$xmlPath = "h:\asm\unzipped_asm\word\document.xml"
if (!(Test-Path $xmlPath)) {
    Write-Error "document.xml not found!"
    exit 1
}

[xml]$xml = Get-Content -Path $xmlPath -Encoding UTF8
$nsMgr = New-Object System.Xml.XmlNamespaceManager($xml.NameTable)
$nsMgr.AddNamespace("w", "http://schemas.openxmlformats.org/wordprocessingml/2006/main")

$body = $xml.DocumentElement.body
$nodes = $body.ChildNodes

foreach ($node in $nodes) {
    if ($node.LocalName -eq "p") {
        # Paragraph
        $text = ""
        $tNodes = $node.SelectNodes(".//w:t", $nsMgr)
        foreach ($t in $tNodes) {
            $text += $t.InnerText
        }
        if ($text.Trim() -ne "") {
            Write-Output $text
        }
    } elseif ($node.LocalName -eq "tbl") {
        # Table
        Write-Output ""
        Write-Output "[BẢNG]"
        $rows = $node.SelectNodes(".//w:tr", $nsMgr)
        foreach ($row in $rows) {
            $cellsText = @()
            $cells = $row.SelectNodes(".//w:tc", $nsMgr)
            foreach ($cell in $cells) {
                $cellText = ""
                $tNodes = $cell.SelectNodes(".//w:t", $nsMgr)
                foreach ($t in $tNodes) {
                    $cellText += $t.InnerText
                }
                $cellsText += $cellText.Trim()
            }
            Write-Output ("| " + ($cellsText -join " | ") + " |")
        }
        Write-Output ""
    }
}
