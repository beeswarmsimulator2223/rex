-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FormFactor.FormFactor.FormFactorReducer
-- Decompile time: 0.59 ms

local FormFactor = require(script.Parent.FormFactor)
local SetFormFactor = require(script.Parent.SetFormFactor)

return function(a1, a2) -- Line: 6; upvalues: FormFactor (val), SetFormFactor (val)
    local v1 = a1 or FormFactor.UNKNOWN

    if a2.type == SetFormFactor.name then
        return a2.formFactor
    end

    return v1
end