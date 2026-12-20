-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageFtuxTooltip.useMessageFtuxTooltip
-- Decompile time: 16.90 ms

local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useTelemetry = require(AppChat.Telemetry.useTelemetry)

require(script.Parent.MessageFtuxTooltipVariant)

local MessageFtuxTooltipDismissSignal = require(script.Parent.MessageFtuxTooltipDismissSignal)
local useMessageFtuxTooltipConfig = require(script.Parent.useMessageFtuxTooltipConfig)
local ChatConversationTelemetryEvents = require(AppChat.Components.ChatConversation.ChatConversationTelemetryEvents)
local ChatConversationTelemetryLayer = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local u57 = {}

function u57.GetItem(a1, a2) -- Line: 26; upvalues: AppStorageService (val)
    return AppStorageService:GetItem(a2)
end

function u57.SetItem(a1, a2, a3) -- Line: 29; upvalues: AppStorageService (val)
    AppStorageService:SetItem(a2, a3)
end

function u57.Flush() -- Line: 32; upvalues: AppStorageService (val)
    AppStorageService:Flush()
end

return function(a1, a2)
    -- Line: 43
    -- upvalues: u57 (val), useMessageFtuxTooltipConfig (val), useTelemetry (val), ChatConversationTelemetryLayer (val)
    -- upvalues: React (val), useLocalUserId (val), ChatConversationTelemetryEvents (val), HttpService (val)
    -- upvalues: MessageFtuxTooltipDismissSignal (val), useLocalization (val)
    -- types: a2: table?
    local u3 = a2

    if not u3 then
        u3 = u57
    end

    local u7 = useMessageFtuxTooltipConfig(a1)
    local v1 = useTelemetry(ChatConversationTelemetryLayer.Context)
    local u15 = React.useRef(v1)
    u15.current = v1
    local u18 = useLocalUserId() or ""
    local u22, u23 = React.useState(true)
    local u27 = React.useRef({})
    local v2 = {a1}
    local u33 = React.useCallback(
        function() -- Line: 54; upvalues: u15 (val), ChatConversationTelemetryEvents (upval), a1 (val)
            u15.current.emit(
                ChatConversationTelemetryEvents.ConversationMessageFtuxTooltipImpression,
                {tooltipVariant = a1}
            )
        end,
        v2
    )
    local v3 = {a1}
    local u39 = React.useCallback(
        function() -- Line: 60; upvalues: u15 (val), ChatConversationTelemetryEvents (upval), a1 (val)
            u15.current.emit(
                ChatConversationTelemetryEvents.ConversationMessageFtuxTooltipDismissed,
                {tooltipVariant = a1}
            )
        end,
        v3
    )
    local useCallback_3 = React.useCallback
    local v4 = {u7.storageKey, u7.textKey, u18, u22, u3, u39}
    local u51 = useCallback_3(
        function()
            -- Line: 67
            -- upvalues: u22 (val), u39 (val), u27 (val), u18 (val), u7 (val), u3 (val), HttpService (upval), u23 (val)
            if u22 then
                return
            end

            u39()

            u27.current[u18] = u7.textKey
            u23(
                (pcall(function() -- Line: 73; upvalues: u3 (upval), u7 (upval), HttpService (upval), u27 (upval)
                    u3:SetItem(u7.storageKey, (HttpService:JSONEncode(u27.current)))
                    u3:Flush()
                end))
            )
        end,
        v4
    )
    local useEffect = React.useEffect
    local v5 = {u7.storageKey, u7.textKey, u18, u3, u33}

    useEffect(
        function()
            -- Line: 90
            -- upvalues: u3 (val), u7 (val), HttpService (upval), u27 (val), u18 (val), u23 (val), u33 (val)
            local v1
            local success, err = pcall(function() -- Line: 91; upvalues: u3 (upval), u7 (upval), HttpService (upval)
                local Item = u3:GetItem(u7.storageKey)
                return HttpService:JSONDecode(Item)
            end)
            u27.current = if not success then {} else err

            u23(u27.current[u18] == u7.textKey)

            if not v1 then
                u33()
            end
        end,
        v5
    )

    v5 = {a1, u51, u22}
    React.useEffect(
        function() -- Line: 111; upvalues: u22 (val), MessageFtuxTooltipDismissSignal (upval), a1 (val), u51 (val)
            if u22 then
                return
            end

            local u6 = MessageFtuxTooltipDismissSignal.dismissed:connect(function(a1_2)
                -- Line: 115
                -- upvalues: a1 (upval), u51 (upval)
                if a1_2 == a1 then
                    u51()
                end
            end)

            return function() -- Line: 120; upvalues: u6 (val)
                u6:disconnect()
            end
        end,
        v5
    )

    local u73 = useLocalization({tooltipText = u7.textKey})

    return React.useMemo(
        function() -- Line: 128; upvalues: u73 (val), u22 (val), u51 (val)
            return {text = u73.tooltipText, isDismissed = u22, handleDismiss = u51}
        end,
        {u73.tooltipText, u22, u51}
    )
end