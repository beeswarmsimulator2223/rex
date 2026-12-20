-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.ExperienceDetails.ExperienceDetailsReportChip
-- Decompile time: 7.62 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SignalsReact = require(Parent.SignalsReact)
local Game = (require(Parent.DataHydration)).Game
local RoactUtils = require(Parent.RoactUtils)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local SharedFlags = require(Parent.SharedFlags)
local CentralOverlay = require(Parent.CentralOverlay)
local Localization = require(Parent.Localization)
local SduiChip = require(Parent.SduiFoundation).SduiChip
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useAppPolicy = UniversalAppPolicy.useAppPolicy
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local useLocalization = Localization.Hooks.useLocalization
local AbuseVector = require(Parent.GenericAbuseReporting.AbuseVector)
local OpenDynamicAbuseReport = require(Parent.GenericAbuseReporting.OpenDynamicAbuseReport)
local FFlagAddThumbnailSelectorReport = SharedFlags.FFlagAddThumbnailSelectorReport

return React.memo(function(a1)
    -- Line: 31
    -- upvalues: useDispatch (val), useAppPolicy (val), useLocalization (val), SignalsReact (val), Game (val)
    -- upvalues: React (val), OpenDynamicAbuseReport (val), AbuseVector (val), FFlagAddThumbnailSelectorReport (val)
    -- upvalues: CloseCentralOverlay (val), SduiChip (val), Foundation (val)
    -- types: a1: table
    local layoutOrder = a1.layoutOrder
    local universeId = a1.universeId
    local u4 = useDispatch()
    local v1 = useAppPolicy(function(a1) -- Line: 36
        return a1.getGameReportingDisabled()
    end)
    local v2 = useLocalization({report = "Feature.GameDetails.Action.Report"})
    local v3 = SignalsReact.useSignalState(Game.getGameInfoStore(false).getAndFetchGameInfo(universeId).data)
    local rootPlaceId = v3

    if rootPlaceId then
        rootPlaceId = v3.rootPlaceId
    end

    local v4 = {universeId, rootPlaceId, u4}
    local v5 = React.useCallback(
        function()
            -- Line: 48
            -- upvalues: rootPlaceId (val), u4 (val), OpenDynamicAbuseReport (upval), AbuseVector (upval)
            -- upvalues: FFlagAddThumbnailSelectorReport (upval), universeId (val), CloseCentralOverlay (upval)
            if not rootPlaceId then
                return
            end

            local v1 = u4
            local v2 = {
                abuseVector = AbuseVector.Place,
                targetId = rootPlaceId,
                custom = if not FFlagAddThumbnailSelectorReport then nil else {universeId = universeId},
                onClose = function() -- Line: 60; upvalues: u4 (upval), CloseCentralOverlay (upval)
                    u4(CloseCentralOverlay())
                end,
            }

            v1(OpenDynamicAbuseReport(v2))
        end,
        v4
    )

    if v1 then
        return nil
    end

    return React.createElement(
        SduiChip,
        {
            text = v2.report,
            leadingIconName = Foundation.Enums.IconName.Flag,
            onActivated = v5,
            layoutOrder = layoutOrder,
        }
    )
end)