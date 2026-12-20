-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.Stores.buildPlayerLocalizationChoiceUrl
-- Decompile time: 1.08 ms

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local Url = require(Parent.Http).Url
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1) -- Line: 8; upvalues: UrlBuilder (val), Url (val); types: a1: string
    return UrlBuilder.new({
        path = "v1/user-localization-settings/player-choice/{universeId}",
        base = Url.GAME_INTERNATIONALIZATION_URL,
    })({universeId = a1})
end