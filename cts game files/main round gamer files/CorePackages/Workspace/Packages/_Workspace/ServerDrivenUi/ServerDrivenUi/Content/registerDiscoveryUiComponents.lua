-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.registerDiscoveryUiComponents
-- Decompile time: 5.28 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local getSduiComponentRegistry = (require(Parent.SduiCoreSystem)).getSduiComponentRegistry
local SduiComponentDefinitions = require(ServerDrivenUi.System.SduiComponentDefinitions)

return function() -- Line: 15; upvalues: SduiComponentDefinitions (val), getSduiComponentRegistry (val)
    local _registeredComponents = (SduiComponentDefinitions.new())._registeredComponents
    getSduiComponentRegistry().registerComponentDefinitions(_registeredComponents)
end