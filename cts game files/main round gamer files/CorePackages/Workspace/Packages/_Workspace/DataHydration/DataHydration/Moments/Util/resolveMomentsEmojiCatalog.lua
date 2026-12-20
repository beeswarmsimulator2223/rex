-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.resolveMomentsEmojiCatalog
-- Decompile time: 2.86 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.MomentsTypes)

local GetFStringMomentsEmojiFallbackCatalogJSON = require(DataHydration.Moments.Flags.GetFStringMomentsEmojiFallbackCatalogJSON)
local FFlagMomentsEmojiSetsApi = require(DataHydration.Moments.FFlagMomentsEmojiSetsApi)
local FFlagMomentsReactToFeedItemV2 = require(DataHydration.Moments.FFlagMomentsReactToFeedItemV2)
local compiledMomentsEmojiFallbackCatalog = require(DataHydration.Moments.Util.compiledMomentsEmojiFallbackCatalog)
local decodeEmojiSets = require(DataHydration.Moments.Util.decodeEmojiSets)
local hardcodedMomentsEmojis = require(DataHydration.Moments.Util.hardcodedMomentsEmojis)
local parseMomentsEmojiFallbackCatalog = require(DataHydration.Moments.Util.parseMomentsEmojiFallbackCatalog)
local validateMomentsEmojiCatalog = require(DataHydration.Moments.Util.validateMomentsEmojiCatalog)
local u52 = decodeEmojiSets.flattenEmojis((decodeEmojiSets.decodeGetEmojiSetsResponse(compiledMomentsEmojiFallbackCatalog.COMPILED_MOMENTS_EMOJI_FALLBACK_API_PAYLOAD)))

local function resolveFromCachedResponse(a1)
    -- Line: 43
    -- upvalues: validateMomentsEmojiCatalog (val), decodeEmojiSets (val)
    if not validateMomentsEmojiCatalog.isValidCachedGetEmojiSetsResponse(a1) then
        return nil
    end

    return decodeEmojiSets.flattenEmojis(a1)
end

local function resolveFromFString()
    -- Line: 50
    -- upvalues: parseMomentsEmojiFallbackCatalog (val), GetFStringMomentsEmojiFallbackCatalogJSON (val)
    return parseMomentsEmojiFallbackCatalog.parseMomentsEmojiFallbackCatalogJson(GetFStringMomentsEmojiFallbackCatalogJSON())
end

return {
    resolveMomentsEmojiCatalog = function(a1)
        -- Line: 56
        -- upvalues: FFlagMomentsEmojiSetsApi (val), hardcodedMomentsEmojis (val), validateMomentsEmojiCatalog (val)
        -- upvalues: decodeEmojiSets (val), FFlagMomentsReactToFeedItemV2 (val), parseMomentsEmojiFallbackCatalog (val)
        -- upvalues: GetFStringMomentsEmojiFallbackCatalogJSON (val), u52 (val)
        if not FFlagMomentsEmojiSetsApi then
            return {source = "legacy", emojis = hardcodedMomentsEmojis}
        end

        local v1 = if validateMomentsEmojiCatalog.isValidCachedGetEmojiSetsResponse(a1) then
            decodeEmojiSets.flattenEmojis(a1)
        else
            nil

        if v1 ~= nil then
            return {source = "cache", emojis = v1}
        end

        if not FFlagMomentsReactToFeedItemV2 then
            return {source = "legacy", emojis = hardcodedMomentsEmojis}
        end

        local v2 = parseMomentsEmojiFallbackCatalog.parseMomentsEmojiFallbackCatalogJson(GetFStringMomentsEmojiFallbackCatalogJSON())

        if v2 ~= nil then
            return {source = "fstring", emojis = v2}
        end

        return {source = "compiled", emojis = u52}
    end,
    shouldUseLegacyWireStringCatalog = function() -- Line: 35; upvalues: FFlagMomentsEmojiSetsApi (val)
        return not FFlagMomentsEmojiSetsApi
    end,
    shouldUseUuidFallbackCatalog = function() -- Line: 39; upvalues: FFlagMomentsReactToFeedItemV2 (val)
        return FFlagMomentsReactToFeedItemV2
    end,
}