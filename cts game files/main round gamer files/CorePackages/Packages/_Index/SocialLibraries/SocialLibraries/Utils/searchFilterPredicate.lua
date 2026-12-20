-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Utils.searchFilterPredicate
-- Decompile time: 0.32 ms

return function(a1, a2) -- Line: 1
    if a1 and a1 ~= "" then
        return string.find(string.lower(a2), string.lower(a1), 1, true) ~= nil
    end

    return true
end