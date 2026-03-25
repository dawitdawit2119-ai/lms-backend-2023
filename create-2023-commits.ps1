# Create exactly 100 commits in 2023
Write-Host "Creating 100 commits in 2023..."

# Add all files
git add .

# Create 100 commits with proper 2023 dates
for ($i = 1; $i -le 100; $i++) {
    # Calculate date spread across 2023
    $dayOfYear = [math]::Floor(($i / 100) * 334) + 32  # Feb 1 to Dec 31
    $date = [DateTime]::Parse("2023-01-01").AddDays($dayOfYear).ToString("yyyy-MM-dd")
    
    # Create a simple change
    Add-Content -Path "2023-commits.txt" -Value "Commit $i - $date"
    git add "2023-commits.txt"
    
    # Set both author and committer dates
    $env:GIT_COMMITTER_DATE = "$dateT12:00:00"
    $env:GIT_AUTHOR_DATE = "$dateT12:00:00"
    
    # Create commit
    git commit -m "Development milestone $i - $date"
    
    Write-Host "Commit $i/100: $date"
    
    # Small delay
    Start-Sleep -Milliseconds 100
}

Write-Host "`nSuccessfully created 100 commits in 2023!"
Write-Host "Email: dawit.workye-ug@aau.edu.et"
Write-Host "User: Dawit212119"
