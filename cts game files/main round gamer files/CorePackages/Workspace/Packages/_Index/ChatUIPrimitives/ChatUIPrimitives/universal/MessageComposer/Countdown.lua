-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageComposer.Countdown
-- Decompile time: 2.97 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local RunService = game:GetService("RunService")
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useEventConnection = require(Parent.ReactUtils).useEventConnection
local useRobloxLocale = require(ChatUIPrimitives.Hooks.useRobloxLocale)

local function formatRemaining(a1, a2) -- Line: 19; types: a1: number, a2: string
    local v1 = math.max(math.floor(a1 - (DateTime.now()).UnixTimestamp), 0)
    local v2 = if not (v1 >= 3600) then "m:ss" else "HH:mm:ss"

    return DateTime.fromUnixTimestamp(v1):FormatUniversalTime(v2, a2)
end

return function(a1)
    -- Line: 25
    -- upvalues: useRobloxLocale (val), RunService (val), React (val), formatRemaining (val), useEventConnection (val)
    -- upvalues: Foundation (val)
    -- types: a1: table
    local u2 = useRobloxLocale()
    local untilTimestamp = a1.untilTimestamp
    local testHeartbeat = a1.testHeartbeat or RunService.Heartbeat
    local u15, u16 = React.useBinding(formatRemaining(untilTimestamp, u2))
    local v1 = {untilTimestamp, u2, u15, u16}

    useEventConnection(
        testHeartbeat,
        (React.useCallback(
            function() -- Line: 31; upvalues: untilTimestamp (val), u2 (val), u15 (val), u16 (val)
                local v1 = math.max(math.floor(untilTimestamp - (DateTime.now()).UnixTimestamp), 0)
                local v2 = if not (v1 >= 3600) then "m:ss" else "HH:mm:ss"
                local v3 = DateTime.fromUnixTimestamp(v1):FormatUniversalTime(v2, u2)

                if v3 ~= u15:getValue() then
                    u16(v3)
                end
            end,
            v1
        ))
    )

    return React.createElement(
        Foundation.Text,
        {
            tag = "auto-xy text-title-medium text-no-wrap content-default",
            testId = "countdown",
            Text = u15,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end