Drive Mover (interactive Robocopy move between drive letters)
==============================================================

WHAT IT DOES
  Double-click Move-Drive.bat. It asks for a SOURCE drive letter (for example G
  or G:), then a DESTINATION drive letter (for example F or F:), shows a
  list-only Robocopy preview, and after you type MOVE it moves the full
  contents of the source drive root to the destination root with Robocopy.

SAFETY
  - Refuses C: (the Windows system drive), the same drive twice, and missing
    or not-ready drives.
  - Shows a preview first and requires typing MOVE (Enter cancels).
  - Never overwrites an existing destination file: /XC /XN /XO means files
    whose relative path already exists on the destination are skipped and stay
    on the source drive for you to resolve.
  - Skips $RECYCLE.BIN, System Volume Information and junction points.
  - Uses /COPY:DAT /DCOPY:DAT (works between NTFS and exFAT, no admin needed).
  - Uses /R:2 /W:2 (retry each failed file twice, 2 seconds apart).
  - Moved files are deleted from the source only after Robocopy copies them;
    they do not go to the Recycle Bin.
  - Writes a timestamped log to .\move-logs\ beside this script.

FILES
  Move-Drive.bat   Double-click launcher (uses Windows PowerShell 5.1).
  Move-Drive.ps1   The script itself (built-in robocopy.exe does the work).
  move-logs\       Created on first move; one log per run.

OPTIONAL COMMAND LINE (for automation or testing)
  powershell -ExecutionPolicy Bypass -File .\Move-Drive.ps1 -SourceDrive G -DestinationDrive F -PreviewOnly
  powershell -ExecutionPolicy Bypass -File .\Move-Drive.ps1 -SourceDrive G -DestinationDrive F
  -PreviewOnly  show the preview and exit without changing anything.
  -AutoConfirm  skip typing MOVE (use with care; destructive).

HOW TO READ THE RESULT
  Robocopy exit codes 0-7 are success; 8 or higher means errors (some files
  may remain on the source). The console summary and log show totals. Any
  skipped collisions or failed files are still on the source drive.

NOTES
  - This moves the whole source drive root, not one selected folder.
  - Mapped network drive letters work too, but external/local drives are the
    typical use. Do not unplug drives while Robocopy is running.
  - If files remain on the source, review the log first; do not delete or
    format the source drive until the contents are verified on the
    destination.
