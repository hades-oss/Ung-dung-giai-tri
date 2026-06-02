# Define paths
$relsPath = "h:\asm\unzipped_asm\word\_rels\document.xml.rels"
$xmlPath = "h:\asm\unzipped_asm\word\document.xml"
$outputPath = "h:\asm\extracted_doc.md"

if (!(Test-Path $relsPath) -or !(Test-Path $xmlPath)) {
    Write-Error "Required XML files not found!"
    exit 1
}

# 1. Parse Relationships
[xml]$relsXml = Get-Content -Path $relsPath -Encoding UTF8
$imageMap = @{}
foreach ($rel in $relsXml.Relationships.Relationship) {
    if ($rel.Type -like "*image*") {
        # E.g., Target="media/image1.png" -> maps from Id
        # Convert path to absolute or relative to output
        $target = $rel.Target
        # In docx, target is relative to word/ directory
        $absImagePath = "h:\asm\unzipped_asm\word\" + $target.Replace("/", "\")
        $imageMap[$rel.Id] = $absImagePath
    }
}

# 2. Parse Document
[xml]$docXml = Get-Content -Path $xmlPath -Encoding UTF8
$nsMgr = New-Object System.Xml.XmlNamespaceManager($docXml.NameTable)
$nsMgr.AddNamespace("w", "http://schemas.openxmlformats.org/wordprocessingml/2006/main")
$nsMgr.AddNamespace("r", "http://schemas.openxmlformats.org/officeDocument/2006/relationships")
$nsMgr.AddNamespace("a", "http://schemas.openxmlformats.org/drawingml/2006/main")
$nsMgr.AddNamespace("pic", "http://schemas.openxmlformats.org/drawingml/2006/picture")

$body = $docXml.DocumentElement.body
$nodes = $body.ChildNodes

$mdLines = @()

foreach ($node in $nodes) {
    if ($node.LocalName -eq "p") {
        # Check paragraph style for Headings
        $prefix = ""
        $styleNode = $node.SelectSingleNode("./w:pPr/w:pStyle", $nsMgr)
        if ($styleNode) {
            $styleVal = $styleNode.GetAttribute("val", "http://schemas.openxmlformats.org/wordprocessingml/2006/main")
            if ($styleVal -like "Heading1") { $prefix = "# " }
            elseif ($styleVal -like "Heading2") { $prefix = "## " }
            elseif ($styleVal -like "Heading3") { $prefix = "### " }
            elseif ($styleVal -like "Heading4") { $prefix = "#### " }
        }

        # Process paragraph elements (runs and drawings) in order
        $pText = ""
        # Get all runs (w:r) and drawings (w:drawing) directly under w:p, or within hyperlinks
        # A simpler way is to traverse all child nodes of w:p
        foreach ($child in $node.ChildNodes) {
            if ($child.LocalName -eq "r") {
                # This is a run
                foreach ($runChild in $child.ChildNodes) {
                    if ($runChild.LocalName -eq "t") {
                        $pText += $runChild.InnerText
                    } elseif ($runChild.LocalName -eq "drawing") {
                        $blipNodes = $runChild.SelectNodes(".//a:blip", $nsMgr)
                        foreach ($blip in $blipNodes) {
                            $embedId = $blip.GetAttribute("embed", "http://schemas.openxmlformats.org/officeDocument/2006/relationships")
                            if ($embedId -and $imageMap.ContainsKey($embedId)) {
                                $imgPath = $imageMap[$embedId]
                                $imgPathUrl = "file:///" + $imgPath.Replace("\", "/")
                                $pText += "`n`n![Ảnh]($imgPathUrl)`n`n"
                            }
                        }
                    }
                }
            } elseif ($child.LocalName -eq "hyperlink") {
                # It's a hyperlink, which contains runs
                foreach ($run in $child.SelectNodes(".//w:r", $nsMgr)) {
                    foreach ($runChild in $run.ChildNodes) {
                        if ($runChild.LocalName -eq "t") {
                            $pText += $runChild.InnerText
                        }
                    }
                }
            }
        }

        if ($pText.Trim() -ne "") {
            $mdLines += $prefix + $pText
            $mdLines += "" # Add blank line
        }
    } elseif ($node.LocalName -eq "tbl") {
        # Table
        $rows = $node.SelectNodes(".//w:tr", $nsMgr)
        $isFirstRow = $true
        $colCount = 0
        foreach ($row in $rows) {
            $cellsText = @()
            $cells = $row.SelectNodes(".//w:tc", $nsMgr)
            foreach ($cell in $cells) {
                # Get text for this cell
                $cellText = ""
                $tNodes = $cell.SelectNodes(".//w:t", $nsMgr)
                foreach ($t in $tNodes) {
                    $cellText += $t.InnerText
                }
                $cellsText += $cellText.Trim().Replace("|", "\$0") # escape pipe character
            }
            if ($cellsText.Count -gt 0) {
                if ($isFirstRow) {
                    $colCount = $cellsText.Count
                    $mdLines += "| " + ($cellsText -join " | ") + " |"
                    # Generate separator
                    $sep = @()
                    for ($i = 0; $i -lt $colCount; $i++) {
                        $sep += "---"
                    }
                    $mdLines += "| " + ($sep -join " | ") + " |"
                    $isFirstRow = $false
                } else {
                    # Handle cell mismatch (just in case)
                    while ($cellsText.Count -lt $colCount) { $cellsText += "" }
                    $mdLines += "| " + ($cellsText -join " | ") + " |"
                }
            }
        }
        $mdLines += "" # Add blank line after table
    }
}

# Write output file
[System.IO.File]::WriteAllLines($outputPath, $mdLines, [System.Text.Encoding]::UTF8)
Write-Output "Successfully extracted document to: $outputPath"
