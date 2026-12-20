-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.prefetchGameJoinCardMedia
-- Decompile time: 6.27 ms

local ContentProvider = game:GetService("ContentProvider")
local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local DataHydration = require(Parent.DataHydration)
local DataStatus = DataHydration.DataStatus
local getGameMediaStore = DataHydration.Game.getGameMediaStore
local GameMediaImageType = (require(Parent.DiscoveryTypes)).GameMediaImageType
local Signals = require(Parent.Signals)
local Foundation = require(Parent.Foundation)
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailType = Foundation.Enums.ThumbnailType
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local BannerImageConstants = require(script.Parent.BannerImageConstants)
local FFlagMobileGameJoinCardThumbnail = require(script.Parent.Flags.FFlagMobileGameJoinCardThumbnail)

local function preloadFirstImage(a1)
    -- Line: 36
    -- upvalues: GameMediaImageType (val), BannerImageConstants (val), ContentProvider (val)
    -- types: a1: table?
    local u24

    if not a1 then
        return
    end

    for i, j in a1 do
        if j.assetTypeId == GameMediaImageType.Image and j.imageId then
            u24 = string.format("rbxthumb://type=Asset&id=%s&w=%d&h=%d", tostring(j.imageId), BannerImageConstants.DEFAULT_BANNER_WIDTH, BannerImageConstants.DEFAULT_BANNER_HEIGHT)
            task.spawn(function() -- Line: 48; upvalues: ContentProvider (upval), u24 (val)
                pcall(function() -- Line: 49; upvalues: ContentProvider (upval), u24 (upval)
                    ContentProvider:PreloadAsync({u24})
                end)
            end)

            return
        end
    end
end

local function prefetchUniverseMedia(a1)
    -- Line: 58
    -- upvalues: getGameMediaStore (val), DataStatus (val), preloadFirstImage (val), Signals (val)
    -- types: a1: string
    local u6 = getGameMediaStore(false).getAndFetchGameMedia(a1)
    local v1 = u6.status(false)

    if v1 ~= DataStatus.NotReady then
        if v1 == DataStatus.Ready then
            preloadFirstImage(u6.data(false))
        end

        return
    end

    local u19 = nil
    u19 = (Signals.createEffect(function(a1)
        -- Line: 72
        -- upvalues: u6 (val), DataStatus (upval), u19 (ref), preloadFirstImage (upval)
        local v1 = u6.status(a1)

        if v1 == DataStatus.NotReady then
            return
        end

        if u19 then
            u19()

            u19 = nil
        end

        if v1 == DataStatus.Ready then
            preloadFirstImage(u6.data(false))
        end
    end))
end

local function preloadGameThumbnail(a1, a2)
    -- Line: 89
    -- upvalues: ContentProvider (val), getRbxThumb (val), ThumbnailType (val), ThumbnailSize (val)
    -- types: a1: string, a2: userdata?
    local u3 = a2

    if not u3 then
        u3 = ContentProvider
    end

    local u11 = getRbxThumb(ThumbnailType.GameIcon, a1, ThumbnailSize.Medium)
    task.spawn(function() -- Line: 92; upvalues: u3 (val), u11 (val)
        pcall(function() -- Line: 93; upvalues: u3 (upval), u11 (upval)
            u3:PreloadAsync({u11})
        end)
    end)
end

return function(a1, a2)
    -- Line: 99
    -- upvalues: FFlagMobileGameJoinCardThumbnail (val), ContentProvider (val), getRbxThumb (val), ThumbnailType (val)
    -- upvalues: ThumbnailSize (val), prefetchUniverseMedia (val)
    -- types: a1: table?, a2: userdata?
    local v1

    if not a1 then
        return
    end

    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        if j.universeId and j.universeId ~= "" then
            if FFlagMobileGameJoinCardThumbnail then
                v1 = tostring(j.universeId)
                local u20 = a2

                if not u20 then
                    u20 = ContentProvider
                end

                local u28 = getRbxThumb(ThumbnailType.GameIcon, v1, ThumbnailSize.Medium)
                task.spawn(function() -- Line: 92; upvalues: u20 (val), u28 (val)
                    pcall(function() -- Line: 93; upvalues: u20 (upval), u28 (upval)
                        u20:PreloadAsync({u28})
                    end)
                end)
            end

            prefetchUniverseMedia((tostring(j.universeId)))
        end
    end
end