-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.buildHomePromptClientAttributes
-- Decompile time: 0.76 ms

return function(a1) -- Line: 10; types: a1: table?
    local AppStorageService = a1 or game:GetService("AppStorageService")
    local v1 = {}
    local success, err = pcall(AppStorageService.GetItem, AppStorageService, "KidsAccountHasResetToDefaultTheme")

    if success and typeof(err) == "string" and err ~= "" then
        v1.KidsAccountHasResetToDefaultTheme = err
    end

    return v1
end