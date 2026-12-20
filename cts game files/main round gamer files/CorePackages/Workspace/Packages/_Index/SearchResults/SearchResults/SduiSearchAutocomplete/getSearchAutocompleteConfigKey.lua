-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchAutocomplete.getSearchAutocompleteConfigKey
-- Decompile time: 0.71 ms

local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")

return function(a1) -- Line: 4; upvalues: HttpService (val), LocalizationService (val); types: a1: string
    return string.format("SearchAutocomplete-%s-%s", HttpService:UrlEncode(LocalizationService.RobloxLocaleId), HttpService:UrlEncode(a1))
end