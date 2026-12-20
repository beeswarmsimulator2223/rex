-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.useRenderGameCollectionItem
-- Decompile time: 10.93 ms

local GameCollections = script:FindFirstAncestor("GameCollections")
local Parent = GameCollections.Parent
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local useBreakpointXOrSmaller = Responsive.useBreakpointXOrSmaller
local GameTile = require(Parent.GameTile)
local GameTileConstants = GameTile.GameTileConstants
local GameTileLayoutType = GameTile.GameTileTypes.GameTileLayoutType
local AppGameTile = GameTile.AppGameTile
local getTileBadgeByPositionConfigFromEntry = GameTile.getTileBadgeByPositionConfigFromEntry
local useTriggerGameTileFeedbackCallbacks = require(GameCollections.useTriggerGameTileFeedbackCallbacks)
local useTriggerFeedback = require(Parent.InteractionFeedback).useTriggerFeedback
local SeeAllTile = require(GameCollections.SeeAllTile)
local useNavigateToGameDetails = require(Parent.GameTile).useNavigateToGameDetails
local GameCollectionItemTypes = (require(Parent.DiscoveryTypes)).GameCollectionItemTypes

require(Parent.HoldToPlay)
require(Parent.VideoUtils)

local FFlagLuaAppContinueSortInstantPlay = require(Parent.SharedFlags).FFlagLuaAppContinueSortInstantPlay
local FFlagLuaAppEnableReportExperience = require(Parent.SharedFlags).FFlagLuaAppEnableReportExperience
local FFlagLuaAppNarrowTileHideRating = require(Parent.SharedFlags).FFlagLuaAppNarrowTileHideRating
local FFlagLuaAppNarrowTileHidePlayerCount = require(Parent.SharedFlags).FFlagLuaAppNarrowTileHidePlayerCount
local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppUsePrevalidatedVideoGamePlayability = require(Parent.SharedFlags).FFlagLuaAppUsePrevalidatedVideoGamePlayability
local FFlagLuaAppSduiGameTileInteractionFeedback = require(Parent.SharedFlags).FFlagLuaAppSduiGameTileInteractionFeedback
local FFlagLuaAppNonSduiStandardTileIarcRatingIcon = (require(Parent.SharedFlags)).FFlagLuaAppNonSduiStandardTileIarcRatingIcon
local GameCollectionItemType = GameCollectionItemTypes.GameCollectionItemType

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27, a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40, a41, a42, a43, a44, a45, a46, a47, a48, a49, a50)
    -- Line: 40
    -- upvalues: usePreferredInput (val), useNavigateToGameDetails (val)
    -- upvalues: FFlagLuaAppSduiGameTileInteractionFeedback (val), useTriggerFeedback (val)
    -- upvalues: useTriggerGameTileFeedbackCallbacks (val), Responsive (val), FFlagLuaAppContinueSortInstantPlay (val)
    -- upvalues: useBreakpointXOrSmaller (val), FFlagLuaAppNarrowTileHideRating (val)
    -- upvalues: FFlagLuaAppNarrowTileHidePlayerCount (val), GameTileConstants (val), GameTileLayoutType (val)
    -- upvalues: React (val), SeeAllTile (val), GameCollectionItemType (val), FFlagLuaAppEnableReportExperience (val)
    -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (val), getTileBadgeByPositionConfigFromEntry (val)
    -- upvalues: AppGameTile (val), FFlagLuaAppNonSduiStandardTileIarcRatingIcon (val)
    -- upvalues: FFlagLuaAppUsePrevalidatedVideoGamePlayability (val)
    -- types: a2: boolean?, a4: boolean?, a5: boolean?, a6: string, a7: boolean?, a8: function, a9: function
    -- types: a10: string?, a11: string?, a12: string?, a13: function?, a14: string?, a15: number?, a16: boolean?
    -- types: a17: string?, a18: boolean?, a19: boolean?, a20: boolean?, a24: number?, a25: number?, a26: boolean?
    -- types: a27: boolean?, a29: function?, a30: number?, a31: boolean?, a32: table?, a33: function?, a34: string?
    -- types: a35: string?, a36: boolean?, a37: boolean?, a38: boolean?, a39: number?, a40: boolean?, a41: string?
    -- types: a42: boolean?, a43: boolean?, a44: boolean?, a45: boolean?, a46: boolean?, a48: boolean?, a49: boolean?
    -- types: a50: string?
    local largeMetadataTextLines
    local v1 = usePreferredInput()
    local u53 = useNavigateToGameDetails()
    local v2 = if not FFlagLuaAppSduiGameTileInteractionFeedback then nil else useTriggerFeedback()
    local v3, v4 = useTriggerGameTileFeedbackCallbacks(if not FFlagLuaAppSduiGameTileInteractionFeedback then nil else v2)
    local u69 = v3
    local u70 = v4
    local u80 = a7

    if u80 then
        u80 = v1 == Responsive.Input.Pointer
    end

    local u87 = if not FFlagLuaAppContinueSortInstantPlay then
        nil
    else
        v1 == Responsive.Input.Touch
    local u96 = true

    if a3 ~= "Wide" then
        u96 = a3 == "Event"
    end

    local v5 = useBreakpointXOrSmaller(Responsive.Keys.Small)
    local u110 = useBreakpointXOrSmaller(Responsive.Keys.XSmall)
    local v6 = FFlagLuaAppNarrowTileHideRating and a45 or FFlagLuaAppNarrowTileHidePlayerCount and a46
    local v7 = v5

    if v7 then
        v7 = false

        if a24 > 0 then
            v7 = not v6
        end
    end

    if not v7 then
        local TileTextLines_2 = GameTileConstants.TileTextLines
        local Narrow_2 = a3 or GameTileLayoutType.Narrow
        largeMetadataTextLines = TileTextLines_2[Narrow_2].metadataTextLines
    else
        local TileTextLines = GameTileConstants.TileTextLines
        local Narrow = a3 or GameTileLayoutType.Narrow
        largeMetadataTextLines = TileTextLines[Narrow].largeMetadataTextLines
    end

    local useCallback = React.useCallback
    local v8 = {
        u96,
        a4,
        a16,
        a5,
        a6,
        a1,
        a2,
        a3,
        a14,
        a8,
        a9,
        a13,
        a10,
        a12,
        a11,
        a15,
        u80,
        a17,
        a18,
        a19,
        a20,
        a24,
        u69,
        u70,
        a21,
        a22,
        a23,
        a25,
        a26,
        a27,
        a28,
        a29,
    }
    local v9 = largeMetadataTextLines
    v8[33] = a30
    v8[34] = v9
    v8[35] = a31
    v8[36] = a32
    v8[37] = a33
    v8[38] = a34
    v8[39] = u110
    v8[40] = a35
    v8[41] = a36
    v8[42] = a37
    v8[43] = if not FFlagLuaAppEnableReportExperience then nil else a38
    v8[44] = u53
    v8[45] = a40
    v8[46] = a44
    v8[47] = if not FFlagLuaAppNarrowTileHideRating then nil else a45
    v8[48] = if not FFlagLuaAppNarrowTileHidePlayerCount then nil else a46
    v8[49] = if not FFlagLuaAppUsePrevalidatedVideoGamePlayability then nil else a48
    v8[50] = a47
    v8[51] = if not FFlagLuaAppContinueSortInstantPlay then nil else a49
    v8[52] = if not FFlagLuaAppContinueSortInstantPlay then nil else a50
    v8[53] = if not FFlagLuaAppContinueSortInstantPlay then nil else u87

    return (useCallback(
        function(a1_2, a2_2, a3_2, a4_2)
            -- Line: 173
            -- upvalues: a15 (val), a13 (val), React (upval), SeeAllTile (upval), GameCollectionItemType (upval)
            -- upvalues: a23 (val), a32 (val), a30 (val), a39 (val), a21 (val), a22 (val), a14 (val), a12 (val)
            -- upvalues: a11 (val), a1 (val), a16 (val), a3 (val), u80 (val), a18 (val), a8 (val), a9 (val), a10 (val)
            -- upvalues: a29 (val), u53 (val), a6 (val), a24 (val), a34 (val), a33 (val), a35 (val), a36 (val)
            -- upvalues: a37 (val), FFlagLuaAppEnableReportExperience (upval), a38 (val), a31 (val), a47 (val)
            -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (upval), a28 (val)
            -- upvalues: getTileBadgeByPositionConfigFromEntry (upval), AppGameTile (upval), a4 (val), a5 (val)
            -- upvalues: u96 (val), a2 (val), a17 (val), a19 (val), a20 (val), u69 (ref), u70 (ref)
            -- upvalues: FFlagLuaAppNonSduiStandardTileIarcRatingIcon (upval), a25 (val), largeMetadataTextLines (ref)
            -- upvalues: a26 (val), a27 (val), u110 (val), a40 (val), a44 (val), FFlagLuaAppNarrowTileHideRating (upval)
            -- upvalues: a45 (val), FFlagLuaAppNarrowTileHidePlayerCount (upval), a46 (val)
            -- upvalues: FFlagLuaAppUsePrevalidatedVideoGamePlayability (upval), a48 (val)
            -- upvalues: FFlagLuaAppContinueSortInstantPlay (upval), a49 (val), a50 (val), u87 (val)
            -- types: a2_2: number, a4_2: number?
            if a15 and a2_2 == a15 and a13 then
                return (React.createElement(
                    SeeAllTile,
                    {onActivated = a13, size = a3_2, layoutOrder = a2_2}
                )), GameCollectionItemType.SeeAllTile
            end

            local v1 = nil

            if a23 then
                v1 = a23(a2_2)
            end

            local v2 = a32 and a32[a1_2.universeId]
            local v3 = if not a30 then nil else a30 + a2_2

            if a1_2.customRenderFunction then
                return a1_2.customRenderFunction({
                    item = a1_2,
                    index = a2_2,
                    itemSize = a3_2,
                    rowNum = a4_2,
                    zIndex = -a2_2,
                    maxItemIndex = a39,
                    SelectionOrder = v3,
                    isDisabled = v1,
                    onSelectionGained = a21,
                    onSelectionLost = a22,
                    topicId = a14,
                    source = a12,
                    referralSource = a11,
                    playerCountStyle = a1,
                    hideGameStats = a16,
                    gameTileLayoutType = a3,
                    hoverTileEnabled = u80,
                    isContained = a18,
                    reportGameDetailOpened = a8,
                    reportExperienceLaunched = a9,
                    launchExperienceEventContext = a10,
                    onPeekViewClosed = a29,
                    navigateToGameDetails = u53,
                    impressionsTag = a6,
                    textSizeOffset = a24,
                    appPage = a34,
                    setGameHidden = a33,
                    isHidden = v2,
                    sponsoredUserCohort = a35,
                    enableSponsoredFeedback = a36,
                    enableReportAd = a37,
                    enableReportExperience = if not FFlagLuaAppEnableReportExperience then nil else a38,
                    enableExplicitFeedback = a31,
                    videoPlaybackContext = a47,
                    videoAnalytics = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else a28,
                })
            end

            local v4 = getTileBadgeByPositionConfigFromEntry(a1_2)
            local createElement_2 = React.createElement
            local v5 = {
                Size = a3_2,
                entry = a1_2,
                layoutOrder = a2_2,
                ZIndex = -a2_2,
                reportGameDetailOpened = a8,
                reportExperienceLaunched = a9,
                index = a2_2,
                friendFooterEnabled = a4,
                showFriendActivity = a5,
                impressionsTag = a6,
                useGridTile = u96,
                playerCountStyle = a1,
                isSponsoredFooterAllowed = a2,
                gameTileLayoutType = a3,
                useHoverTile = u80,
                topicId = a14,
                launchExperienceEventContext = a10,
                referralSource = a11,
                source = a12,
                rowNum = a4_2,
                navigateToGameDetails = u53,
                hideGameStats = a16,
                playButtonStyle = a17,
                isContained = a18,
                hideTitle = a19,
                hideMetadata = a20,
                onGuiStateChanged = u69,
                onActivated = u70,
                isDisabled = v1,
                onSelectionGained = a21,
                onSelectionLost = a22,
            }
            v5.isHoldToPlayEnabled = if not FFlagLuaAppNonSduiStandardTileIarcRatingIcon then
                nil
            else
                a21 ~= nil
            v5.textSizeOffset = a24
            v5.contentTextLineCount = a25
            v5.metadataTextLineCount = largeMetadataTextLines
            v5.useExperienceTileMetadata = a26
            v5.forceHideAgeRatings = a27
            v5.videoAnalytics = a28
            v5.onPeekViewClosed = a29
            v5.SelectionOrder = v3
            v5.enableExplicitFeedback = a31
            v5.setGameHidden = a33
            v5.appPage = a34
            v5.isHidden = v2
            v5.isNarrowScreenXSmall = u110
            v5.sponsoredUserCohort = a35
            v5.enableSponsoredFeedback = a36
            v5.enableReportAd = a37
            v5.enableReportExperience = if not FFlagLuaAppEnableReportExperience then nil else a38
            v5.isSponsoredRatingFooterAllowed = a40
            v5.badgeOverride = v4
            v5.compactMetadataFormat = a44
            v5.hideRating = if not FFlagLuaAppNarrowTileHideRating then nil else a45
            v5.hidePlayerCount = if not FFlagLuaAppNarrowTileHidePlayerCount then nil else a46
            v5.hasPrevalidatedVideoGamePlayability = if not FFlagLuaAppUsePrevalidatedVideoGamePlayability then
                nil
            else
                a48
            v5.videoPlaybackContext = a47
            v5.enableInstantPlay = if not FFlagLuaAppContinueSortInstantPlay then nil else a49
            v5.instantPlayTreatment = if not FFlagLuaAppContinueSortInstantPlay then nil else a50
            v5.isTouchPreferredInput = if not FFlagLuaAppContinueSortInstantPlay then nil else u87

            return (createElement_2(AppGameTile, v5)), GameCollectionItemType.GameTile
        end,
        v8
    ))
end