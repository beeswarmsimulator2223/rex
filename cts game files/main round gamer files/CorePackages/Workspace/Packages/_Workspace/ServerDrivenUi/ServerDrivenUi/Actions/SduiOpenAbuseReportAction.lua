-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenAbuseReportAction
-- Decompile time: 14.31 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystem.SduiActionType
local OpenDynamicAbuseReport = require(Parent.GenericAbuseReporting.OpenDynamicAbuseReport)
local AbuseVector = require(Parent.GenericAbuseReporting.AbuseVector)
local CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigationRodux = require(Parent.NavigationRodux)
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local NavigateBack = NavigationRodux.Thunks.NavigateBack
local SduiLoadTimer = require(Parent.SduiSharedUtilities).SduiLoadTimer
local fetchBadgeDetailsPage = require(Parent.Badges).fetchBadgeDetailsPage
local getIsBadgeDetailsSheetOpen = require(Parent.Badges).BadgeDetailsSheetState.getIsBadgeDetailsSheetOpen
local FFlagEnableGroupAnnouncementReporting = require(Parent.SharedFlags).FFlagEnableGroupAnnouncementReporting
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function(a1, a2, a3, a4)
    -- Line: 29
    -- upvalues: SduiErrorType (val), SduiActionType (val), FFlagEnableGroupAnnouncementReporting (val)
    -- upvalues: AbuseVector (val), getIsBadgeDetailsSheetOpen (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateBack (val), CloseCentralOverlay (val), SduiLoadTimer (val)
    -- upvalues: fetchBadgeDetailsPage (val), AppPage (val), NavigateDown (val), OpenDynamicAbuseReport (val)
    -- types: a4: userdata?
    local assetTypeName, dispatch, u105, universeId, v1, v2
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing action params", name = SduiActionType.OpenAbuseReport},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    if actionParams.targetId == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParam: targetId", name = SduiActionType.OpenAbuseReport},
            a3.appPage
        )
        return
    end

    if actionParams.abuseVector == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParam: abuseVector", name = SduiActionType.OpenAbuseReport},
            a3.appPage
        )
        return
    end

    local targetId = actionParams.targetId
    local abuseVector = actionParams.abuseVector
    local v3 = nil

    if FFlagEnableGroupAnnouncementReporting and abuseVector == AbuseVector.GroupAnnouncement then
        if type(targetId) == "string" and targetId ~= "" then
            local groupId = actionParams.groupId

            if type(groupId) == "string" and groupId ~= "" then
                v3 = groupId
                dispatch = a3.dependencies.dispatch
                v1 = false

                if a3.appPage == "BadgeDetails" then
                    v1 = getIsBadgeDetailsSheetOpen()
                end

                if v1 then
                    if not FFlagSignalsNavP3Dispatch then
                        dispatch(NavigateBack())
                    else
                        NavigationCommands.back()
                    end
                end

                u105 = if not v1 then nil else targetId
                v2 = {
                    abuseVector = abuseVector,
                    targetId = targetId,
                    custom = {
                        assetTypeName = actionParams.assetTypeName,
                        universeId = actionParams.universeId,
                    },
                    onClose = function()
                        -- Line: 113
                        -- upvalues: dispatch (val), CloseCentralOverlay (upval), u105 (val), SduiLoadTimer (upval)
                        -- upvalues: fetchBadgeDetailsPage (upval), AppPage (upval), FFlagSignalsNavP3Dispatch (upval)
                        -- upvalues: NavigationCommands (upval), NavigateDown (upval)
                        dispatch(CloseCentralOverlay())

                        if u105 then
                            local BadgeDetails = SduiLoadTimer.createLoadTimer("BadgeDetails")
                            BadgeDetails.start("navigate")
                            fetchBadgeDetailsPage(u105, BadgeDetails)

                            local v1 = {
                                name = AppPage.BadgeDetails,
                                extraProps = {badgeId = u105, pageTimer = BadgeDetails},
                            }

                            if FFlagSignalsNavP3Dispatch then
                                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                                return
                            end

                            dispatch(NavigateDown(v1))
                        end
                    end,
                }

                if v3 then
                    v2.attributes = {targetId = targetId, groupId = v3}
                    v2.analyticsTargetId = targetId
                    v2.targetId = nil
                end

                dispatch(OpenDynamicAbuseReport(v2))

                return
            end

            a3.dependencies.logger.reportError(
                SduiErrorType.InvalidActionParams,
                {
                    message = "Group announcement reports require a nonempty groupId",
                    name = SduiActionType.OpenAbuseReport,
                },
                a3.appPage
            )

            return
        end

        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Group announcement reports require a nonempty targetId",
                name = SduiActionType.OpenAbuseReport,
            },
            a3.appPage
        )

        return
    end

    dispatch = a3.dependencies.dispatch
    v1 = false

    if a3.appPage == "BadgeDetails" then
        v1 = getIsBadgeDetailsSheetOpen()
    end

    if v1 then
        if not FFlagSignalsNavP3Dispatch then
            dispatch(NavigateBack())
        else
            NavigationCommands.back()
        end
    end

    u105 = if not v1 then nil else targetId
    v2 = {
        abuseVector = abuseVector,
        targetId = targetId,
        custom = {assetTypeName = assetTypeName, universeId = universeId},
        onClose = function()
            -- Line: 113
            -- upvalues: dispatch (val), CloseCentralOverlay (upval), u105 (val), SduiLoadTimer (upval)
            -- upvalues: fetchBadgeDetailsPage (upval), AppPage (upval), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: NavigationCommands (upval), NavigateDown (upval)
            dispatch(CloseCentralOverlay())

            if u105 then
                local BadgeDetails = SduiLoadTimer.createLoadTimer("BadgeDetails")
                BadgeDetails.start("navigate")
                fetchBadgeDetailsPage(u105, BadgeDetails)

                local v1 = {
                    name = AppPage.BadgeDetails,
                    extraProps = {badgeId = u105, pageTimer = BadgeDetails},
                }

                if FFlagSignalsNavP3Dispatch then
                    NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                    return
                end

                dispatch(NavigateDown(v1))
            end
        end,
    }

    if v3 then
        v2.attributes = {targetId = targetId, groupId = v3}
        v2.analyticsTargetId = targetId
        v2.targetId = nil
    end

    dispatch(OpenDynamicAbuseReport(v2))
end