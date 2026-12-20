-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.parseMomentsEmojiFallbackCatalog
-- Decompile time: 1.21 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("DataHydration")).Parent

require(Parent.MomentsTypes)

local decodeEmojiSets = require(script.Parent.decodeEmojiSets)
local validateMomentsEmojiCatalog = require(script.Parent.validateMomentsEmojiCatalog)

return {
    parseMomentsEmojiFallbackCatalogJson = function(a1)
        -- Line: 13
        -- upvalues: HttpService (val), validateMomentsEmojiCatalog (val), decodeEmojiSets (val)
        -- types: a1: string
        if a1 == "" then
            return nil
        end

        local success, err = pcall(HttpService.JSONDecode, HttpService, a1)

        if success and validateMomentsEmojiCatalog.isValidGetEmojiSetsResponseShape(err) then
            return decodeEmojiSets.flattenEmojis(decodeEmojiSets.decodeGetEmojiSetsResponse(err))
        end

        return nil
    end,
}