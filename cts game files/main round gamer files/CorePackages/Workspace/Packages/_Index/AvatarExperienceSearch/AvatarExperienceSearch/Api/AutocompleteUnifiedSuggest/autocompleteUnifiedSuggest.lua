-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Api.AutocompleteUnifiedSuggest.autocompleteUnifiedSuggest
-- Decompile time: 1.04 ms

local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")
local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local getAutocompleteLocale = require(AvatarExperienceSearch.Utils.getAutocompleteLocale)
local FStringApisCdnUrl = require(Parent.SharedFlags).FStringApisCdnUrl
local FStringAXUnifiedAutocompleteVariant = (require(Parent.AvatarExperienceFlags)).FStringAXUnifiedAutocompleteVariant

return function(a1, a2)
    -- Line: 33
    -- upvalues: FStringApisCdnUrl (val), getAutocompleteLocale (val), LocalizationService (val), HttpService (val)
    -- upvalues: FStringAXUnifiedAutocompleteVariant (val)
    local v1 = string.format("%sunified-autocomplete-service/v2/%s/suggest", FStringApisCdnUrl, "avatar")
    local v2 = getAutocompleteLocale(LocalizationService.RobloxLocaleId)
    local v3 = "?prefix=" .. (HttpService:UrlEncode(a2)) .. "&locale=" .. HttpService:UrlEncode(v2)

    if FStringAXUnifiedAutocompleteVariant ~= "" then
        v3 = v3 .. "&variant=" .. HttpService:UrlEncode(FStringAXUnifiedAutocompleteVariant)
    end

    return a1(
        v1 .. v3,
        "GET",
        {timeout = 5000}
    )
end