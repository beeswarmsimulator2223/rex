-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Hooks.useKeystrokeCollection
-- Decompile time: 7.49 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Players = game:GetService("Players")
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local default = require(Parent.LoggingProtocol).default
local KeystrokeEvent = require(AppChat.Analytics.KeystrokeEvent)
local getFIntAppChatBehaviorCollectionEnabledPercentage = require(AppChat.Flags.getFIntAppChatBehaviorCollectionEnabledPercentage)
local u33 = {Enum.KeyCode.Return, Enum.KeyCode.KeypadEnter}

return function(a1)
    -- Line: 31
    -- upvalues: React (val), getAppFeaturePolicies (val), getFIntAppChatBehaviorCollectionEnabledPercentage (val)
    -- upvalues: Players (val), default (val), KeystrokeEvent (val), Cryo (val), u33 (val)
    -- types: a1: table
    local u4 = React.useRef(false)
    local u8 = React.useRef({})
    local u12 = React.useRef({})
    local u16 = React.useRef({})

    React.useEffect(
        function()
            -- Line: 37
            -- upvalues: getAppFeaturePolicies (upval), getFIntAppChatBehaviorCollectionEnabledPercentage (upval)
            -- upvalues: Players (upval), u4 (val)
            local v1 = (getAppFeaturePolicies()).getKeystrokeCollectionEnabled()
            local v2 = getFIntAppChatBehaviorCollectionEnabledPercentage()

            if v2 > 0 and Players.LocalPlayer and v1 then
                u4.current = Players.LocalPlayer.UserId % 100 < v2
            end
        end,
        {}
    )

    local useCallback = React.useCallback
    local v1 = {a1.eventLoggingFunc}
    local u27 = useCallback(
        function(a1_2)
            -- Line: 45
            -- upvalues: u8 (val), a1 (val), default (upval), KeystrokeEvent (upval), u12 (val), u16 (val)
            -- types: a1_2: string
            if #u8.current >= 0 then
                a1.eventLoggingFunc(
                    default,
                    KeystrokeEvent,
                    {},
                    {
                        chatContext = a1_2,
                        keyPressedData = table.concat(u8.current, ","),
                        eventTypeData = table.concat(u12.current, ","),
                        timestampData = table.concat(u16.current, ","),
                    }
                )

                u8.current = {}
                u12.current = {}
                u16.current = {}
            end
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v2 = {u27, a1.maxKeystrokeDataLength}
    local v3 = useCallback_2(
        function(a1_2, a2)
            -- Line: 59
            -- upvalues: u4 (val), u8 (val), u12 (val), u16 (val), Cryo (upval), u33 (upval), a1 (val), u27 (val)
            -- types: a1_2: boolean
            if not u4.current then
                return
            end

            if a1_2 then
                table.insert(u8.current, a2.Name)
                table.insert(u12.current, 0)
                table.insert(u16.current, (DateTime.now()).UnixTimestampMillis)
            elseif not (Cryo.List.find(u33, a2) ~= nil) or #u8.current ~= 0 then
                table.insert(u8.current, a2.Name)
                table.insert(u12.current, 1)
                table.insert(u16.current, (DateTime.now()).UnixTimestampMillis)
            end

            local v1 = #u8.current

            if (a1.maxKeystrokeDataLength or 200) <= v1 then
                u27("UAMaxLengthReached")
            end
        end,
        v2
    )
    local useCallback_3 = React.useCallback
    local v4 = {u27, a1.maxKeystrokeDataLength}
    local v5 = {u27}

    return {
        recordKeystroke = v3,
        recordTextChange = useCallback_3(
            function(a1_2)
                -- Line: 84
                -- upvalues: u4 (val), u8 (val), u16 (val), a1 (val), u27 (val)
                -- types: a1_2: string
                if not u4.current then
                    return
                end

                table.insert(u8.current, (string.sub(a1_2, -1)))
                table.insert(u16.current, (DateTime.now()).UnixTimestampMillis)

                local v1 = #u8.current

                if (a1.maxKeystrokeDataLength or 200) <= v1 then
                    u27("UAMaxLengthReached")
                end
            end,
            v4
        ),
        sendKeystrokeEventOnSend = React.useCallback(
            function() -- Line: 99; upvalues: u4 (val), u27 (val)
                if u4.current then
                    u27("UASendPressed")
                end
            end,
            v5
        ),
    }
end