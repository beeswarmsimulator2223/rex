-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.isCanonicalNonzeroUuid
-- Decompile time: 0.76 ms

return function(a1) -- Line: 5
    if type(a1) == "string"
        and a1 ~= "00000000-0000-0000-0000-000000000000"
        and a1 == string.lower(a1) then
        return string.match(a1, "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$")
            ~= nil
    end

    return false
end