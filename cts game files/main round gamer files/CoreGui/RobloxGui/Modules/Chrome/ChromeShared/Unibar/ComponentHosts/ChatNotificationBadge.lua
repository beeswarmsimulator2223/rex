-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Unibar.ComponentHosts.ChatNotificationBadge
-- Decompile time: 7.39 ms

local CorePackages = game:GetService("CorePackages")
local TextChatService = game:GetService("TextChatService")
local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local ExpChat = require(CorePackages.Workspace.Packages.ExpChat)
local GetGlobalChatTooltipStore = ExpChat.Stores.GetGlobalChatTooltipStore
local GetChatTooltipStore = ExpChat.Stores.GetChatTooltipStore
local GetChatStatusStore = ExpChat.Stores.GetChatStatusStore
local isUserChatEnabled = ExpChat.isUserChatEnabled
local ExpChatShared = require(CorePackages.Workspace.Packages.ExpChatShared)
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local FFlagExpChatUseUnifiedTooltipStore = ExpChatShared.Flags.FFlagExpChatUseUnifiedTooltipStore
local ExpChatPresetChatBadgeFTUXExperimentation = (require(CorePackages.Workspace.Packages.SocialExperiments)).ExpChatPresetChatBadgeFTUXExperimentation
local FFlagExpChatPresetChatBadgeExperimentCleanup = require(CorePackages.Workspace.Packages.SharedFlags).FFlagExpChatPresetChatBadgeExperimentCleanup
local u58 = game:DefineFastFlag("ExpChatShowPresetTooltipToNonAgeChecked2", false)

require(CorePackages.Workspace.Packages.Chrome)

return function(a1)
    -- Line: 44
    -- upvalues: TextChatService (val), FFlagExpChatUseUnifiedTooltipStore (val), GetChatTooltipStore (val)
    -- upvalues: SignalsReact (val), FFlagExpChatPresetChatEnabled (val), React (val), u58 (val)
    -- upvalues: GetGlobalChatTooltipStore (val), GetChatStatusStore (val), isUserChatEnabled (val)
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), FFlagExpChatPresetChatBadgeExperimentCleanup (val)
    -- upvalues: ExpChatPresetChatBadgeFTUXExperimentation (val)
    -- types: a1: table
    local u137, u155, u99, v1, v2, v3, v4, v5, v6
    local iconHostProps = a1.iconHostProps
    local u5 = iconHostProps.integration.id == "chat"
    local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
    local v7 = true

    if ChatWindowConfiguration ~= nil then
        v7 = false

        if ChatWindowConfiguration.HorizontalAlignment == Enum.HorizontalAlignment.Left then
            v7 = ChatWindowConfiguration.VerticalAlignment == Enum.VerticalAlignment.Top
        end
    end

    local u22 = false

    if not FFlagExpChatUseUnifiedTooltipStore then
        local u123
        local v8 = GetGlobalChatTooltipStore(false)
        v6 = GetChatStatusStore(false)
        u99 = SignalsReact.useSignalState(v8.getIsChatWindowOpen)
        v1 = isUserChatEnabled((SignalsReact.useSignalState(v6.getChatStatus)))
        v2 = SignalsReact.useSignalState(v8.getIsGlobalChatTooltipDismissed)
        v3 = SignalsReact.useSignalState(v8.getIsGlobalChatTooltipEligible)
        v4 = SignalsReact.useSignalState(v8.getIsScreenWideEnough)
        v5, u123 = React.useState(false)

        React.useEffect(
            function()
                -- Line: 114
                -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval), TextChatService (upval), u123 (val)
                if not GetFFlagTextChatEnableUniverseChatTabs() then
                    return
                end

                if TextChatService:HasAllocatedUniverseChatContext("global") then
                    u123(true)
                end

                local u15 = TextChatService.UniverseChatChannelAllocated:Connect(function(a1)
                    -- Line: 123
                    -- upvalues: u123 (upval)
                    -- types: a1: string
                    if a1 == "global" then
                        u123(true)
                    end
                end)

                return function() -- Line: 129; upvalues: u15 (val)
                    u15:Disconnect()
                end
            end,
            {}
        )

        u137 = u5 and v1 and v3 and v5 and v7 and v4 and not v2
        local setShouldShowGlobalChatTooltip = v8.setShouldShowGlobalChatTooltip
        local v9 = {u5, u137, u99, setShouldShowGlobalChatTooltip}

        React.useEffect(
            function() -- Line: 143; upvalues: u5 (val), setShouldShowGlobalChatTooltip (val), u137 (ref), u99 (ref)
                if u5 then
                    setShouldShowGlobalChatTooltip(u137 and u99)
                end
            end,
            v9
        )
    else
        local u27 = GetChatTooltipStore(false)
        u99 = SignalsReact.useSignalState(u27.getIsChatWindowOpen)
        v6 = SignalsReact.useSignalState(u27.getActiveTooltipKey)
        local u40 = SignalsReact.useSignalState(u27.getIsChatInputBarVisible)
        v1 = SignalsReact.useSignalState(u27.getIsScreenWideEnough)
        v2 = u5 and v1 and v7
        local u54 = false

        if v6 == "GlobalChatTooltip" then
            u54 = v2
        end

        v4 = FFlagExpChatPresetChatEnabled

        if v4 then
            v4 = false

            if v6 == "PresetChatTooltip" then
                v4 = v2
            end
        end

        u22 = v4
        local useEffect = React.useEffect
        local v10 = {u5, u54, u22, u40, u99, u27.setShouldShow}

        useEffect(
            function()
                -- Line: 72
                -- upvalues: u5 (val), u58 (upval), u22 (ref), u40 (val), u99 (ref), u27 (ref), u54 (val)
                -- upvalues: FFlagExpChatPresetChatEnabled (upval)
                if not u5 then
                    return
                end

                local v1 = if not u58 then u22 and u40 else u22 and (u40 or u99)
                local v2 = u54 and u99

                u27.setShouldShow("GlobalChatTooltip", v2)

                if FFlagExpChatPresetChatEnabled then
                    u27.setShouldShow("PresetChatTooltip", v1)
                end
            end,
            v10
        )

        u137 = u54 or u22
    end

    v6, u155 = React.useState(false)
    v3 = {u137, u99}

    React.useEffect(
        function() -- Line: 151; upvalues: u137 (ref), u99 (ref), u155 (val)
            if u137 and u99 then
                u155(true)
            end
        end,
        v3
    )

    v1 = u137 and not v6

    if FFlagExpChatPresetChatBadgeExperimentCleanup then
        local u175 = v1

        if u175 then
            u175 = u22

            if u175 then
                u175 = not u99
            end
        end

        v5 = {u175}
        React.useEffect(
            function() -- Line: 162; upvalues: u175 (val), ExpChatPresetChatBadgeFTUXExperimentation (upval)
                if u175 and ExpChatPresetChatBadgeFTUXExperimentation.isExperimentEnabled then
                    ExpChatPresetChatBadgeFTUXExperimentation.logExposure()
                end
            end,
            v5
        )
    end

    v2 = table.clone(iconHostProps)

    if v1 and (not u22 or ExpChatPresetChatBadgeFTUXExperimentation.getShouldShowPresetChatIconBadge()) then
        v2.minBadgeCount = 1
    end

    return (React.createElement(a1.NotificationBadge, v2))
end