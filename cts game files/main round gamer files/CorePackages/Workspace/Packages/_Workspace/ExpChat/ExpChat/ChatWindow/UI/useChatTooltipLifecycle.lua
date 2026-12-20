-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.UI.useChatTooltipLifecycle
-- Decompile time: 6.97 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Config = require(ExpChat.Config)
local GetTransparencyStore = require(ExpChat.Stores.GetTransparencyStore)
local GetChatTooltipStore = require(ExpChat.Stores.GetChatTooltipStore)

require(ExpChat.Stores.GetChatTooltipStore.createChatTooltipStore)

return function(a1)
    -- Line: 49
    -- upvalues: GetChatTooltipStore (val), GetTransparencyStore (val), SignalsReact (val), React (val), Config (val)
    -- types: a1: table
    local tooltipKey = a1.tooltipKey
    local targetTextChannel = a1.targetTextChannel
    local v1 = GetChatTooltipStore(false)
    local v2 = GetTransparencyStore(false)
    local u14 = SignalsReact.useSignalState(v1.getShouldShow(tooltipKey))
    local u18 = SignalsReact.useSignalState(v1.getIsScreenWideEnough)
    local getIsFocused = v2.getIsFocused or v2.getIsTextBoxFocused
    local u25 = SignalsReact.useSignalState(v2.getLastActivity)
    local u30 = SignalsReact.useSignalState(getIsFocused)
    local u34, u35 = React.useState(true)
    local u39, u40 = React.useState(false)
    local u44 = React.useRef(false)
    local u48 = React.useRef(0)
    local u53 = React.useRef(targetTextChannel)
    local setIsDismissed = v1.setIsDismissed
    local reportImpression = v1.reportImpression
    local v3 = {tooltipKey, setIsDismissed, reportImpression}
    local u65 = React.useCallback(
        function() -- Line: 71; upvalues: u44 (val), reportImpression (val), tooltipKey (val), setIsDismissed (val)
            if not u44.current then
                u44.current = true
                reportImpression(tooltipKey)
            end

            setIsDismissed(tooltipKey, true)
        end,
        v3
    )
    local v4 = {u25, u30}

    React.useEffect(
        function() -- Line: 79; upvalues: u30 (val), u35 (val), Config (upval), u25 (val)
            if u30 then
                u35(true)
                return nil
            end

            local v1 = Config.ChatWindowBackgroundFadeOutTime - (os.clock() - u25)

            if v1 <= 0 then
                u35(false)
                return nil
            end

            u35(true)

            local u23 = task.delay(
                v1,
                function() -- Line: 93; upvalues: u35 (upval)
                    u35(false)
                end
            )

            return function() -- Line: 96; upvalues: u23 (val)
                task.cancel(u23)
            end
        end,
        v4
    )

    v4 = {u34, u18, u39, u14}
    React.useEffect(
        function() -- Line: 105; upvalues: u34 (val), u18 (val), u39 (val), u14 (val), u48 (val), u40 (val)
            if u34 and u18 and not u39 and u14 then
                local u6 = os.clock()
                local u16 = task.delay(
                    math.max(0, 10 - u48.current),
                    function() -- Line: 112; upvalues: u40 (upval)
                        u40(true)
                    end
                )

                return function() -- Line: 115; upvalues: u48 (upval), u6 (val), u16 (val)
                    local v1 = u48
                    v1.current = v1.current + (os.clock() - u6)

                    task.cancel(u16)
                end
            end

            return nil
        end,
        v4
    )

    v4 = {u39, u65}
    React.useEffect(
        function() -- Line: 122; upvalues: u39 (val), u65 (val)
            if not u39 then
                return nil
            end

            local u5 = task.delay(
                1,
                function() -- Line: 126; upvalues: u65 (upval)
                    u65()
                end
            )

            return function() -- Line: 129; upvalues: u5 (val)
                task.cancel(u5)
            end
        end,
        v4
    )

    v4 = {targetTextChannel, u14, u39}
    React.useEffect(
        function() -- Line: 135; upvalues: u53 (val), targetTextChannel (val), u14 (val), u39 (val), u40 (val)
            local current = u53.current
            u53.current = targetTextChannel

            if current and current ~= targetTextChannel and u14 and not u39 then
                u40(true)
            end
        end,
        v4
    )

    local v5 = u14 and u34 and u18 and not u39

    return {isActive = v5, onDismiss = u65}
end