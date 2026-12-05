$location = "eastus" # any region that is available in your Azure subscription
$resourceGroupName = "mate-azure-task-15"

$virtualNetworkName = "todoapp"
$vnetAddressPrefix = "10.20.30.0/24"
$webSubnetName = "webservers"
$webSubnetIpRange = "???" # <- calculate subnet ip address range 
$dbSubnetName = "database"
$dbSubnetIpRange = "???" # <- calculate subnet ip address range 
$mngSubnetName = "management"
$mngSubnetIpRange = "???" # <- calculate subnet ip address range 

Write-Host "Creating a resource group $resourceGroupName ..."
New-AzResourceGroup -Name $resourceGroupName -Location $location

Write-Host "Creating a virtual network ..."
# write your code here ->


$webSubnet = New-AzVirtualNetworkSubnetConfig -Name "webservers" -AddressPrefix "10.20.30.0/26"
$dbSubnet = New-AzVirtualNetworkSubnetConfig -Name "database" -AddressPrefix "10.20.30.64/26"
$mgmtSubnet = New-AzVirtualNetworkSubnetConfig -Name "management" -AddressPrefix "10.20.30.128/26"


New-AzVirtualNetwork `
    -Name "todoapp" `
    -ResourceGroupName "mate-azure-task-15" `
    -Location "eastus" `
    -AddressPrefix "10.20.30.0/24" `
    -Subnet $webSubnet, $dbSubnet, $mgmtSubnet
