-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay.CloudPlayTelemetry
-- Decompile time: 13.52 ms

local UserInputService = game:GetService("UserInputService")
local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local Parent = InExperienceCloudPlay.Parent
local TelemetryService = require(Parent.MockableProxyServices).TelemetryService
local getCloudClientService = require(InExperienceCloudPlay.getCloudClientService)
local v1 = {2026, 11, 13}
local u22 = {}
u22.WeakConnectionSnackbarShown = {
    eventName = "coreui_cloudplay_weak_connection_snackbar_shown",
    description = "Weak connection snackbar shown during a Cloud Play or Restyle stream",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("CloudPlayWeakConnectionSnackbarShownThrottleHundredthsPercent", 10000),
    lastUpdated = v1,
}
u22.DisconnectDialogShown = {
    eventName = "coreui_cloudplay_disconnect_dialog_shown",
    description = "Dialog shown after a Cloud Play or Restyle stream ends unexpectedly or runs out of time",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("CloudPlayDisconnectDialogShownThrottleHundredthsPercent", 10000),
    lastUpdated = v1,
}
u22.DisconnectDialogAction = {
    eventName = "coreui_cloudplay_disconnect_dialog_action",
    description = "Action taken on the Cloud Play or Restyle disconnect dialog, action can be play or leave",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("CloudPlayDisconnectDialogActionThrottleHundredthsPercent", 10000),
    lastUpdated = v1,
}
u22.JoinWithoutCloudPlayActions = {
    eventName = "coreui_cloudplay_join_without_cloudplay_actions",
    description = "User chose whether to leave Cloud Play and join the experience locally",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("CloudPlayJoinWithoutCloudPlayActionsThrottleHundredthsPercent", 10000),
    lastUpdated = v1,
}
u22.UnsuccessfulJoinSnackbarShown = {
    eventName = "coreui_cloudplay_unsuccessful_join_snackbar_shown",
    description = "Snackbar shown in a locally launched experience after Cloud Play or Restyle failed to start",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("CloudPlayUnsuccessfulJoinSnackbarShownThrottleHundredthsPercent", 10000),
    lastUpdated = v1,
}
u22.UnsupportedFeatureShown = {
    eventName = "coreui_cloudplay_unsupported_feature_shown",
    description = "User reached a feature that is unavailable on the Cloud Client, feature can be gallery, capture, or self_view",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("CloudPlayUnsupportedFeatureShownThrottleHundredthsPercent", 10000),
    lastUpdated = v1,
}
u22.RestyleChipShown = {
    eventName = "coreui_restyle_chip_shown",
    description = "Restyle TopBar chip shown for the first time in a Restyle session",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("RestyleChipShownThrottleHundredthsPercent", 10000),
    lastUpdated = v1,
}
u22.RestylePopoverOpen = {
    eventName = "coreui_restyle_popover_open",
    description = "Restyle TopBar popover opened",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("RestylePopoverOpenThrottleHundredthsPercent", 10000),
    lastUpdated = v1,
}
u22.RestylePopoverClose = {
    eventName = "coreui_restyle_popover_close",
    description = "Restyle TopBar popover closed, source can be chip, outside, or hidden",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("RestylePopoverCloseThrottleHundredthsPercent", 10000),
    lastUpdated = v1,
}
u22.RestyleToggle = {
    eventName = "coreui_restyle_toggle",
    description = "Restyle filter toggled on or off from the TopBar popover",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("RestyleToggleThrottleHundredthsPercent", 10000),
    lastUpdated = v1,
}
u22.RestyleSessionSummary = {
    eventName = "coreui_restyle_session_summary",
    description = "Sent once per Restyle session when the timer reaches zero or the Restyle chip unmounts",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/5408458399/Core+UI+support+for+Cloud+Streaming+Restyle",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("RestyleSessionSummaryThrottleHundredthsPercent", 10000),
    lastUpdated = v1,
}
local u122 = {
    Enum.TelemetryStandardizedField.AddPlaySessionId,
    Enum.TelemetryStandardizedField.AddSessionInfo,
}

local function getCloudClientContext() -- Line: 156; upvalues: getCloudClientService (val)
    local v1 = getCloudClientService()
    local IsRobloxRealityEnvironment = false

    if v1 ~= nil then
        IsRobloxRealityEnvironment = v1.IsRobloxRealityEnvironment
    end

    local v2 = {placeId = game.PlaceId, universeId = game.GameId}
    v2.sessionType = if not IsRobloxRealityEnvironment then "cloud" else "restyle"
    v2.isRestyleActive = if not v1 then
        false
    else
        if not IsRobloxRealityEnvironment then false else v1.RobloxRealityFilterEnabled
    v2.sessionElapsedSeconds = if not v1 then
        nil
    else
        if not v1.IsCloudClient then nil else v1:GetSessionElapsedTime()

    return v2
end

local function getRestyleTimeFields() -- Line: 168; upvalues: getCloudClientService (val)
    local v1 = getCloudClientService()

    if v1 and not (v1.SessionTimeLimit <= 0) then
        return {
            session_time_limit_seconds = math.floor(v1.SessionTimeLimit),
            time_remaining_seconds = math.max(0, (math.ceil(v1.SessionTimeLimit - (v1:GetSessionElapsedTime())))),
        }
    end

    return {}
end

local function logEvent(a1, a2, a3)
    -- Line: 179
    -- upvalues: TelemetryService (val), u122 (val)
    -- types: a1: table, a2: table?, a3: table
    local v1 = table.clone(a3)

    if a2 then
        v1.place_id = if not a2.placeId then nil else tonumber(a2.placeId)
        v1.universe_id = if not a2.universeId then nil else tonumber(a2.universeId)
        v1.session_type = a2.sessionType
        v1.is_restyle_active = a2.isRestyleActive
        v1.session_elapsed_seconds = if not a2.sessionElapsedSeconds then
            nil
        else
            math.floor(a2.sessionElapsedSeconds)
    end

    TelemetryService:LogEvent(
        a1,
        {standardizedFields = u122, customFields = v1}
    )
end

local function logRestyleEvent(a1, a2)
    -- Line: 196
    -- upvalues: getRestyleTimeFields (val), logEvent (val), getCloudClientContext (val)
    -- types: a1: table, a2: table
    local v1 = getRestyleTimeFields()

    for i, j in a2 do
        v1[i] = j
    end

    logEvent(a1, getCloudClientContext(), v1)
end

return {
    getCloudClientContext = getCloudClientContext,
    logWeakConnectionSnackbarShown = function(a1, a2, a3)
        -- Line: 208
        -- upvalues: logEvent (val), u22 (val)
        -- types: a1: table?, a2: string, a3: number
        logEvent(
            u22.WeakConnectionSnackbarShown,
            a1,
            {stage = a2, weak_duration_seconds = a3}
        )
    end,
    logDisconnectDialogShown = function(a1, a2, a3)
        -- Line: 219
        -- upvalues: logEvent (val), u22 (val)
        -- types: a1: table?, a2: string, a3: string?
        logEvent(
            u22.DisconnectDialogShown,
            a1,
            {dialog_type = a2, disconnect_reason = a3}
        )
    end,
    logDisconnectDialogAction = function(a1, a2, a3)
        -- Line: 230
        -- upvalues: logEvent (val), u22 (val)
        -- types: a1: table?, a2: string, a3: string
        logEvent(
            u22.DisconnectDialogAction,
            a1,
            {dialog_type = a2, action = a3}
        )
    end,
    logJoinWithoutCloudPlayAction = function(a1, a2) -- Line: 241; upvalues: logEvent (val), u22 (val); types: a1: table?, a2: string
        logEvent(
            u22.JoinWithoutCloudPlayActions,
            a1,
            {action_type = a2}
        )
    end,
    logUnsuccessfulJoinSnackbarShown = function(a1, a2) -- Line: 250; upvalues: logEvent (val), u22 (val); types: a1: string?, a2: string
        logEvent(
            u22.UnsuccessfulJoinSnackbarShown,
            {
                placeId = game.PlaceId,
                universeId = game.GameId,
                sessionType = a1,
                isRestyleActive = if a1 ~= "cloud" then nil else false,
            },
            {reason = a2}
        )
    end,
    logUnsupportedFeatureShown = function(a1) -- Line: 261; upvalues: logEvent (val), u22 (val), getCloudClientContext (val); types: a1: string
        logEvent(
            u22.UnsupportedFeatureShown,
            getCloudClientContext(),
            {feature = a1}
        )
    end,
    logRestyleChipShown = function()
        -- Line: 267
        -- upvalues: u22 (val), getRestyleTimeFields (val), logEvent (val), getCloudClientContext (val)
        local RestyleChipShown = u22.RestyleChipShown
        local v1 = getRestyleTimeFields()

        for i, j in {} do
            v1[i] = j
        end

        logEvent(RestyleChipShown, getCloudClientContext(), v1)
    end,
    logRestylePopoverOpened = function()
        -- Line: 271
        -- upvalues: u22 (val), UserInputService (val), getRestyleTimeFields (val), logEvent (val)
        -- upvalues: getCloudClientContext (val)
        local RestylePopoverOpen = u22.RestylePopoverOpen
        local v1 = {input_type = UserInputService:GetLastInputType().Name}
        local v2 = getRestyleTimeFields()

        for i, j in v1 do
            v2[i] = j
        end

        logEvent(RestylePopoverOpen, getCloudClientContext(), v2)
    end,
    logRestylePopoverClosed = function(a1, a2)
        -- Line: 277
        -- upvalues: u22 (val), getRestyleTimeFields (val), logEvent (val), getCloudClientContext (val)
        -- types: a1: string, a2: number
        local RestylePopoverClose = u22.RestylePopoverClose
        local v1 = {source = a1, open_duration_ms = math.floor(a2)}
        local v2 = getRestyleTimeFields()

        for i, j in v1 do
            v2[i] = j
        end

        logEvent(RestylePopoverClose, getCloudClientContext(), v2)
    end,
    logRestyleToggled = function(a1, a2)
        -- Line: 284
        -- upvalues: u22 (val), getRestyleTimeFields (val), logEvent (val), getCloudClientContext (val)
        -- types: a1: boolean, a2: number
        local RestyleToggle = u22.RestyleToggle
        local v1 = getRestyleTimeFields()

        for i, j in {enabled = a1, toggle_count_in_session = a2} do
            v1[i] = j
        end

        logEvent(RestyleToggle, getCloudClientContext(), v1)
    end,
    logRestyleSessionSummary = function(a1)
        -- Line: 291
        -- upvalues: u22 (val), getRestyleTimeFields (val), logEvent (val), getCloudClientContext (val)
        -- types: a1: table
        local RestyleSessionSummary = u22.RestyleSessionSummary
        local v1 = {
            end_reason = a1.endReason,
            filter_enabled_at_end = a1.filterEnabledAtEnd,
            seconds_with_filter_off = math.floor(a1.secondsWithFilterOff),
            toggle_count = a1.toggleCount,
            popover_open_count = a1.popoverOpenCount,
        }
        local v2 = getRestyleTimeFields()

        for i, j in v1 do
            v2[i] = j
        end

        logEvent(RestyleSessionSummary, getCloudClientContext(), v2)
    end,
}