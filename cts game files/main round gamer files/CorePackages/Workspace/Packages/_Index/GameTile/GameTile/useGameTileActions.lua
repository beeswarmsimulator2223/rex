-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.useGameTileActions
-- Decompile time: 12.05 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local CentralOverlay = require(Parent.CentralOverlay)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local Loggers = require(Parent.Loggers)
local React = require(Parent.React)
local RoactServiceTags = require(Parent.RoactServiceTags)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local SharedFlags = require(Parent.SharedFlags)
local AbuseVector = require(Parent.GenericAbuseReporting.AbuseVector)
local OpenDynamicAbuseReport = require(Parent.GenericAbuseReporting.OpenDynamicAbuseReport)
local activateGameNotInterested = require(GameTile.activateGameNotInterested)
local TileOverflowMenuItems = (require(GameTile.GameTileConstants)).TileOverflowMenuItems
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local IconName = Foundation.Enums.IconName
local useLocalization = Localization.Hooks.useLocalization
local flaggedMutedError = Loggers.flaggedMutedError
local RoactNetworking = RoactServiceTags.RoactNetworking
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local useRoactService = RobloxAppHooks.useRoactService
local FFlagLuaAppEnableReportExperience = SharedFlags.FFlagLuaAppEnableReportExperience
local FFlagAddThumbnailSelectorReport = SharedFlags.FFlagAddThumbnailSelectorReport
local FFlagLuaAppEnableNxMRoduxApportioning = SharedFlags.FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppContinueSortInstantPlay = SharedFlags.FFlagLuaAppContinueSortInstantPlay
local FFlagLuaAppNotInterestedMobileSnackbar = SharedFlags.FFlagLuaAppNotInterestedMobileSnackbar

return function(a1, a2)
    -- Line: 62
    -- upvalues: useDispatch (val), useRoactService (val), RoactNetworking (val), useLocalization (val)
    -- upvalues: FFlagLuaAppEnableReportExperience (val), FFlagLuaAppContinueSortInstantPlay (val)
    -- upvalues: FFlagLuaAppNotInterestedMobileSnackbar (val), React (val), TileOverflowMenuItems (val)
    -- upvalues: activateGameNotInterested (val), SetCentralOverlay (val), CentralOverlayType (val)
    -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (val), flaggedMutedError (val), OpenDynamicAbuseReport (val)
    -- upvalues: AbuseVector (val), CloseCentralOverlay (val), FFlagAddThumbnailSelectorReport (val), IconName (val)
    -- types: a1: table, a2: function?
    local u114, u44
    local u3 = useDispatch()
    local u6 = useRoactService(RoactNetworking)
    local u27 = useLocalization({
        notInterested = "Feature.GameDetails.Action.NotInterested",
        whyThisAd = "Feature.GameDetails.Action.WhyThisAd",
        reportAd = "Feature.GameDetails.Action.ReportAd",
        dialogTitle = "Feature.GameDetails.Label.ProvideFeedbackTitle",
        dialogText = "Feature.GameDetails.Message.HelpImproveExperience",
        checkboxListTitle = "Feature.GameDetails.Message.HidingExperienceQuestion",
        tooRepetitive = "Feature.GameDetails.Label.TooRepetitive",
        dontLikeGame = "Feature.GameDetails.Label.DontLikeGame",
        dontLikeImage = "Feature.GameDetails.Label.DontLikeImage",
        inappropriateContent = "Feature.GameDetails.Label.InappropriateContent",
        somethingElse = "Feature.GameDetails.Label.SomethingElse",
        reportExperience = if not FFlagLuaAppEnableReportExperience then nil else "Feature.GameDetails.Action.Report",
        gameDetails = if not FFlagLuaAppContinueSortInstantPlay then nil else "Feature.GameDetails.Action.GameDetails",
        suggestLessOften = if not FFlagLuaAppNotInterestedMobileSnackbar then nil else "Feature.GameDetails.Message.SuggestLessOften",
    })
    local u32 = a1.collectionId or ""

    if not FFlagLuaAppContinueSortInstantPlay then
        u44 = nil
    else
        local useCallback = React.useCallback
        local v1 = {a1.onGameDetailsActivated, a2}
        u44 = useCallback(
            function() -- Line: 87; upvalues: a1 (val), a2 (val), TileOverflowMenuItems (upval)
                if a1.onGameDetailsActivated then
                    a1.onGameDetailsActivated()
                end

                if a2 then
                    a2(TileOverflowMenuItems.GameDetails)
                end
            end,
            v1
        )
    end

    local useCallback_2 = React.useCallback
    local v2 = {
        u32,
        u3,
        u27,
        u6,
        a2,
        a1.appPage,
        a1.isSponsored,
        a1.placeId,
        a1.setGameHidden,
        a1.universeId,
    }
    local u71 = useCallback_2(
        function()
            -- Line: 99
            -- upvalues: activateGameNotInterested (upval), a1 (val), u32 (val), u3 (val), u27 (val), u6 (val), a2 (val)
            -- upvalues: TileOverflowMenuItems (upval)
            if activateGameNotInterested({
                    appPage = a1.appPage,
                    collectionId = u32,
                    dispatch = u3,
                    isSponsored = a1.isSponsored,
                    localizedStrings = u27,
                    networking = u6,
                    placeId = a1.placeId,
                    setGameHidden = a1.setGameHidden,
                    universeId = a1.universeId,
                })
                and a2 then
                a2(TileOverflowMenuItems.NotInterested)
            end
        end,
        v2
    )
    local useCallback_3 = React.useCallback
    local v3 = {}
    local universeId = a1.universeId
    local payerName = a1.payerName
    local sponsoredUserCohort = a1.sponsoredUserCohort
    local contentType = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else a1.contentType
    v3[1] = u3
    v3[2] = universeId
    v3[3] = payerName
    v3[4] = sponsoredUserCohort
    v3[5] = contentType
    v3[6] = a2
    local u93 = useCallback_3(
        function()
            -- Line: 131
            -- upvalues: u3 (val), SetCentralOverlay (upval), CentralOverlayType (upval), a1 (val)
            -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (upval), a2 (val), TileOverflowMenuItems (upval)
            local WhyThisAdModal = CentralOverlayType.WhyThisAdModal
            local v1 = {
                universeId = a1.universeId,
                payerName = a1.payerName,
                sponsoredUserCohort = a1.sponsoredUserCohort,
                contentType = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else a1.contentType,
            }

            u3(SetCentralOverlay(WhyThisAdModal, v1))

            if a2 then
                a2(TileOverflowMenuItems.WhyThisAd)
            end
        end,
        v3
    )
    local useCallback_4 = React.useCallback
    local v4 = {u3, a1.adId, a2}
    local u103 = useCallback_4(
        function()
            -- Line: 154
            -- upvalues: a1 (val), flaggedMutedError (upval), u3 (val), OpenDynamicAbuseReport (upval)
            -- upvalues: AbuseVector (upval), CloseCentralOverlay (upval), a2 (val), TileOverflowMenuItems (upval)
            if not a1.adId then
                flaggedMutedError("ReportSponsoredAdError", "Report ad clicked without valid target ad id")
                return
            end

            u3(
                OpenDynamicAbuseReport({
                    abuseVector = AbuseVector.AdV2,
                    targetId = a1.adId,
                    onClose = function() -- Line: 163; upvalues: u3 (upval), CloseCentralOverlay (upval)
                        u3(CloseCentralOverlay())
                    end,
                })
            )

            if a2 then
                a2(TileOverflowMenuItems.ReportAd)
            end
        end,
        v4
    )

    if not FFlagLuaAppEnableReportExperience then
        u114 = nil
    else
        local useCallback_5 = React.useCallback
        local v5 = {u3, a1.placeId, a1.universeId, a2}
        u114 = useCallback_5(
            function()
                -- Line: 181
                -- upvalues: a1 (val), flaggedMutedError (upval), u3 (val), OpenDynamicAbuseReport (upval)
                -- upvalues: AbuseVector (upval), FFlagAddThumbnailSelectorReport (upval), CloseCentralOverlay (upval)
                -- upvalues: a2 (val), TileOverflowMenuItems (upval)
                if not a1.placeId then
                    flaggedMutedError("ReportExperienceError", "Report experience clicked without valid target place id")
                    return
                end

                local v1 = u3
                local v2 = {
                    abuseVector = AbuseVector.GameTile,
                    targetId = a1.placeId,
                    custom = if not FFlagAddThumbnailSelectorReport then nil else {universeId = a1.universeId},
                    onClose = function() -- Line: 198; upvalues: u3 (upval), CloseCentralOverlay (upval)
                        u3(CloseCentralOverlay())
                    end,
                }

                v1(OpenDynamicAbuseReport(v2))

                if a2 then
                    a2(TileOverflowMenuItems.ReportExperience)
                end
            end,
            v5
        )
    end

    local useMemo = React.useMemo
    local v6 = {}
    local isSponsored = a1.isSponsored
    local availableMenuItems = a1.availableMenuItems
    v6[1] = if not FFlagLuaAppContinueSortInstantPlay then nil else u44
    v6[2] = u71
    v6[3] = u27
    v6[4] = u93
    v6[5] = isSponsored
    v6[6] = availableMenuItems
    v6[7] = u103
    v6[8] = if not FFlagLuaAppEnableReportExperience then nil else u114

    return (useMemo(
        function()
            -- Line: 217
            -- upvalues: FFlagLuaAppContinueSortInstantPlay (upval), a1 (val), TileOverflowMenuItems (upval), u27 (val)
            -- upvalues: u44 (val), u71 (val), u93 (val), IconName (upval), u103 (val)
            -- upvalues: FFlagLuaAppEnableReportExperience (upval), u114 (val)
            local v1 = {}

            if FFlagLuaAppContinueSortInstantPlay
                and a1.availableMenuItems[TileOverflowMenuItems.GameDetails] then
                table.insert(
                    v1,
                    {
                        icon = "icons/actions/info",
                        id = TileOverflowMenuItems.GameDetails,
                        text = u27.gameDetails,
                        onActivated = u44,
                    }
                )
            end

            if a1.availableMenuItems[TileOverflowMenuItems.NotInterested] then
                table.insert(
                    v1,
                    {
                        icon = "icons/actions/block",
                        id = TileOverflowMenuItems.NotInterested,
                        text = u27.notInterested,
                        onActivated = u71,
                    }
                )
            end

            if a1.availableMenuItems[TileOverflowMenuItems.WhyThisAd] then
                table.insert(
                    v1,
                    {
                        icon = "icons/actions/info",
                        id = TileOverflowMenuItems.WhyThisAd,
                        text = u27.whyThisAd,
                        onActivated = u93,
                    }
                )
            end

            if a1.availableMenuItems[TileOverflowMenuItems.ReportAd] then
                table.insert(
                    v1,
                    {
                        icon = IconName.Flag,
                        id = TileOverflowMenuItems.ReportAd,
                        text = u27.reportAd,
                        onActivated = u103,
                    }
                )
            end

            if FFlagLuaAppEnableReportExperience
                and a1.availableMenuItems[TileOverflowMenuItems.ReportExperience] then
                table.insert(
                    v1,
                    {
                        icon = IconName.Flag,
                        id = TileOverflowMenuItems.ReportExperience,
                        text = u27.reportExperience,
                        onActivated = u114,
                    }
                )
            end

            return v1
        end,
        v6
    ))
end