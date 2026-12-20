-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Analytics.useSocialCarouselUnifiedLogging
-- Decompile time: 5.93 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local RoactUtils = require(Parent.RoactUtils)
local CollectionViews = require(Parent.CollectionViews)
local UnifiedLogging = require(Parent.UnifiedLogging)
local Impressions = require(Parent.Impressions)
local SharedFlags = require(Parent.SharedFlags)
local Tile = require(SocialCarousel.Common.Enums).Tile
local TopicContentsReducer = (require(Parent.TopicContentsRodux)).TopicContentsReducer
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useCollectionImpressionsSignal = CollectionViews.useCollectionImpressionsSignal
local ScreenSizeImpressionsTracker = Impressions.ScreenSizeImpressionsTracker
local FrameBoundsImpressionsTracker = Impressions.FrameBoundsImpressionsTracker
local ImpressionsTagUtility = Impressions.ImpressionsTagUtility
local SendItemImpressions = UnifiedLogging.SendItemImpressions
local FFlagLuaAppHomeFriendsRemoveItemImpressions = SharedFlags.FFlagLuaAppHomeFriendsRemoveItemImpressions
local FFlagLuaAppUseFrameBoundsImpressions = SharedFlags.FFlagLuaAppUseFrameBoundsImpressions

return function(a1, a2, a3, a4, a5)
    -- Line: 31
    -- upvalues: useCollectionImpressionsSignal (val), React (val), FFlagLuaAppHomeFriendsRemoveItemImpressions (val)
    -- upvalues: Cryo (val), Tile (val), SendItemImpressions (val), useSelector (val), TopicContentsReducer (val)
    -- upvalues: ImpressionsTagUtility (val), FFlagLuaAppUseFrameBoundsImpressions (val)
    -- upvalues: FrameBoundsImpressionsTracker (val), ScreenSizeImpressionsTracker (val)
    -- types: a3: table?, a5: table
    if a4 and a4.tiles and a3 then
        local u8, v1 = useCollectionImpressionsSignal(a3.scrollViewPositionChangedSignal)
        local useCallback = React.useCallback
        local v2 = {}
        local tiles = a4.tiles
        local appPage = a3.appPage
        local sortIndex = a3.sortIndex
        local sortId = a3.sortId
        local impressionTag = a3.impressionTag
        local skipItemImpressionsLog = if not FFlagLuaAppHomeFriendsRemoveItemImpressions then
            nil
        else
            a3.skipItemImpressionsLog
        v2[1] = a2
        v2[2] = a1
        v2[3] = tiles
        v2[4] = appPage
        v2[5] = sortIndex
        v2[6] = sortId
        v2[7] = impressionTag
        v2[8] = skipItemImpressionsLog
        local u35 = useCallback(
            function(a1_2)
                -- Line: 46
                -- upvalues: FFlagLuaAppHomeFriendsRemoveItemImpressions (upval), a3 (val), Cryo (upval), a4 (val)
                -- upvalues: Tile (upval), SendItemImpressions (upval), a2 (val), a1 (val)
                if FFlagLuaAppHomeFriendsRemoveItemImpressions and a3.skipItemImpressionsLog then
                    return
                end

                local v1 = Cryo.Dictionary.map(
                    a4.tiles,
                    function(a1) -- Line: 51; upvalues: Cryo (upval), Tile (upval)
                        return Cryo.Dictionary.join(
                            a1,
                            {isFriend = a1.tileType == Tile.Friend}
                        )
                    end
                )
                SendItemImpressions.sendFromFriendsCarousel(a2, a1, a1_2, v1, a3.appPage, a3.sortIndex, a3.sortId, a3.impressionTag)
            end,
            v2
        )
        local u39 = useSelector(function(a1) -- Line: 78; upvalues: a3 (val), TopicContentsReducer (upval)
            if not a3.sortId then
                return nil
            end

            return a1.Personalization
                and a1.Personalization[TopicContentsReducer.key]
                    and a1.Personalization[TopicContentsReducer.key][a3.sortId]
                        and a1.Personalization[TopicContentsReducer.key][a3.sortId].updatedTimestamp
        end)
        local v3 = {u39}

        React.useEffect(
            function() -- Line: 89; upvalues: u39 (val), a5 (val)
                if u39 then
                    a5.current = u39
                end
            end,
            v3
        )

        local useCallback_2 = React.useCallback
        v3 = {a3.impressionTag}
        v2 = useCallback_2(
            function(a1, a2) -- Line: 95; upvalues: ImpressionsTagUtility (upval), a3 (val)
                ImpressionsTagUtility.AddTag(a1, a3.impressionTag, a2)
                return function() -- Line: 98; upvalues: ImpressionsTagUtility (upval), a1 (val), a3 (upval), a2 (val)
                    ImpressionsTagUtility.RemoveTag(a1, a3.impressionTag, a2)
                end
            end,
            v3
        )
        local useCallback_3 = React.useCallback
        local v4 = {a3.impressionTag, u8, a3.appPage, u35}

        return {
            onCollectionViewabilityChanged = v1,
            tagTileForImpressions = v2,
            renderImpressionsTrackerComponent = useCallback_3(
                function(a1)
                    -- Line: 106
                    -- upvalues: React (upval), FFlagLuaAppUseFrameBoundsImpressions (upval)
                    -- upvalues: FrameBoundsImpressionsTracker (upval), ScreenSizeImpressionsTracker (upval), a3 (val)
                    -- upvalues: u8 (val), u35 (val), a5 (val)
                    return React.createElement(
                        if not FFlagLuaAppUseFrameBoundsImpressions then ScreenSizeImpressionsTracker else FrameBoundsImpressionsTracker,
                        {
                            pageContext = a3.appPage,
                            parentRef = a1,
                            impressionsTag = a3.impressionTag,
                            scrollViewPositionChangedSignal = u8,
                            sendImpressions = u35,
                            dataUpdatedTimestamp = a5.current,
                        }
                    )
                end,
                v4
            ),
        }
    end

    return nil
end