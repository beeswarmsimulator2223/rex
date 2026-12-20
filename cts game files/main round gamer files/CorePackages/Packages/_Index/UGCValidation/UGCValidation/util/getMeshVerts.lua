-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getMeshVerts
-- Decompile time: 1.73 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent

require(Parent.util.Types)

local pcallDeferred = require(Parent.util.pcallDeferred)

return function(a1, a2) -- Line: 12; upvalues: pcallDeferred (val), UGCValidationService (val)
    local isServer = a2.isServer
    local v1, v2 = pcallDeferred(
        function() -- Line: 18; upvalues: UGCValidationService (upval), a1 (val)
            return UGCValidationService:GetEditableMeshVerts(a1.editableMesh)
        end,
        a2
    )

    if v1 then
        return true, nil, v2
    end

    local v3 = "Failed to read mesh: " .. a1.fullName

    if isServer then
        error(v3)
    end

    return false, {v3}
end