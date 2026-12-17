
$ErrorActionPreference = 'Stop'

# ============================================================
# HEALTHDATA_MANAGER
# PATIENT DESIGN DOCUMENT INTEGRITY CORRECTION
#
# AUTHORISED CHANGES ONLY:
# 1. Correct the existing DD-01 heading.
# 2. Replace the corrupted separator in exactly nine
#    patient-sharing lifecycle transitions with U+2192 (→).
#
# The script preserves the original encoding, UTF-8 BOM status,
# and individual line endings.
#
# A timestamped backup is created and SHA-256 verified before
# the original document is modified.
#
# If an error occurs after writing begins, the original bytes
# are automatically restored and verified.
# ============================================================

$path = "C:\Users\Boduku\Documents\HealthData-Manager\documentation\patient_module_design.md"

$writeAttempted = $false
$backupPath = $null
$originalBytes = $null
$originalHash = $null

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

    # Parse the document without discarding or normalising
    # CRLF, LF, or CR line endings.

    $records = [System.Collections.Generic.List[object]]::new()

    $start = 0
    $position = 0

    while ($position -lt $Text.Length) {

        if ($Text[$position] -eq "`r") {

            $content = $Text.Substring(
                $start,
                $position - $start
            )

            if (
                $position + 1 -lt $Text.Length -and
                $Text[$position + 1] -eq "`n"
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
        elseif ($Text[$position] -eq "`n") {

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

    # Preserve the final unterminated line, if one exists.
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
# MAIN OPERATION
# ------------------------------------------------------------

try {

    Write-Host "`n========== PRE-CORRECTION CHECKS ==========" -ForegroundColor Cyan

    # --------------------------------------------------------
    # CHECK DOCUMENT
    # --------------------------------------------------------

    if (-not [System.IO.File]::Exists($path)) {
        throw "Document not found: $path"
    }

    $originalBytes = [System.IO.File]::ReadAllBytes($path)

    if ($originalBytes.Length -eq 0) {
        throw "The document is empty. No changes made."
    }

    $originalHash = Get-ByteHash $originalBytes

    # --------------------------------------------------------
    # DETECT AND PRESERVE UTF-8 BOM
    # --------------------------------------------------------

    $hasBom = (
        $originalBytes.Length -ge 3 -and
        $originalBytes[0] -eq 0xEF -and
        $originalBytes[1] -eq 0xBB -and
        $originalBytes[2] -eq 0xBF
    )

    $utf8Strict = [System.Text.UTF8Encoding]::new($false, $true)

    if ($hasBom) {

        $payload = [byte[]]::new(
            $originalBytes.Length - 3
        )

        [Array]::Copy(
            $originalBytes,
            3,
            $payload,
            0,
            $payload.Length
        )
    }
    else {
        $payload = $originalBytes
    }

    # Strict UTF-8 decoding.
    $originalText = $utf8Strict.GetString($payload)

    Write-Host "PASS: Document exists."
    Write-Host "PASS: Strict UTF-8 decoding succeeded."
    Write-Host "Original SHA-256: $originalHash"
    Write-Host "UTF-8 BOM present: $hasBom"

    # --------------------------------------------------------
    # VALIDATE DD-01 HEADING
    # --------------------------------------------------------

    if ((Get-LiteralCount $originalText $oldDD01Heading) -ne 1) {
        throw "Expected exactly one original DD-01 heading. No changes made."
    }

    if ((Get-LiteralCount $originalText $newDD01Heading) -ne 0) {
        throw "The replacement DD-01 heading already exists. No changes made."
    }

    Write-Host "PASS: Original DD-01 heading found exactly once."

    # --------------------------------------------------------
    # VALIDATE ALL THREE DD-01 PARAGRAPHS
    # --------------------------------------------------------

    foreach ($paragraph in $dd01Paragraphs) {

        if ((Get-LiteralCount $originalText $paragraph) -ne 1) {
            throw "An approved DD-01 paragraph did not match exactly. No changes made."
        }
    }

    Write-Host "PASS: All three approved DD-01 paragraphs verified."

    # --------------------------------------------------------
    # VALIDATE DD-02 AND DD-03
    # --------------------------------------------------------

    if ((Get-LiteralCount $originalText $dd02Heading) -ne 1) {
        throw "DD-02 heading count is not exactly one. No changes made."
    }

    if ((Get-LiteralCount $originalText $dd03Heading) -ne 1) {
        throw "DD-03 heading count is not exactly one. No changes made."
    }

    Write-Host "PASS: DD-02 and DD-03 headings each occur exactly once."

    # --------------------------------------------------------
    # PARSE ORIGINAL LINES WITHOUT CHANGING LINE ENDINGS
    # --------------------------------------------------------

    $lineRecords = Get-DocumentLines $originalText

    if ($lineRecords.Count -lt 1171) {
        throw "Document does not contain all nine expected lifecycle lines."
    }

    Write-Host "PASS: Original line structure identified."
    Write-Host "Document line count: $($lineRecords.Count)"

    # --------------------------------------------------------
    # VALIDATE THE NINE LIFECYCLE TRANSITIONS
    # --------------------------------------------------------

    Write-Host "`n========== LIFECYCLE VALIDATION ==========" -ForegroundColor Cyan

    $referenceSeparator = $null

    for ($i = 0; $i -lt 9; $i++) {

        $documentLineNumber = 1163 + $i
        $lineContent = $lineRecords[1162 + $i].Content
        $expected = $expectedTransitions[$i]

        $pattern = '\A   - (?<source>Scheduled|Active|Suspended) (?<separator>.+) (?<destination>Active|Revoked|Expired|Suspended)\z'

        $match = [regex]::Match(
            $lineContent,
            $pattern
        )

        if (-not $match.Success) {
            throw "Unexpected lifecycle structure at document line $documentLineNumber. No changes made."
        }

        $actualSource = $match.Groups['source'].Value
        $actualDestination = $match.Groups['destination'].Value
        $actualSeparator = $match.Groups['separator'].Value

        if ($actualSource -cne $expected.Source) {
            throw "Incorrect source state at document line $documentLineNumber. No changes made."
        }

        if ($actualDestination -cne $expected.Destination) {
            throw "Incorrect destination state at document line $documentLineNumber. No changes made."
        }

        if ([string]::IsNullOrWhiteSpace($actualSeparator)) {
            throw "Empty lifecycle separator at document line $documentLineNumber. No changes made."
        }

        if ($actualSeparator -ceq '→') {
            throw "Lifecycle line $documentLineNumber is already corrected. Review before proceeding."
        }

        if ($null -eq $referenceSeparator) {
            $referenceSeparator = $actualSeparator
        }
        elseif ($actualSeparator -cne $referenceSeparator) {
            throw "Lifecycle separators are not identical. No changes made."
        }

        Write-Host "PASS: Line $documentLineNumber - $actualSource to $actualDestination"
    }

    Write-Host "PASS: All nine lifecycle transitions verified."
    Write-Host "PASS: All nine corrupted separators are identical."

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

    # Replace only the nine authorised lifecycle lines.
    for ($i = 0; $i -lt 9; $i++) {

        $expected = $expectedTransitions[$i]

        $replacementLine = (
            "   - " +
            $expected.Source +
            " → " +
            $expected.Destination
        )

        $correctedRecords[1162 + $i].Content = $replacementLine
    }

    # Correct only the authorised DD-01 heading.
    $correctedText = Convert-LinesToText $correctedRecords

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

    for ($i = 0; $i -lt 9; $i++) {

        $expected = $expectedTransitions[$i]

        $expectedLine = (
            "   - " +
            $expected.Source +
            " → " +
            $expected.Destination
        )

        if ($preWriteLines[1162 + $i].Content -cne $expectedLine) {
            throw "Pre-write lifecycle verification failed at line $($i + 1163)."
        }
    }

    Write-Host "PASS: Replacement DD-01 heading verified."
    Write-Host "PASS: All three DD-01 paragraphs preserved."
    Write-Host "PASS: DD-02 and DD-03 headings preserved."
    Write-Host "PASS: All nine corrected lifecycle lines verified."

    # --------------------------------------------------------
    # PREPARE OUTPUT BYTES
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
        throw "Backup hash verification failed. Original document was not modified."
    }

    Write-Host "PASS: Timestamped backup created."
    Write-Host "PASS: Backup SHA-256 matches original document."
    Write-Host "Backup: $backupPath"

    # --------------------------------------------------------
    # WRITE CORRECTED DOCUMENT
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
        throw "Written file hash does not match the prepared corrected document."
    }

    # Confirm that BOM status has not changed.
    $writtenHasBom = (
        $writtenBytes.Length -ge 3 -and
        $writtenBytes[0] -eq 0xEF -and
        $writtenBytes[1] -eq 0xBB -and
        $writtenBytes[2] -eq 0xBF
    )

    if ($writtenHasBom -ne $hasBom) {
        throw "UTF-8 BOM status changed unexpectedly."
    }

    if ($writtenHasBom) {

        $writtenPayload = [byte[]]::new(
            $writtenBytes.Length - 3
        )

        [Array]::Copy(
            $writtenBytes,
            3,
            $writtenPayload,
            0,
            $writtenPayload.Length
        )
    }
    else {
        $writtenPayload = $writtenBytes
    }

    $writtenText = $utf8Strict.GetString($writtenPayload)

    if ((Get-LiteralCount $writtenText $newDD01Heading) -ne 1) {
        throw "Post-write DD-01 heading verification failed."
    }

    if ((Get-LiteralCount $writtenText $oldDD01Heading) -ne 0) {
        throw "Post-write original DD-01 heading verification failed."
    }

    foreach ($paragraph in $dd01Paragraphs) {

        if ((Get-LiteralCount $writtenText $paragraph) -ne 1) {
            throw "Post-write DD-01 body verification failed."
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
        throw "The document line count changed unexpectedly."
    }

    for ($i = 0; $i -lt 9; $i++) {

        $expected = $expectedTransitions[$i]

        $expectedLine = (
            "   - " +
            $expected.Source +
            " → " +
            $expected.Destination
        )

        if ($writtenLines[1162 + $i].Content -cne $expectedLine) {
            throw "Post-write lifecycle verification failed at line $($i + 1163)."
        }
    }

    Write-Host "PASS: Strict UTF-8 decoding succeeded."
    Write-Host "PASS: UTF-8 BOM status preserved."
    Write-Host "PASS: DD-01 heading corrected exactly once."
    Write-Host "PASS: All three DD-01 paragraphs preserved."
    Write-Host "PASS: DD-02 heading preserved."
    Write-Host "PASS: DD-03 heading preserved."
    Write-Host "PASS: All nine lifecycle arrows corrected."
    Write-Host "PASS: Document line count preserved."
    Write-Host "PASS: Written document SHA-256 verified."

    # --------------------------------------------------------
    # SUCCESS
    # --------------------------------------------------------

    Write-Host "`n========== CORRECTION COMPLETED ==========" -ForegroundColor Green

    Write-Host "Original SHA-256:  $originalHash"
    Write-Host "Corrected SHA-256: $writtenHash"
    Write-Host "Verified backup:   $backupPath"
    Write-Host "Document:          $path"

    Write-Host "`nThe authorised corrections were applied successfully." -ForegroundColor Green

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

            Write-Host "Attempting to restore the original document..."

            [System.IO.File]::WriteAllBytes(
                $path,
                $originalBytes
            )

            $restoredBytes = [System.IO.File]::ReadAllBytes($path)

            $restoredHash = Get-ByteHash $restoredBytes

            $expectedOriginalHash = Get-ByteHash $originalBytes

            if ($restoredHash -ceq $expectedOriginalHash) {

                Write-Host "PASS: Original document restored." -ForegroundColor Green
                Write-Host "PASS: Original SHA-256 verified." -ForegroundColor Green
            }
            else {

                Write-Host "CRITICAL: Restoration hash mismatch." -ForegroundColor Red
                Write-Host "Do not continue editing this document." -ForegroundColor Red
            }

            if ($null -ne $backupPath -and [System.IO.File]::Exists($backupPath)) {
                Write-Host "Preserve the verified backup: $backupPath" -ForegroundColor Yellow
            }
        }
        catch {

            Write-Host "CRITICAL: Automatic restoration failed." -ForegroundColor Red
            Write-Host $_.Exception.Message -ForegroundColor Red

            if ($null -ne $backupPath) {
                Write-Host "Preserve the backup file if it exists: $backupPath" -ForegroundColor Yellow
            }
        }
    }
    else {

        Write-Host "No document write was attempted." -ForegroundColor Green
        Write-Host "The original document was not modified by this script." -ForegroundColor Green
    }

    exit 1
}
