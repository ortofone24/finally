$eventData = [Console]::In.ReadToEnd() | ConvertFrom-Json

if ($eventData.stop_hook_active) {
    Write-Output '{}'
    exit 0
}

@{
    decision = "block"
    reason = "Invoke the change-reviewer skill. Delegate the review of all changes since the last commit to a separate AI subagent. Do not review your own changes. Wait for the independent review and save its findings to planning/REVIEW.md before completing the task."
} | ConvertTo-Json -Compress