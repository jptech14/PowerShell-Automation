# Export the file name of a folder.
# Export the file names of a folder to CSV format.
# Define the folder path and CSV output file
$FolderPath = "C:\Your\Folder\Path"
$CsvOutputFile = "C:\Your\Output\file_list.csv"

# Export file details to a CSV file
Get-ChildItem -Path $FolderPath -File |
Select-Object Name, FullName, Length, LastWriteTime |
Export-Csv -Path $CsvOutputFile -NoTypeInformation

Write-Host "File list exported to $CsvOutputFile"
