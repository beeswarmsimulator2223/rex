-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.CallPip.CallPip
-- Decompile time: 7.39 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent

require(Parent.FloatingWindow)

local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SignalsReact = require(Parent.SignalsReact)
local FFlagFriendsCallingBugBashReport = require(FriendsCalling.Flags.FFlagFriendsCallingBugBashReport)
local FFlagFriendsCallingBugBashReportInChat = require(FriendsCalling.Flags.FFlagFriendsCallingBugBashReportInChat)
local FriendsChatOverlayDisplayOrder = if not FFlagFriendsCallingBugBashReportInChat then
    nil
else
    require(Parent.InExperienceSideSheetStore.Constants).FriendsChatOverlayDisplayOrder
local FFlagFriendsCallingCallEndedSnackbar = require(FriendsCalling.Flags.FFlagFriendsCallingCallEndedSnackbar)
local FFlagFriendsCallingDebugTraceLua = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local FFlagFriendsCallingPipRequiresCallId = require(FriendsCalling.Flags.FFlagFriendsCallingPipRequiresCallId)
local BugBashReportContainer = if not FFlagFriendsCallingBugBashReport then
    nil
else
    require(FriendsCalling.Components.BugBashReport.BugBashReportContainer)
local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local CallEndedSnackbarContainer = require(FriendsCalling.Components.CallEndedSnackbar.CallEndedSnackbarContainer)
local logFriendsCallingTelemetry = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
local CallPipContainer = require(script.Parent.CallPipContainer)
local ColorMode = Foundation.Enums.ColorMode
local FoundationProvider = Foundation.FoundationProvider
local useSelectedTheme = RoactUtils.Hooks.useSelectedTheme
local useSignalState = SignalsReact.useSignalState

local function getPipCall(a1) -- Line: 43
    if a1 ~= nil and a1.callId ~= "" then
        return a1
    end

    return nil
end

return function(a1)
    -- Line: 50
    -- upvalues: useSignalState (val), GetFriendsCallingStore (val), FFlagFriendsCallingPipRequiresCallId (val)
    -- upvalues: FFlagFriendsCallingDebugTraceLua (val), React (val), logFriendsCallingTelemetry (val)
    -- upvalues: FriendsCallingTelemetrySurface (val), FriendsCallingTelemetryEvent (val)
    -- upvalues: FriendsCallingTelemetryEventType (val), useSelectedTheme (val), ColorMode (val)
    -- upvalues: FFlagFriendsCallingBugBashReport (val), BugBashReportContainer (val)
    -- upvalues: FFlagFriendsCallingBugBashReportInChat (val), FriendsChatOverlayDisplayOrder (val)
    -- upvalues: FFlagFriendsCallingCallEndedSnackbar (val), FoundationProvider (val), CallPipContainer (val)
    -- upvalues: CallEndedSnackbarContainer (val)
    -- types: a1: table
    local v1, v2
    local v3 = useSignalState(GetFriendsCallingStore(false).getCall)
    local v4 = if not FFlagFriendsCallingPipRequiresCallId then
        v3
    else
        if v3 == nil then nil else if v3.callId ~= "" then v3 else nil

    if FFlagFriendsCallingDebugTraceLua then
        local callId = if v4 == nil then nil else v4.callId
        v1 = {callId}

        React.useEffect(
            function()
                -- Line: 55
                -- upvalues: callId (val), logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
                -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval)
                if callId == nil then
                    return
                end

                logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.PipMounted, FriendsCallingTelemetryEventType.CheckPoint, callId)

                return function()
                    -- Line: 65
                    -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
                    -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval)
                    -- upvalues: callId (upval)
                    logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.PipUnmounted, FriendsCallingTelemetryEventType.CheckPoint, callId)
                end
            end,
            v1
        )
    end

    local v5 = useSelectedTheme()
    local Light = if not a1.host.followsAppColorMode then
        ColorMode.Dark
    else
        if v5 ~= "light" then ColorMode.Dark else ColorMode.Light
    local v6 = if not FFlagFriendsCallingBugBashReport or not BugBashReportContainer then
        nil
    else
        React.createElement(
            BugBashReportContainer,
            {
                displayOrder = if not FFlagFriendsCallingBugBashReportInChat then
                    a1.host.displayOrder + 1
                else
                    if not FriendsChatOverlayDisplayOrder then
                        a1.host.displayOrder + 1
                    else
                        if not a1.host.isInExperience then
                            a1.host.displayOrder + 1
                        else
                            FriendsChatOverlayDisplayOrder,
                isInExperience = a1.host.isInExperience,
            }
        )

    if FFlagFriendsCallingCallEndedSnackbar then
        v1 = {}

        if v4 ~= nil then
            v1[v4.callId] = (React.createElement(
                CallPipContainer,
                {call = v4, host = a1.host}
            ))
        end

        v1.CallEndedSnackbar = React.createElement(
            CallEndedSnackbarContainer,
            {displayOrder = a1.host.displayOrder + 1}
        )

        if FFlagFriendsCallingBugBashReport then
            v1.BugBashReport = v6
        end

        return React.createElement(
            FoundationProvider,
            {colorMode = Light},
            v1
        )
    end

    local createElement_2 = React.createElement

    if v4 ~= nil then
        v2 = {}
        v2[v4.callId] = (React.createElement(
            CallPipContainer,
            {call = v4, host = a1.host}
        ))
        v2.BugBashReport = v6
    else
        v2 = if not FFlagFriendsCallingBugBashReport or not v6 then nil else {BugBashReport = v6}
    end

    return createElement_2(
        FoundationProvider,
        {colorMode = Light},
        v2
    )
end