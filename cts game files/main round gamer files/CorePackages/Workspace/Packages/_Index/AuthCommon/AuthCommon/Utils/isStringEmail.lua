-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.isStringEmail
-- Decompile time: 0.32 ms

return function(a1) -- Line: 2; types: a1: string?
    if a1 and a1 ~= "" then
        assert(a1, "")
        return string.find(a1, "^.+@.+%..+$") ~= nil
    end

    return false
end