Add-Type -AssemblyName System.Windows.Forms

# Open file selection dialog
$dialog = New-Object System.Windows.Forms.OpenFileDialog
$dialog.Filter = "Power Plans (*.pow)|*.pow"
$dialog.Title = "Select a Power Plan File"

if ($dialog.ShowDialog() -eq "OK") {
    $powFile = $dialog.FileName
    Write-Host "Selected Power Plan: $powFile"

    # Import the power plan
    $importOutput = powercfg -import "$powFile"

    # Extract the GUID from the output
    if ($importOutput -match "([0-9A-Fa-f\-]{36})") {
        $planGUID = $matches[1]
        Write-Host "Imported Power Plan GUID: $planGUID"

        # Set the imported power plan as active
        powercfg -setactive $planGUID
        Write-Host "Power Plan set to: $planGUID"
    } else {
        Write-Host "Power Plan imported, but could not retrieve GUID."
    }
} else {
    Write-Host "No file selected."
}

Pause
