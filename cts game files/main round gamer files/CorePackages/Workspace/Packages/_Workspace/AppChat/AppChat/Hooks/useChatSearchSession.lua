-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useChatSearchSession
-- Decompile time: 4.56 ms

local HttpService = game:GetService("HttpService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local ChatActiveFilter = require(AppChat.Analytics.Enums.ChatActiveFilter)
local ChatLandingTelemetryEvents = require(AppChat.Components.ChatLanding.ChatLandingTelemetryEvents)
local ChatLandingTelemetryLayer = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local ChatLandingTelemetryState = require(AppChat.Contexts.TelemetryState.ChatLandingTelemetryState)
local useTelemetry = require(AppChat.Telemetry.useTelemetry)

return function(a1, a2)
    -- Line: 25
    -- upvalues: ChatLandingTelemetryState (val), useTelemetry (val), ChatLandingTelemetryLayer (val), React (val)
    -- upvalues: Cryo (val), HttpService (val), ChatActiveFilter (val), ChatLandingTelemetryEvents (val)
    -- types: a1: boolean, a2: boolean
    local u4 = ChatLandingTelemetryState.useMergeState()
    local v1 = useTelemetry(ChatLandingTelemetryLayer.Context)
    local u12 = React.useRef(nil)
    local u16 = React.useRef(nil)
    local u20 = React.useRef(v1.emit)
    u20.current = v1.emit
    local v2 = {u4}
    local u27 = React.useCallback(
        function() -- Line: 35; upvalues: u12 (val), u4 (val), Cryo (upval)
            if u12.current == nil then
                return
            end

            u12.current = nil
            u4({searchSessionId = Cryo.None, activeFilters = Cryo.None})
        end,
        v2
    )

    if not a1 then
        if not a1 then
            u27()
        end
    elseif u12.current == nil then
        u12.current = HttpService:GenerateGUID(false)
        u4({
            searchSessionId = u12.current,
            activeFilters = {
                if not a2 then ChatActiveFilter.SearchClient else ChatActiveFilter.SearchServer,
            },
        })
    elseif not a1 then
        u27()
    end

    local v3 = {a1, a2, u4, u27}
    React.useEffect(
        function()
            -- Line: 59
            -- upvalues: a1 (val), u12 (val), u16 (val), u20 (val), ChatLandingTelemetryEvents (upval)
            if not a1 then
                return
            end

            local current = u12.current

            if current ~= nil and u16.current ~= current then
                u16.current = current
                u20.current(
                    ChatLandingTelemetryEvents.SearchStarted,
                    {}
                )
            end
        end,
        v3
    )

    React.useEffect(
        function() -- Line: 76; upvalues: u27 (val)
            return u27
        end,
        {}
    )
end