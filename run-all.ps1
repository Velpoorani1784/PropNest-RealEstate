# run-all.ps1
# PowerShell script to run all PropNest microservices

Write-Host "Starting PropNest Microservices Integration..." -ForegroundColor Green

# 1. Start Eureka Server
Write-Host "Starting Eureka Server on port 8761..." -ForegroundColor Cyan
Start-Process -FilePath "powershell" -ArgumentList "-NoExit -Command `".\mvnw.cmd spring-boot:run`"" -WorkingDirectory "c:\Project RealEstate\RealEstate\eureka-server" -WindowStyle Normal

Write-Host "Waiting 12 seconds for Eureka Server to initialize..." -ForegroundColor Yellow
Start-Sleep -Seconds 12

# 2. Start API Gateway
Write-Host "Starting API Gateway on port 8000..." -ForegroundColor Cyan
Start-Process -FilePath "powershell" -ArgumentList "-NoExit -Command `".\mvnw.cmd spring-boot:run`"" -WorkingDirectory "c:\Project RealEstate\RealEstate\api-gateway" -WindowStyle Normal

# 3. Start all microservices
$services = @(
    @{ name = "iam-service (8083)"; dir = "module 1\module 1\pod2-propNest" },
    @{ name = "property-service (8085)"; dir = "module 2\module 2\pod2-propNest" },
    @{ name = "tenant-service (8089)"; dir = "module 3\module 3\pod2-propNest (1)\pod2-propNest" },
    @{ name = "rent-service (8084)"; dir = "module 4\module 4\pod2-propNest" },
    @{ name = "maintenance-service (8086)"; dir = "module 5\module 5\maintenanceFacility\pod2-propNest" },
    @{ name = "inspection-service (8087)"; dir = "module 6\module 6\Inspection_and_Compliance" },
    @{ name = "analytics-service (8088)"; dir = "module 7\module 7\pod2-propNest 2 (1)\pod2-propNest" },
    @{ name = "notification-service (8081)"; dir = "module 8\module 8\pod2-propNest" }
)

foreach ($service in $services) {
    Write-Host "Starting $($service.name)..." -ForegroundColor Cyan
    Start-Process -FilePath "powershell" -ArgumentList "-NoExit -Command `".\mvnw.cmd spring-boot:run`"" -WorkingDirectory "c:\Project RealEstate\RealEstate\$($service.dir)" -WindowStyle Normal
    Start-Sleep -Seconds 2
}

Write-Host "All processes started in separate windows!" -ForegroundColor Green
Write-Host "Check Eureka dashboard at http://localhost:8761 to verify registration." -ForegroundColor Green
Write-Host "Call services through API Gateway at http://localhost:8000/" -ForegroundColor Green
