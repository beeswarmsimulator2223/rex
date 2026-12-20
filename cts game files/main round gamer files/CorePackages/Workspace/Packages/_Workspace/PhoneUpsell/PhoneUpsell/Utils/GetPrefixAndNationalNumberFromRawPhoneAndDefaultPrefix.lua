-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Utils.GetPrefixAndNationalNumberFromRawPhoneAndDefaultPrefix
-- Decompile time: 0.93 ms

return function(a1, a2) -- Line: 1; types: a1: string, a2: string
    local v1 = a1:gsub("%D", "")
    local v2 = a2:gsub("%D", "")

    if string.find(v1, v2) == 1 then
        return a2, (string.sub(v1, (string.len(v2)) + 1))
    end

    return a2, v1
end