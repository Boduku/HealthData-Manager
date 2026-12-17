
$ErrorActionPreference = "Stop"

# ==========================================================
# READ-ONLY VERIFICATION: DD-01, DD-02 AND DD-03
# ==========================================================

$root = "C:\Users\Boduku\Documents\HealthData-Manager"
$file = Join-Path $root "documentation\patient_module_design.md"
$backup = Join-Path $root "documentation\patient_module_design.md.backup-before-DD03"

$utf8Strict = New-Object System.Text.UTF8Encoding($false, $true)

$dd01 = "### DD-01: Database-Level Enforcement of Candidate Pair Uniqueness"
$dd02 = "### DD-02: Candidate Review Lifecycle and Status Transition Clarification"
$dd03 = "### DD-03: Detection Evidence Provenance, Reliability and Verification Metadata"

$heading6 = "6."
$heading21 = "21. Matching Method and Score Integrity:"
$heading23 = "23."
$heading24 = "24."

$approvedDD03 = @'
### DD-03: Detection Evidence Provenance, Reliability and Verification Metadata

Every PatientDuplicateDetectionEvidence record must preserve sufficient provenance and verification metadata to support the assessment of the reliability of the patient information used during duplicate detection.

For each evaluated patient-information field, the system must preserve the verification status and relevant information-source context applicable to the comparison at the time the detection event occurred, where such metadata is available.

The evidence record must distinguish between verified information, reported but unverified information, estimated information and information whose verification status is unavailable or not applicable, in accordance with the verification rules defined for the relevant patient-information field.

Where available and appropriate, the evidence must identify the information source or source category and the verification method or process associated with the evaluated information. The system must not imply that information has been independently verified merely because it was used in a comparison.

The provenance and verification metadata must remain associated with the specific detection event and must preserve the context applicable at the time of comparison. Subsequent changes to patient information, verification status or source details must not silently overwrite the historical evidence associated with an earlier detection event.

The system must not unnecessarily duplicate actual patient information values or expose sensitive patient information through detection evidence. Access to provenance and verification metadata must remain subject to the owning organisation's patient-data access restrictions.

Verification and provenance metadata must support human assessment and explainability only. They must not independently establish patient identity, determine a duplicate review outcome or trigger automatic patient-record merging, deletion or modification.

The final metadata attributes, controlled values, validation rules and database constraints must be defined during detailed technical design and formally reviewed before implementation.
'@

Write-Host "`n========== PATIENT DESIGN VERIFICATION ==========" -ForegroundColor Cyan

if (-not (Test-Path -LiteralPath $file -PathType Leaf)) {
    throw "FAIL: Patient design document not found."
}

if (-not (Test-Path -LiteralPath $backup -PathType Leaf)) {
    throw "FAIL: Original DD-03 backup not found."
}

# Read-only byte-level inspection
$bytes = [System.IO.File]::ReadAllBytes($file)

$hasBom = (
    $bytes.Length -ge 3 -and
    $bytes[0] -eq 0xEF -and
    $bytes[1] -eq 0xBB -and
    $bytes[2] -eq 0xBF
)

if ($hasBom) {
    $document = $utf8Strict.GetString($bytes, 3, $bytes.Length - 3)
}
else {
    $document = $utf8Strict.GetString($bytes)
}

Write-Host "PASS: Document exists and strict UTF-8 decoding succeeded." -ForegroundColor Green

# Heading occurrence checks
$headings = @($dd01, $dd02, $dd03)
$headingResults = @{}

foreach ($heading in $headings) {
    $count = [regex]::Matches(
        $document,
        [regex]::Escape($heading)
    ).Count

    $headingResults[$heading] = $count

    if ($count -eq 1) {
        Write-Host "PASS: Heading occurs exactly once: $heading" -ForegroundColor Green
    }
    else {
        Write-Host "FAIL: Heading occurrence count is $count : $heading" -ForegroundColor Red
    }
}

# Position checks
$position5 = $document.IndexOf("5.")
$position6 = $document.IndexOf($heading6)
$positionDD01 = $document.IndexOf($dd01)

$position23 = $document.IndexOf($heading23)
$position24 = $document.IndexOf($heading24)
$positionDD02 = $document.IndexOf($dd02)

$position20 = $document.IndexOf("20. Duplicate Detection Evidence Validity:")
$position21 = $document.IndexOf($heading21)
$positionDD03 = $document.IndexOf($dd03)

if (
    $position5 -ge 0 -and
    $positionDD01 -gt $position5 -and
    $position6 -gt $positionDD01
) {
    Write-Host "PASS: DD-01 is positioned between Requirements 5 and 6." -ForegroundColor Green
}
else {
    Write-Host "CHECK: DD-01 placement requires inspection." -ForegroundColor Yellow
}

if (
    $position23 -ge 0 -and
    $positionDD02 -gt $position23 -and
    $position24 -gt $positionDD02
) {
    Write-Host "PASS: DD-02 is positioned between Requirements 23 and 24." -ForegroundColor Green
}
else {
    Write-Host "CHECK: DD-02 placement requires inspection." -ForegroundColor Yellow
}

if (
    $position20 -ge 0 -and
    $positionDD03 -gt $position20 -and
    $position21 -gt $positionDD03
) {
    Write-Host "PASS: DD-03 is positioned between Requirements 20 and 21." -ForegroundColor Green
}
else {
    Write-Host "FAIL: DD-03 placement is incorrect." -ForegroundColor Red
}

# Exact DD-03 wording check
$normalisedDocument = $document.Replace("`r`n", "`n").Trim()
$normalisedDD03 = $approvedDD03.Replace("`r`n", "`n").Trim()

if ($normalisedDocument.Contains($normalisedDD03)) {
    Write-Host "PASS: Complete DD-03 wording matches approved text." -ForegroundColor Green
}
else {
    Write-Host "FAIL: DD-03 wording does not match the approved text exactly." -ForegroundColor Red
}

# Requirement numbering checks: each numbered requirement 18-25
$numberingPassed = $true

for ($n = 18; $n -le 25; $n++) {
    $pattern = "(?m)^\s*" + $n + "\."

    $count = [regex]::Matches($document, $pattern).Count

    if ($count -eq 1) {
        Write-Host "PASS: Requirement $n occurs exactly once." -ForegroundColor Green
    }
    else {
        Write-Host "CHECK: Requirement $n occurs $count times." -ForegroundColor Yellow
        $numberingPassed = $false
    }
}

# Encoding and corruption-marker checks
$replacementCount = ([regex]::Matches($document, [string][char]0xFFFD)).Count

$mojibakeMarkers = @("Ã", "â", "ï¿½")
$mojibakeCount = 0

foreach ($marker in $mojibakeMarkers) {
    $mojibakeCount += ([regex]::Matches(
        $document,
        [regex]::Escape($marker)
    )).Count
}

if ($replacementCount -eq 0) {
    Write-Host "PASS: No Unicode replacement characters found." -ForegroundColor Green
}
else {
    Write-Host "FAIL: Unicode replacement characters found: $replacementCount" -ForegroundColor Red
}

if ($mojibakeCount -eq 0) {
    Write-Host "PASS: No known mojibake markers found." -ForegroundColor Green
}
else {
    Write-Host "CHECK: Possible mojibake markers found: $mojibakeCount" -ForegroundColor Yellow
}

# Backup inspection
$backupInfo = Get-Item -LiteralPath $backup
$fileInfo = Get-Item -LiteralPath $file

Write-Host "`nDocument size: $($fileInfo.Length) bytes"
Write-Host "Backup size: $($backupInfo.Length) bytes"
Write-Host "Document modified: $($fileInfo.LastWriteTime)"
Write-Host "Backup modified: $($backupInfo.LastWriteTime)"
Write-Host "UTF-8 BOM present: $hasBom"

# Overall result
$allHeadingsPassed = (
    $headingResults[$dd01] -eq 1 -and
    $headingResults[$dd02] -eq 1 -and
    $headingResults[$dd03] -eq 1
)

$allPositionsPassed = (
    $position5 -ge 0 -and
    $positionDD01 -gt $position5 -and
    $position6 -gt $positionDD01 -and
    $position23 -ge 0 -and
    $positionDD02 -gt $position23 -and
    $position24 -gt $positionDD02 -and
    $position20 -ge 0 -and
    $positionDD03 -gt $position20 -and
    $position21 -gt $positionDD03
)

$finalPass = (
    $allHeadingsPassed -and
    $allPositionsPassed -and
    $normalisedDocument.Contains($normalisedDD03) -and
    $replacementCount -eq 0 -and
    $mojibakeCount -eq 0 -and
    $numberingPassed
)

Write-Host "`n========== FINAL VERIFICATION RESULT ==========" -ForegroundColor Cyan

if ($finalPass) {
    Write-Host "PASS: All programmed verification checks passed." -ForegroundColor Green
}
else {
    Write-Host "REVIEW REQUIRED: One or more checks need investigation." -ForegroundColor Yellow
}

Write-Host "`nThis script did not modify the document." -ForegroundColor Cyan
Write-Host "========== VERIFICATION COMPLETE ==========" -ForegroundColor Cyan
