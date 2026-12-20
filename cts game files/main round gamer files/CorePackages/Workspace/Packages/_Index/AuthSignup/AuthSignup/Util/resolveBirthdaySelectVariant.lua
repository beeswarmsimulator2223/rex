-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Util.resolveBirthdaySelectVariant
-- Decompile time: 1.37 ms

local function getManualSelectVariant(a1, a2) -- Line: 14; types: a1: number, a2: number?
    if a1 >= 0 then
        return a1
    end

    return a2 or 0
end

return function(a1, a2, a3, a4) -- Line: 21; types: a1: boolean, a2: number, a3: number?, a4: number?
    local v1 = if not (a2 >= 0) then a3 or 0 else a2
    return a1 and (a4 or 1) <= v1
end