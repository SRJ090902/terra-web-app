# scripts/setup.ps1
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "🚀 Cloud Web App - Setup Script" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

# Check if we're in the right directory
if (-not (Test-Path "environments/dev")) {
    Write-Host "❌ Please run this script from the project root directory" -ForegroundColor Red
    exit 1
}

# Set environment variables
$env:AWS_PROFILE = "terraform"
$env:TF_VAR_environment = "dev"

Write-Host "✅ Environment variables set:" -ForegroundColor Green
Write-Host "   AWS_PROFILE = $env:AWS_PROFILE"
Write-Host "   TF_VAR_environment = $env:TF_VAR_environment"
Write-Host ""

# Navigate to dev environment
Set-Location environments/dev

Write-Host "📍 Now in: $(Get-Location)" -ForegroundColor Yellow
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Green
Write-Host "1. Copy terraform.tfvars.example to terraform.tfvars" -ForegroundColor White
Write-Host "2. Run: terraform init" -ForegroundColor White
Write-Host "3. Run: terraform plan" -ForegroundColor White
Write-Host "4. Run: terraform apply" -ForegroundColor White
Write-Host ""
Write-Host "To destroy everything when done:" -ForegroundColor Red
Write-Host "   terraform destroy" -ForegroundColor White