-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getEditableMeshFromContext
-- Decompile time: 0.64 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local getEditableInstanceFromContext = require(Parent.util.getEditableInstanceFromContext)

return function(a1, a2, a3)
    -- Line: 6
    -- upvalues: getEditableInstanceFromContext (val)
    -- types: a1: userdata, a2: string
    local v1, v2 = getEditableInstanceFromContext(a1, a2, a3.editableMeshes, a3)

    if not v1 then
        return false
    end

    return true, v2
end