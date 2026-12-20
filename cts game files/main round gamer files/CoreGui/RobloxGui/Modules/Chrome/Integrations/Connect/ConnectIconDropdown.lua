-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.Connect.ConnectIconDropdown
-- Decompile time: 1.16 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local Service = require(Chrome.Service)
local IntegrationIds = (require(CorePackages.Workspace.Packages.InExperienceSideSheet)).Constants.IntegrationIds
local registerConnectIntegration = require(script.Parent.registerConnectIntegration)
local v1 = nil

if require(script.Parent.isConnectDropdownEnabled)() then
    v1 = registerConnectIntegration(IntegrationIds.ConnectDropdown, Service.AvailabilitySignal.Available)
end

return v1