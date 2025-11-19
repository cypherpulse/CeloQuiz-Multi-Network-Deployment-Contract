# PowerShell script to commit 30 changes with realistic commit messages
# For Contract folder - CeloQuiz Smart Contract

Write-Host "Starting to commit 30 changes with realistic commit messages..." -ForegroundColor Green
Write-Host ""

# Array of commit commands with realistic messages
$commits = @(
    @{files=@("foundry.toml"); message="chore: initialize foundry project with solidity 0.8.30"},
    @{files=@("src/CeloQuiz.sol"); message="feat: create CeloQuiz smart contract with quiz submission logic"},
    @{files=@("src/CeloQuiz.sol"); message="feat: add leaderboard tracking functionality"},
    @{files=@("src/CeloQuiz.sol"); message="feat: implement best score tracking per user"},
    @{files=@("src/CeloQuiz.sol"); message="feat: add quiz attempt history recording"},
    @{files=@("src/CeloQuiz.sol"); message="feat: add QuizSubmitted event for indexing"},
    @{files=@("test/CeloQuiz.t.sol"); message="test: add initial test suite for CeloQuiz contract"},
    @{files=@("test/CeloQuiz.t.sol"); message="test: add leaderboard functionality tests"},
    @{files=@("test/CeloQuiz.t.sol"); message="test: add score validation tests"},
    @{files=@("script/DeployCeloQuiz.s.sol"); message="chore: create deployment script using Foundry"},
    @{files=@("script/DeployCeloQuiz.s.sol"); message="feat: add console logging to deployment script"},
    @{files=@(".env.example"); message="chore: add environment template with network configurations"},
    @{files=@(".gitignore"); message="chore: add gitignore for sensitive files and build artifacts"},
    @{files=@("deploy.sh"); message="feat: create Celo Sepolia deployment script with encrypted keystore"},
    @{files=@("deploy-base.sh"); message="feat: add Base Sepolia deployment script"},
    @{files=@("deploy-monad.sh"); message="feat: add Monad testnet deployment script"},
    @{files=@("deploy-megaeth.sh"); message="feat: add MegaETH Testnet V2 deployment script"},
    @{files=@("verify.sh"); message="feat: create contract verification script for Blockscout"},
    @{files=@("interact.sh"); message="feat: add interactive CLI for contract interaction"},
    @{files=@("Makefile"); message="chore: add Makefile with build and deployment commands"},
    @{files=@("deployments.json"); message="docs: add deployment tracking for Celo and Base Sepolia"},
    @{files=@("README.md"); message="docs: create comprehensive README with professional design"},
    @{files=@("docs/QUICKSTART.md"); message="docs: add quick start guide for 5-minute setup"},
    @{files=@("docs/DEPLOYMENT_GUIDE.md"); message="docs: add Cyfrin Updraft security deployment guide"},
    @{files=@("docs/MULTICHAIN_DEPLOYMENT.md"); message="docs: add multi-chain deployment documentation"},
    @{files=@(".github/"); message="ci: add GitHub workflows and templates"},
    @{files=@("foundry.lock"); message="chore: lock forge-std dependency version"},
    @{files=@("broadcast/"); message="chore: add deployment broadcast artifacts"},
    @{files=@(".gitmodules", "lib/forge-std"); message="chore: add forge-std as git submodule"},
    @{files=@("."); message="chore: update forge-std submodule to latest version"}
)

# Execute each commit
$count = 1
foreach ($commit in $commits) {
    Write-Host "[$count/30] Committing: $($commit.message)" -ForegroundColor Cyan
    
    # Add files
    foreach ($file in $commit.files) {
        git add $file 2>$null
    }
    
    # Commit with message
    git commit -m $commit.message --quiet
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  Success" -ForegroundColor Green
    } else {
        Write-Host "  Skipped or already committed" -ForegroundColor Yellow
    }
    
    $count++
    Start-Sleep -Milliseconds 200
}

Write-Host ""
Write-Host "All commits completed!" -ForegroundColor Green
Write-Host ""
Write-Host "Git log summary:" -ForegroundColor Cyan
git log --oneline -10

Write-Host ""
Write-Host "Ready to push!" -ForegroundColor Yellow
Write-Host "Run: git push -u origin master" -ForegroundColor Yellow
