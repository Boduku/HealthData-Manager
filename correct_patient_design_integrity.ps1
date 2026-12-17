
$ErrorActionPreference = 'Stop'

# ============================================================
# HEALTHDATA_MANAGER
# PATIENT DESIGN DOCUMENT INTEGRITY CORRECTION
#
# AUTHORISED CHANGES:
# 1. Correct exactly one DD-01 heading.
# 2. Correct exactly nine patient-sharing lifecycle separators.
#
# NO OTHER DOCUMENT CHANGES ARE AUTHORISED.
#
# SAFEGUARDS:
# - Strict UTF-8 decoding
# - Preserve original BOM status
# - Preserve original line endings
# - Verify exact corrupted separator using Unicode code points
# - Verify all nine lifecycle states and their order
# - Create and verify a timestamped backup
# - Verify the complete corrected document after writing
# - Automatically restore original bytes after a write failure
# ============================================================

$path = "C:\Users\Boduku\Documents\HealthData-Manager\documentation\patient_module_design.md"

$writeAttempted = $false
$originalBytes = $null
$originalHash = $null
$backupPath = $null

# ------------------------------------------------------------
# HELPER FUNCTIONS
# ------------------------------------------------------------

function Get-ByteHash {
    param(
        [Parameter(Mandatory = $true)]
        [byte[]]$Bytes
    )

    $sha = [System.Security.Cryptography.SHA256]::Create()

    try {
        return [BitConverter]::ToString(
            $sha.ComputeHash($Bytes)
        ).Replace("-", "")
    }
    finally {
        $sha.Dispose()
    }
}

function Get-LiteralCount {
    param(
        [string]$Text,
        [string]$Value
    )

    return [regex]::Matches(
        $Text,
        [regex]::Escape($Value)
    ).Count
}

function Get-DocumentLines {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Text
    )

    $records = [System.Collections.Generic.List[object]]::new()

    $start = 0
    $position = 0

    while ($position -lt $Text.Length) {

        if ($Text[$position] -eq [char]13) {

            $content = $Text.Substring(
                $start,
                $position - $start
            )

            if (
                $position + 1 -lt $Text.Length -and
                $Text[$position + 1] -eq [char]10
            ) {
                $ending = "`r`n"
                $position += 2
            }
            else {
                $ending = "`r"
                $position++
            }

            $records.Add(
                [PSCustomObject]@{
                    Content = $content
                    Ending  = $ending
                }
            )

            $start = $position
        }
        elseif ($Text[$position] -eq [char]10) {

            $content = $Text.Substring(
                $start,
                $position - $start
            )

            $records.Add(
                [PSCustomObject]@{
                    Content = $content
                    Ending  = "`n"
                }
            )

            $position++
            $start = $position
        }
        else {
            $position++
        }
    }

    if ($start -lt $Text.Length) {

        $records.Add(
            [PSCustomObject]@{
                Content = $Text.Substring($start)
                Ending  = ""
            }
        )
    }

    return ,$records
}

function Convert-LinesToText {
    param(
        [Parameter(Mandatory = $true)]
        [System.Collections.Generic.List[object]]$Lines
    )

    $builder = [System.Text.StringBuilder]::new()

    foreach ($line in $Lines) {

        [void]$builder.Append($line.Content)
        [void]$builder.Append($line.Ending)
    }

    return $builder.ToString()
}

function Get-StrictDocumentText {
    param(
        [Parameter(Mandatory = $true)]
        [byte[]]$Bytes,

        [Parameter(Mandatory = $true)]
        [bool]$HasBom,

        [Parameter(Mandatory = $true)]
        [System.Text.UTF8Encoding]$Encoding
    )

    if ($HasBom) {

        $contentBytes = [byte[]]::new(
            $Bytes.Length - 3
        )

        [Array]::Copy(
            $Bytes,
            3,
            $contentBytes,
            0,
            $contentBytes.Length
        )
    }
    else {
        $contentBytes = $Bytes
    }

    return $Encoding.GetString($contentBytes)
}

# ------------------------------------------------------------
# APPROVED DD-01 CONTENT
# ------------------------------------------------------------

$oldDD01Heading = '**Database-Level Enforcement of Candidate Pair Uniqueness**'

$newDD01Heading = '### DD-01: Database-Level Enforcement of Candidate Pair Uniqueness'

$dd01Paragraphs = @(
    'The uniqueness requirement for each patient pair must be enforced at the database level as well as by application logic. The final database design must ensure that the same two patient records cannot be represented by more than one PatientDuplicateCandidate within the same owning healthcare organisation, regardless of the order in which the patient references are supplied.'

    'The technical implementation must preserve the semantic meaning of `patient_id` and `candidate_patient_id` while providing an order-independent uniqueness guarantee. The specific database constraint or enforcement mechanism shall be defined during detailed technical design and formally reviewed before implementation.'

    'Application-level checks alone shall not be considered sufficient to guarantee candidate-pair uniqueness under concurrent operations.'
)

$dd02Heading = '### DD-02: Candidate Review Lifecycle and Status Transition Clarification'

$dd03Heading = '### DD-03: Detection Evidence Provenance, Reliability and Verification Metadata'

# ------------------------------------------------------------
# EXPECTED LIFECYCLE TRANSITIONS
# ------------------------------------------------------------

$expectedTransitions = @(
    [PSCustomObject]@{ Source = 'Scheduled'; Destination = 'Active' }
    [PSCustomObject]@{ Source = 'Scheduled'; Destination = 'Revoked' }
    [PSCustomObject]@{ Source = 'Scheduled'; Destination = 'Expired' }
    [PSCustomObject]@{ Source = 'Active'; Destination = 'Suspended' }
    [PSCustomObject]@{ Source = 'Active'; Destination = 'Revoked' }
    [PSCustomObject]@{ Source = 'Active'; Destination = 'Expired' }
    [PSCustomObject]@{ Source = 'Suspended'; Destination = 'Active' }
    [PSCustomObject]@{ Source = 'Suspended'; Destination = 'Revoked' }
    [PSCustomObject]@{ Source = 'Suspended'; Destination = 'Expired' }
)

# ------------------------------------------------------------
# EXACT CORRUPTED SEPARATOR
#
# Constructed from the confirmed Unicode code points:
# U+00C3 U+00A2 U+00E2 U+20AC U+00A0 U+00E2 U+20AC U+2122
#
# This avoids relying on how the PowerShell editor displays
# the corrupted characters.
# ------------------------------------------------------------

$corruptedSeparator = -join @(
    [char]0x00C3
    [char]0x00A2
    [char]0x00E2
    [char]0x20AC
    [char]0x00A0
    [char]0x00E2
    [char]0x20AC
    [char]0x2122
)

$correctSeparator = [string][char]0x2192

# ------------------------------------------------------------
# MAIN OPERATION
# ------------------------------------------------------------

try {

    Write-Host "`n========== PRE-CORRECTION CHECKS ==========" -ForegroundColor Cyan

    # --------------------------------------------------------
    # DOCUMENT EXISTENCE AND ORIGINAL BYTES
    # --------------------------------------------------------

    if (-not [System.IO.File]::Exists($path)) {
        throw "Document not found: $path"
    }

    $originalBytes = [System.IO.File]::ReadAllBytes($path)

    if ($originalBytes.Length -eq 0) {
        throw "The document is empty."
    }

    $originalHash = Get-ByteHash $originalBytes

    # --------------------------------------------------------
    # ENCODING AND BOM
    # --------------------------------------------------------

    $hasBom = (
        $originalBytes.Length -ge 3 -and
        $originalBytes[0] -eq 0xEF -and
        $originalBytes[1] -eq 0xBB -and
        $originalBytes[2] -eq 0xBF
    )

    $utf8Strict = [System.Text.UTF8Encoding]::new($false, $true)

    $originalText = Get-StrictDocumentText `
        -Bytes $originalBytes `
        -HasBom $hasBom `
        -Encoding $utf8Strict

    Write-Host "PASS: Document exists."
    Write-Host "PASS: Strict UTF-8 decoding succeeded."
    Write-Host "Original SHA-256: $originalHash"
    Write-Host "UTF-8 BOM present: $hasBom"

    # --------------------------------------------------------
    # DD-01 HEADING VALIDATION
    # --------------------------------------------------------

    if ((Get-LiteralCount $originalText $oldDD01Heading) -ne 1) {
        throw "Original DD-01 heading must occur exactly once."
    }

    if ((Get-LiteralCount $originalText $newDD01Heading) -ne 0) {
        throw "Replacement DD-01 heading already exists."
    }

    Write-Host "PASS: Original DD-01 heading found exactly once."

    # --------------------------------------------------------
    # DD-01 BODY VALIDATION
    # --------------------------------------------------------

    foreach ($paragraph in $dd01Paragraphs) {

        if ((Get-LiteralCount $originalText $paragraph) -ne 1) {
            throw "An approved DD-01 paragraph did not match exactly."
        }
    }

    Write-Host "PASS: All three DD-01 paragraphs verified."

    # --------------------------------------------------------
    # DD-02 AND DD-03 VALIDATION
    # --------------------------------------------------------

    if ((Get-LiteralCount $originalText $dd02Heading) -ne 1) {
        throw "DD-02 heading count is not exactly one."
    }

    if ((Get-LiteralCount $originalText $dd03Heading) -ne 1) {
        throw "DD-03 heading count is not exactly one."
    }

    Write-Host "PASS: DD-02 and DD-03 headings verified."

    # --------------------------------------------------------
    # DOCUMENT LINE PARSING
    # --------------------------------------------------------

    $lineRecords = Get-DocumentLines $originalText

    if ($lineRecords.Count -lt 1171) {
        throw "Document does not contain all nine expected lifecycle lines."
    }

    Write-Host "PASS: Document line structure identified."
    Write-Host "Document lines: $($lineRecords.Count)"

    # --------------------------------------------------------
    # EXACT LIFECYCLE VALIDATION
    # --------------------------------------------------------

    Write-Host "`n========== LIFECYCLE VALIDATION ==========" -ForegroundColor Cyan

    for ($i = 0; $i -lt 9; $i++) {

        $documentLineNumber = 1163 + $i
        $lineContent = $lineRecords[1162 + $i].Content
        $expected = $expectedTransitions[$i]

        $prefix = "   - $($expected.Source) "
        $suffix = " $($expected.Destination)"

        if (-not $lineContent.StartsWith(
            $prefix,
            [System.StringComparison]::Ordinal
        )) {
            throw "Incorrect lifecycle source or prefix at line $documentLineNumber."
        }

        if (-not $lineContent.EndsWith(
            $suffix,
            [System.StringComparison]::Ordinal
        )) {
            throw "Incorrect lifecycle destination or suffix at line $documentLineNumber."
        }

        $separatorLength = (
            $lineContent.Length -
            $prefix.Length -
            $suffix.Length
        )

        if ($separatorLength -le 0) {
            throw "Lifecycle separator is missing at line $documentLineNumber."
        }

        $actualSeparator = $lineContent.Substring(
            $prefix.Length,
            $separatorLength
        )

        if ($actualSeparator -cne $corruptedSeparator) {
            throw "Unexpected lifecycle separator at line $documentLineNumber. Exact confirmed corrupted sequence was not found."
        }

        Write-Host "PASS: Line $documentLineNumber - $($expected.Source) to $($expected.Destination)"
    }

    Write-Host "PASS: All nine source and destination states verified."
    Write-Host "PASS: All nine separators match the exact confirmed corrupted sequence."

    # --------------------------------------------------------
    # PREPARE CORRECTED DOCUMENT IN MEMORY
    # --------------------------------------------------------

    $correctedRecords = [System.Collections.Generic.List[object]]::new()

    foreach ($record in $lineRecords) {

        $correctedRecords.Add(
            [PSCustomObject]@{
                Content = $record.Content
                Ending  = $record.Ending
            }
        )
    }

    # Replace exactly the nine authorised lifecycle lines.
    for ($i = 0; $i -lt 9; $i++) {

        $expected = $expectedTransitions[$i]

        $correctedLine = (
            "   - " +
            $expected.Source +
            " " +
            $correctSeparator +
            " " +
            $expected.Destination
        )

        $correctedRecords[1162 + $i].Content = $correctedLine
    }

    $correctedText = Convert-LinesToText $correctedRecords

    # Replace exactly the original DD-01 heading.
    $correctedText = $correctedText.Replace(
        $oldDD01Heading,
        $newDD01Heading
    )

    # --------------------------------------------------------
    # PRE-WRITE VALIDATION
    # --------------------------------------------------------

    Write-Host "`n========== PRE-WRITE VALIDATION ==========" -ForegroundColor Cyan

    if ((Get-LiteralCount $correctedText $newDD01Heading) -ne 1) {
        throw "Replacement DD-01 heading validation failed."
    }

    if ((Get-LiteralCount $correctedText $oldDD01Heading) -ne 0) {
        throw "Original DD-01 heading remains."
    }

    foreach ($paragraph in $dd01Paragraphs) {

        if ((Get-LiteralCount $correctedText $paragraph) -ne 1) {
            throw "DD-01 body changed unexpectedly."
        }
    }

    if ((Get-LiteralCount $correctedText $dd02Heading) -ne 1) {
        throw "DD-02 heading validation failed."
    }

    if ((Get-LiteralCount $correctedText $dd03Heading) -ne 1) {
        throw "DD-03 heading validation failed."
    }

    $preWriteLines = Get-DocumentLines $correctedText

    if ($preWriteLines.Count -ne $lineRecords.Count) {
        throw "Document line count changed during preparation."
    }

    for ($i = 0; $i -lt 9; $i++) {

        $expected = $expectedTransitions[$i]

        $expectedLine = (
            "   - " +
            $expected.Source +
            " " +
            $correctSeparator +
            " " +
            $expected.Destination
        )

        if ($preWriteLines[1162 + $i].Content -cne $expectedLine) {
            throw "Corrected lifecycle line $($i + 1163) failed pre-write verification."
        }
    }

    Write-Host "PASS: DD-01 heading correction prepared."
    Write-Host "PASS: DD-01 body preserved."
    Write-Host "PASS: DD-02 and DD-03 preserved."
    Write-Host "PASS: Nine corrected lifecycle lines verified."
    Write-Host "PASS: Document line count preserved."

    # --------------------------------------------------------
    # ENCODE CORRECTED DOCUMENT
    # --------------------------------------------------------

    $encodedPayload = $utf8Strict.GetBytes($correctedText)

    $prefixLength = 0

    if ($hasBom) {
        $prefixLength = 3
    }

    $newBytes = [byte[]]::new(
        $encodedPayload.Length + $prefixLength
    )

    if ($hasBom) {
        $newBytes[0] = 0xEF
        $newBytes[1] = 0xBB
        $newBytes[2] = 0xBF
    }

    [Array]::Copy(
        $encodedPayload,
        0,
        $newBytes,
        $prefixLength,
        $encodedPayload.Length
    )

    $newHash = Get-ByteHash $newBytes

    # --------------------------------------------------------
    # CREATE AND VERIFY BACKUP
    # --------------------------------------------------------

    Write-Host "`n========== BACKUP ==========" -ForegroundColor Cyan

    $timestamp = Get-Date -Format "yyyyMMdd_HHmmss_fff"

    $backupPath = "$path.backup_$timestamp"

    [System.IO.File]::WriteAllBytes(
        $backupPath,
        $originalBytes
    )

    if (-not [System.IO.File]::Exists($backupPath)) {
        throw "Backup file was not created."
    }

    $backupBytes = [System.IO.File]::ReadAllBytes($backupPath)

    $backupHash = Get-ByteHash $backupBytes

    if ($backupHash -cne $originalHash) {
        throw "Backup SHA-256 does not match the original document."
    }

    Write-Host "PASS: Backup created."
    Write-Host "PASS: Backup SHA-256 verified."
    Write-Host "Backup path: $backupPath"

    # --------------------------------------------------------
    # APPLY CORRECTIONS
    # --------------------------------------------------------

    Write-Host "`n========== APPLYING CORRECTIONS ==========" -ForegroundColor Cyan

    $writeAttempted = $true

    [System.IO.File]::WriteAllBytes(
        $path,
        $newBytes
    )

    # --------------------------------------------------------
    # POST-WRITE VERIFICATION
    # --------------------------------------------------------

    Write-Host "`n========== POST-WRITE VERIFICATION ==========" -ForegroundColor Cyan

    $writtenBytes = [System.IO.File]::ReadAllBytes($path)

    $writtenHash = Get-ByteHash $writtenBytes

    if ($writtenHash -cne $newHash) {
        throw "Written document hash differs from the prepared document."
    }

    $writtenHasBom = (
        $writtenBytes.Length -ge 3 -and
        $writtenBytes[0] -eq 0xEF -and
        $writtenBytes[1] -eq 0xBB -and
        $writtenBytes[2] -eq 0xBF
    )

    if ($writtenHasBom -ne $hasBom) {
        throw "UTF-8 BOM status changed."
    }

    $writtenText = Get-StrictDocumentText `
        -Bytes $writtenBytes `
        -HasBom $writtenHasBom `
        -Encoding $utf8Strict

    if ((Get-LiteralCount $writtenText $newDD01Heading) -ne 1) {
        throw "Post-write DD-01 heading verification failed."
    }

    if ((Get-LiteralCount $writtenText $oldDD01Heading) -ne 0) {
        throw "Original DD-01 heading remains after writing."
    }

    foreach ($paragraph in $dd01Paragraphs) {

        if ((Get-LiteralCount $writtenText $paragraph) -ne 1) {
            throw "Post-write DD-01 paragraph verification failed."
        }
    }

    if ((Get-LiteralCount $writtenText $dd02Heading) -ne 1) {
        throw "Post-write DD-02 verification failed."
    }

    if ((Get-LiteralCount $writtenText $dd03Heading) -ne 1) {
        throw "Post-write DD-03 verification failed."
    }

    $writtenLines = Get-DocumentLines $writtenText

    if ($writtenLines.Count -ne $lineRecords.Count) {
        throw "Post-write document line count changed."
    }

    for ($i = 0; $i -lt 9; $i++) {

        $expected = $expectedTransitions[$i]

        $expectedLine = (
            "   - " +
            $expected.Source +
            " " +
            $correctSeparator +
            " " +
            $expected.Destination
        )

        if ($writtenLines[1162 + $i].Content -cne $expectedLine) {
            throw "Post-write lifecycle verification failed at line $($i + 1163)."
        }
    }

    # Confirm the verified backup still matches the original.
    $finalBackupBytes = [System.IO.File]::ReadAllBytes($backupPath)

    if ((Get-ByteHash $finalBackupBytes) -cne $originalHash) {
        throw "Final backup integrity verification failed."
    }

    # --------------------------------------------------------
    # SUCCESS REPORT
    # --------------------------------------------------------

    Write-Host "`n========== CORRECTION COMPLETED ==========" -ForegroundColor Green

    Write-Host "PASS: Strict UTF-8 decoding."
    Write-Host "PASS: Original BOM status preserved."
    Write-Host "PASS: DD-01 heading corrected exactly once."
    Write-Host "PASS: All three DD-01 paragraphs preserved."
    Write-Host "PASS: DD-02 heading preserved."
    Write-Host "PASS: DD-03 heading preserved."
    Write-Host "PASS: All nine lifecycle arrows corrected."
    Write-Host "PASS: Document line count preserved."
    Write-Host "PASS: Corrected document SHA-256 verified."
    Write-Host "PASS: Original backup SHA-256 verified."

    Write-Host "`nOriginal SHA-256:  $originalHash"
    Write-Host "Corrected SHA-256: $writtenHash"
    Write-Host "Backup: $backupPath"
    Write-Host "Document: $path"

    Write-Host "`nAll authorised corrections completed successfully." -ForegroundColor Green
}
catch {

    Write-Host "`n========== CORRECTION ERROR ==========" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red

    # --------------------------------------------------------
    # AUTOMATIC RESTORATION
    # --------------------------------------------------------

    if ($writeAttempted -and $null -ne $originalBytes) {

        Write-Host "`n========== AUTOMATIC RESTORATION ==========" -ForegroundColor Yellow

        try {

            [System.IO.File]::WriteAllBytes(
                $path,
                $originalBytes
            )

            $restoredBytes = [System.IO.File]::ReadAllBytes($path)

            $restoredHash = Get-ByteHash $restoredBytes

            if ($restoredHash -ceq $originalHash) {

                Write-Host "PASS: Original document restored." -ForegroundColor Green
                Write-Host "PASS: Original SHA-256 verified." -ForegroundColor Green
            }
            else {

                Write-Host "CRITICAL: Restoration hash mismatch." -ForegroundColor Red
                Write-Host "Stop editing and preserve the backup." -ForegroundColor Red
            }

            if (
                $null -ne $backupPath -and
                [System.IO.File]::Exists($backupPath)
            ) {
                Write-Host "Backup: $backupPath" -ForegroundColor Yellow
            }
        }
        catch {

            Write-Host "CRITICAL: Automatic restoration failed." -ForegroundColor Red
            Write-Host $_.Exception.Message -ForegroundColor Red

            if ($null -ne $backupPath) {
                Write-Host "Preserve backup: $backupPath" -ForegroundColor Yellow
            }
        }
    }
    else {

        Write-Host "No document write was attempted." -ForegroundColor Green
        Write-Host "Original document remains untouched by this execution." -ForegroundColor Green
    }

    exit 1
}
