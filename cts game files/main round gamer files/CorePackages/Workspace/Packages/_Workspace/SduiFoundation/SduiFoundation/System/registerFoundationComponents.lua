-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiFoundation.SduiFoundation.System.registerFoundationComponents
-- Decompile time: 1.16 ms

local SduiFoundation = script:FindFirstAncestor("SduiFoundation")
local Parent = SduiFoundation.Parent
local getSduiComponentRegistry = require(Parent.SduiCoreSystem).getSduiComponentRegistry
local getComponentDefinitions = require(SduiFoundation.Components.getComponentDefinitions)

return function() -- Line: 7; upvalues: getSduiComponentRegistry (val), getComponentDefinitions (val)
    getSduiComponentRegistry().registerComponentDefinitions(getComponentDefinitions())
end