-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Utils.parseUserAllowList
-- Decompile time: 0.65 ms

return function(a1, a2) -- Line: 7; types: a1: string?, a2: number
    if a1 and a1 ~= "" then
        local v1

        for i, j in string.split(a1, ",") do
            v1 = j:match("^%s*(.-)%s*$")

            if v1 and tonumber(v1) == a2 then
                return true
            end
        end

        return false
    end

    return false
end