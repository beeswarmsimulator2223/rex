-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.SduiClientBindingTypes
-- Decompile time: 2.32 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.ServiceContractsProto)
require(Parent.Signals)
require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.SduiErrors)
require(SduiCoreSystem.SduiActionType)
require(SduiCoreSystem.SduiComponentType)
require(SduiCoreSystem.ClientBinding.SduiDataBindingContentType)

return {PropResultCategory = require(SduiCoreSystem.ClientBinding.PropResultCategory)}