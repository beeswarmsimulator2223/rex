-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Flags.GetFStringMomentsEmojiFallbackCatalogJSON
-- Decompile time: 1.23 ms

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")

game:DefineFastString("MomentsEmojiFallbackCatalogJSON", (HttpService:JSONEncode((require(DataHydration.Moments.Util.compiledMomentsEmojiFallbackCatalog)).COMPILED_MOMENTS_EMOJI_FALLBACK_API_PAYLOAD)))

return function() -- Line: 13
    return game:GetFastString("MomentsEmojiFallbackCatalogJSON")
end