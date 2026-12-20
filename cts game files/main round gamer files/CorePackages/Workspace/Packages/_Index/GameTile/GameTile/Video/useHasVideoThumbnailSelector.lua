-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Video.useHasVideoThumbnailSelector
-- Decompile time: 2.72 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local GameInfosReducer = require(Parent.GameInfosRodux).GameInfosReducer
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local getGameTileLayoutData = require(GameTile.getGameTileLayoutData)
local getLayoutDataVideo = require(GameTile.getLayoutDataVideo)
local FFlagLuaAppHomeMomentVideoFallback = (require(Parent.SharedFlags)).FFlagLuaAppHomeMomentVideoFallback

return function(a1, a2)
    -- Line: 13
    -- upvalues: useSelector (val), GameInfosReducer (val), getGameTileLayoutData (val)
    -- upvalues: FFlagLuaAppHomeMomentVideoFallback (val), getLayoutDataVideo (val)
    -- types: a1: string, a2: string?
    local v1 = getGameTileLayoutData(
        useSelector(function(a1_2) -- Line: 14; upvalues: GameInfosReducer (upval), a1 (val)
            return a1_2.Personalization[GameInfosReducer.key][a1]
        end),
        a2
    )

    if not FFlagLuaAppHomeMomentVideoFallback then
        return (v1 and v1.primaryMediaAsset and v1.primaryMediaAsset.wideVideoAssetId) ~= nil
    end

    local v2 = getLayoutDataVideo(v1)
    local v3 = false

    if v2 ~= nil then
        v3 = v2.assetId ~= nil
    end

    return v3
end