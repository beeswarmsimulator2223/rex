-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.usePageScopeRef
-- Decompile time: 0.84 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local React = require(Parent.React)
local getSduiClientPageScope = require(SduiCoreSystem.ClientBinding.getSduiClientPageScope)

return function(a1) -- Line: 17; upvalues: React (val), getSduiClientPageScope (val); types: a1: string?
    local v1 = React.useRef(nil)

    if a1 and v1.current == nil then
        v1.current = getSduiClientPageScope(a1)
    end

    return v1.current
end