-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.toEconomyCurrencyUrl
-- Decompile time: 0.44 ms

return function(a1) -- Line: 3; types: a1: string
    return string.gsub(string.gsub(string.gsub(a1:lower(), "/m.", "/www."), "http:", "https:"), "https://www.", "https://economy.")
        .. "v1/user/currency"
end