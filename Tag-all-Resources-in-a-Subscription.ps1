# Change the Subscription ID.
# Change the tag info within the quotes.

Connect-AzAccount
Set-AzContext -SubscriptionId "<SUBSCRIPTION_ID>"

$tags = @{
    "New Tag here, between quotes"
}

Get-AzResource | ForEach-Object {
    Update-AzTag `
        -ResourceId $_.ResourceId `
        -Tag $tags `
        -Operation Merge `
        -ErrorAction SilentlyContinue
}