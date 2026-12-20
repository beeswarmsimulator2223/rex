-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.ReportAction
-- Decompile time: 14.52 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Http = require(Parent.Http)
local SharedFlags = require(Parent.SharedFlags)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local Url = Http.Url
local AppPage = RobloxAppEnums.AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local AbuseVector = require(Parent.GenericAbuseReporting.AbuseVector)
local OpenDynamicAbuseReport = require(Parent.GenericAbuseReporting.OpenDynamicAbuseReport)
local refreshProfilePlatformActionInfo = require(ProfilePlatform.Networking.refreshProfilePlatformActionInfo)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local FFlagEnableAbuseReportRevampFlow = SharedFlags.FFlagEnableAbuseReportRevampFlow
local FFlagEnableAbuseReportRevampProfileAndGroup = require(ProfilePlatform.Flags.FFlagEnableAbuseReportRevampProfileAndGroup)
local v1 = {}

v1[Enums.ProfileActions.Report] = function(a1)
    -- Line: 35
    -- upvalues: Enums (val), ProfileTypes (val), EventNames (val), FFlagEnableAbuseReportRevampFlow (val)
    -- upvalues: FFlagEnableAbuseReportRevampProfileAndGroup (val), OpenDynamicAbuseReport (val), AbuseVector (val)
    -- upvalues: CloseCentralOverlay (val), refreshProfilePlatformActionInfo (val), AppPage (val), Url (val)
    -- upvalues: TextKeys (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    local v1 = {text = a1.localized[Enums.ProfileActions.Report]}
    local v2 = {}

    v2[ProfileTypes.User] = function()
        -- Line: 39
        -- upvalues: a1 (val), EventNames (upval), FFlagEnableAbuseReportRevampFlow (upval)
        -- upvalues: FFlagEnableAbuseReportRevampProfileAndGroup (upval), OpenDynamicAbuseReport (upval)
        -- upvalues: AbuseVector (upval), CloseCentralOverlay (upval), refreshProfilePlatformActionInfo (upval)
        -- upvalues: AppPage (upval), Url (upval), TextKeys (upval), FFlagSignalsNavP3Dispatch (upval)
        -- upvalues: NavigationCommands (upval), NavigateDown (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.ContextualMenuButtonReport,
            {buttonSurface = a1.buttonSurface}
        )

        if FFlagEnableAbuseReportRevampFlow and FFlagEnableAbuseReportRevampProfileAndGroup then
            a1.dispatch(
                OpenDynamicAbuseReport({
                    abuseVector = AbuseVector.UserProfile,
                    targetId = a1.profileId,
                    onClose = function()
                        -- Line: 48
                        -- upvalues: a1 (upval), CloseCentralOverlay (upval), refreshProfilePlatformActionInfo (upval)
                        a1.dispatch(CloseCentralOverlay())
                        a1.dispatch(refreshProfilePlatformActionInfo(a1.profileId, a1.actionsComponentRequest))
                    end,
                })
            )
            return
        end

        local v1 = {
            name = AppPage.GenericWebPage,
            detail = ("%*abusereport/userprofile?id=%*"):format(Url.BASE_URL, a1.profileId),
            extraProps = {titleKey = TextKeys.Report},
        }

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            return
        end

        a1.dispatch(NavigateDown(v1))
    end

    v2[ProfileTypes.Community] = function()
        -- Line: 70
        -- upvalues: a1 (val), EventNames (upval), FFlagEnableAbuseReportRevampFlow (upval)
        -- upvalues: FFlagEnableAbuseReportRevampProfileAndGroup (upval), OpenDynamicAbuseReport (upval)
        -- upvalues: AbuseVector (upval), CloseCentralOverlay (upval), refreshProfilePlatformActionInfo (upval)
        -- upvalues: AppPage (upval), Url (upval), TextKeys (upval), FFlagSignalsNavP3Dispatch (upval)
        -- upvalues: NavigationCommands (upval), NavigateDown (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.ContextualMenuButtonReport,
            {buttonSurface = a1.buttonSurface}
        )

        if FFlagEnableAbuseReportRevampFlow and FFlagEnableAbuseReportRevampProfileAndGroup then
            a1.dispatch(
                OpenDynamicAbuseReport({
                    abuseVector = AbuseVector.Group,
                    targetId = a1.profileId,
                    onClose = function()
                        -- Line: 79
                        -- upvalues: a1 (upval), CloseCentralOverlay (upval), refreshProfilePlatformActionInfo (upval)
                        a1.dispatch(CloseCentralOverlay())
                        a1.dispatch(refreshProfilePlatformActionInfo(a1.profileId, a1.actionsComponentRequest))
                    end,
                })
            )
            return
        end

        local v1 = {
            name = AppPage.GenericWebPage,
            detail = ("%*abusereport/group?id=%*"):format(Url.BASE_URL, a1.profileId),
            extraProps = {titleKey = TextKeys.Report},
        }

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            return
        end

        a1.dispatch(NavigateDown(v1))
    end

    v1.onActivated = v2

    return v1
end

return v1