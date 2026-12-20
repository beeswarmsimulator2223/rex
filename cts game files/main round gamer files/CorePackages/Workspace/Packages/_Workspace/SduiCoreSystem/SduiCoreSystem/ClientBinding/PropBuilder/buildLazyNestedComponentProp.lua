-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.buildLazyNestedComponentProp
-- Decompile time: 0.80 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.Signals)
require(Parent.ServiceContractsProto)
require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)

local buildNestedComponentProp = require(SduiCoreSystem.ClientBinding.PropBuilder.buildNestedComponentProp)

return function(a1, a2, a3, a4, a5, a6) -- Line: 30; upvalues: buildNestedComponentProp (val); types: a1: string
    return buildNestedComponentProp(a1, a2, a3, a4, a5, a6, true)
end