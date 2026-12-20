-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.isStringPhone
-- Decompile time: 0.49 ms

return function(a1) -- Line: 1; types: a1: string?
    if a1 and a1 ~= "" then
        assert(a1, "")

        local v1 = string.find(a1, "^%+*[%d%-%s%.%(%)]+$") ~= nil
        local v2 = #a1:gsub("[^%d]", "") >= 6

        return v1 and v2
    end

    return false
end