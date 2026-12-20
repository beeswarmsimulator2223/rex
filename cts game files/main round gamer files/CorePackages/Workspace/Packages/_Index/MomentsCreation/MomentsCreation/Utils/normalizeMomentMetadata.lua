-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.normalizeMomentMetadata
-- Decompile time: 0.43 ms

local normalizeValue

function normalizeValue(a1) -- Line: 10; upvalues: normalizeValue (val)
    if typeof(a1) == "EnumItem" then
        return a1.Name
    end

    if typeof(a1) ~= "table" then
        return a1
    end

    local v1 = {}

    for i, j in a1 do
        v1[i] = (normalizeValue(j))
    end

    return v1
end

return normalizeValue