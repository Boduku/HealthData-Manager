
$ErrorActionPreference = "Stop"

# ==========================================================
# HEALTHDATA_MANAGER: CONTROLLED DD-03 DOCUMENT INSERTION
# ==========================================================

$projectRoot = "C:\Users\Boduku\Documents\HealthData-Manager"
$file = Join-Path $projectRoot "documentation\patient_module_design.md"
$backup = Join-Path $projectRoot "documentation\patient_module_design.md.backup-before-DD03"

$utf8Strict = New-Object System.Text.UTF8Encoding($false, $true)

$dd03Heading = "### DD-03: Detection Evidence Provenance, Reliability and Verification Metadata"
$heading21 = "21. Matching Method and Score Integrity:"

$anchor = @'
20. Duplicate Detection Evidence Validity: Each PatientDuplicateDetectionEvidence record must identify a valid patient information field used in the comparison and record one approved outcome: MATCH, DIFFERENT, UNAVAILABLE or NOT_COMPARABLE. The evidence must represent the comparison result for the identified field and must not contain the actual patient information values being compared. UNAVAILABLE must indicate that the required information was not available for comparison, while NOT_COMPARABLE must indicate that the available information could not be meaningfully compared. Detection evidence supports human review and must not independently establish that two patient records are duplicates.
'@

$dd03 = @'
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

Write-Host "`n========== DD-03 CONTROLLED INSERTION ==========" -ForegroundColor Cyan

# 1. Confirm all required files exist.
if (-not (Test-Path -LiteralPath $file -PathType Leaf)) {
    throw "Patient design document not found. No changes made."
}

if (-not (Test-Path -LiteralPath $backup -PathType Leaf)) {
    throw "Expected DD-03 backup not found. No changes made."
}

# 2. Read and strictly decode the current document.
$originalBytes = [System.IO.File]::ReadAllBytes($file)

$hasBom = (
    $originalBytes.Length -ge 3 -and
    $originalBytes[0] -eq 0xEF -and
    $originalBytes[1] -eq 0xBB -and
    $originalBytes[2] -eq 0xBF
)

if ($hasBom) {
    $content = $utf8Strict.GetString(
        $originalBytes, 3, $originalBytes.Length - 3
    )
}
else {
    $content = $utf8Strict.GetString($originalBytes)
}

Write-Host "PASS: Document and backup found."
Write-Host "PASS: Current document decoded as valid UTF-8."

# 3. Validate insertion anchors and prevent duplicate insertion.
$anchorCount = [regex]::Matches(
    $content,
    [regex]::Escape($anchor.Trim())
).Count

$position20 = $content.IndexOf($anchor.Trim())
$position21 = $content.IndexOf($heading21)
$dd03Count = [regex]::Matches(
    $content,
    [regex]::Escape($dd03Heading)
).Count

if ($anchorCount -ne 1) {
    throw "Requirement 20 anchor is missing or not unique. No changes made."
}

if ($position21 -lt 0 -or $position21 -le $position20) {
    throw "Requirement 21 is missing or incorrectly positioned. No changes made."
}

if ($dd03Count -ne 0) {
    throw "DD-03 heading already exists. No changes made."
}

# 4. Prepare the insertion without changing Requirement 20.
$lineEnding = if ($content.Contains("`r`n")) { "`r`n" } else { "`n" }

$replacement = $anchor.Trim() + $lineEnding + $lineEnding + $dd03.Trim()

$updated = $content.Replace(
    $anchor.Trim(),
    $replacement
)

if ($updated -eq $content) {
    throw "No document change was prepared. No write attempted."
}

# 5. Encode the updated document, preserving its BOM setting.
$encodedContent = $utf8Strict.GetBytes($updated)

if ($hasBom) {
    $outputBytes = [byte[]](
        @(0xEF, 0xBB, 0xBF) + $encodedContent
    )
}
else {
    $outputBytes = $encodedContent
}

if ($null -eq $outputBytes -or $outputBytes.Length -eq 0) {
    throw "Output bytes are invalid. No write attempted."
}

# 6. Write and independently verify the result.
$writeStarted = $false

try {
    $writeStarted = $true
    [System.IO.File]::WriteAllBytes($file, $outputBytes)

    $checkBytes = [System.IO.File]::ReadAllBytes($file)

    $checkHasBom = (
        $checkBytes.Length -ge 3 -and
        $checkBytes[0] -eq 0xEF -and
        $checkBytes[1] -eq 0xBB -and
        $checkBytes[2] -eq 0xBF
    )

    if ($checkHasBom) {
        $checkContent = $utf8Strict.GetString(
            $checkBytes, 3, $checkBytes.Length - 3
        )
    }
    else {
        $checkContent = $utf8Strict.GetString($checkBytes)
    }

    $check20 = $checkContent.IndexOf($anchor.Trim())
    $checkDD03 = $checkContent.IndexOf($dd03Heading)
    $check21 = $checkContent.IndexOf($heading21)

    $checkCount = [regex]::Matches(
        $checkContent,
        [regex]::Escape($dd03Heading)
    ).Count

    if (
        $check20 -lt 0 -or
        $checkDD03 -le $check20 -or
        $check21 -le $checkDD03 -or
        $checkCount -ne 1 -or
        -not $checkContent.Contains($dd03.Trim())
    ) {
        throw "Post-write verification failed."
    }

    Write-Host "`nPASS: DD-03 inserted successfully." -ForegroundColor Green
    Write-Host "PASS: Requirement 20 precedes DD-03."
    Write-Host "PASS: DD-03 precedes Requirement 21."
    Write-Host "PASS: DD-03 heading occurs exactly once."
    Write-Host "PASS: Approved DD-03 wording is present."
    Write-Host "PASS: UTF-8 document successfully re-read."
    Write-Host "PASS: Existing backup was preserved."

    Write-Host "`nDocument size: $((Get-Item -LiteralPath $file).Length) bytes"
    Write-Host "Backup size: $((Get-Item -LiteralPath $backup).Length) bytes"
}
catch {
    $failureMessage = $_.Exception.Message

    if ($writeStarted) {
        Copy-Item -LiteralPath $backup -Destination $file -Force
        throw "Insertion or verification failed. Existing backup was restored. Details: $failureMessage"
    }

    throw
}

Write-Host "`n========== DD-03 SCRIPT FINISHED ==========" -ForegroundColor Cyan
