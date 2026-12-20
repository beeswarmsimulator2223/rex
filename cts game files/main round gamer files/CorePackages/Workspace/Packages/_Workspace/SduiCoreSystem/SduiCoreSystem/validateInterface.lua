-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.validateInterface
-- Decompile time: 0.82 ms

local Parent = (script:FindFirstAncestor("SduiCoreSystem")).Parent
local t = require(Parent.t)

return function(a1, a2, a3) -- Line: 11; upvalues: t (val); types: a1: table, a2: table, a3: boolean?
    if a3 == nil then
        a3 = true
    end

    return (if not a3 then t.strictInterface(a2) else t.interface(a2))(a1)
end