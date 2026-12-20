-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.buildNestedComponentListProp
-- Decompile time: 1.86 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local buildLazyNestedComponentListProp = require(SduiCoreSystem.ClientBinding.PropBuilder.buildLazyNestedComponentListProp)
local PropResultCategory = (require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)).PropResultCategory

return function(...) -- Line: 15; upvalues: buildLazyNestedComponentListProp (val), PropResultCategory (val)
    return buildLazyNestedComponentListProp(...), PropResultCategory.NestedComponentConfigListPropSignal
end