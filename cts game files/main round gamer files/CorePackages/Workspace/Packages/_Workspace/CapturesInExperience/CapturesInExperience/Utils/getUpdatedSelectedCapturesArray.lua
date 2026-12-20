-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.getUpdatedSelectedCapturesArray
-- Decompile time: 0.80 ms

function getUpdatedSelectedCapturesArray(a1, a2) -- Line: 1
    local v1 = {}
    local v2 = false

    for i, v in ipairs(a1) do
        if v ~= a2 then
            table.insert(v1, v)
        else
            v2 = true
        end
    end

    if not v2 then
        table.insert(v1, a2)
    end

    return v1
end

return getUpdatedSelectedCapturesArray