$location = "germanywestcentral"
$resourceGroupName = "mate-azure-task-15"
$virtualNetworkName = "todoapp"
$vnetAddressPrefix = "10.20.30.0/24"

$webSubnetName = "webservers"
$webSubnetAddressPrefix = "10.20.30.0/26"

$dbSubnetName = "database"
$dbSubnetAddressPrefix = "10.20.30.64/26"

$mngSubnetName = "management"
$mngSubnetAddressPrefix = "10.20.30.128/26"

# Resource group
New-AzResourceGroup -Name $resourceGroupName -Location $location

# Subnet configs
$webSubnet = New-AzVirtualNetworkSubnetConfig -Name $webSubnetName -AddressPrefix $webSubnetAddressPrefix
$dbSubnet  = New-AzVirtualNetworkSubnetConfig -Name $dbSubnetName  -AddressPrefix $dbSubnetAddressPrefix
$mngSubnet = New-AzVirtualNetworkSubnetConfig -Name $mngSubnetName -AddressPrefix $mngSubnetAddressPrefix

# Virtual network with subnets
New-AzVirtualNetwork `
    -Name $virtualNetworkName `
    -ResourceGroupName $resourceGroupName `
    -Location $location `
    -AddressPrefix $vnetAddressPrefix `
    -Subnet $webSubnet, $dbSubnet, $mngSubnet