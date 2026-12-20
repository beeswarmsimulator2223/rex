-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.VIPServerPostPurchase.useVIPServerJoinViewModel
-- Decompile time: 4.84 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local ContextActionService = game:GetService("ContextActionService")
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(script.Parent.VIPServerJoinView)
require(PurchasePrompt.types)

local u27 = {event_type = "show", component = "join_private_server_modal"}
local u28 = {event_type = "click", component = "private_server_config", subcomponent = "join_now_btn"}
local u29 = {event_type = "click", component = "private_server_config", subcomponent = "not_now_btn"}

return function(a1)
    -- Line: 32
    -- upvalues: useLocalization (val), React (val), u27 (val), u28 (val), u29 (val), ContextActionService (val)
    -- types: a1: table
    local v1 = useLocalization({
        title = "Feature.PrivateServers.Label.YourPrivateServerIsReadyToJoin",
        join = "Common.VisitGame.Label.Play",
        somethingWentWrong = "CommonUI.Messages.Response.SomethingWentWrong",
    })
    local v2, u8 = React.useState(false)
    local v3, u13 = React.useState(false)
    local u17 = React.useRef(false)
    local u21 = React.useRef(nil)

    React.useEffect(
        function() -- Line: 46; upvalues: a1 (val), u27 (upval)
            a1.logEvent(u27)
        end,
        {}
    )

    React.useEffect(
        function() -- Line: 50; upvalues: u21 (val)
            return function() -- Line: 51; upvalues: u21 (upval)
                if u21.current then
                    u21.current()
                end
            end
        end,
        {}
    )

    local useCallback = React.useCallback
    local v4 = {a1.teleport, a1.vipServerAccessCode, a1.logEvent}
    local v5 = useCallback(
        function() -- Line: 58; upvalues: u17 (val), u8 (val), u13 (val), a1 (val), u28 (upval), u21 (val)
            if u17.current then
                return
            end

            u17.current = true
            u8(true)
            u13(false)
            a1.logEvent(u28)

            u21.current = a1.teleport(
                a1.vipServerAccessCode,
                function() -- Line: 67; upvalues: u17 (upval), u8 (upval), u13 (upval)
                    u17.current = false
                    u8(false)
                    u13(true)
                end
            )
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v6 = {a1.onClose, a1.logEvent}
    local v7 = useCallback_2(
        function() -- Line: 74; upvalues: a1 (val), u29 (upval)
            a1.logEvent(u29)
            a1.onClose()
        end,
        v6
    )
    local u50 = React.useRef(v7)
    u50.current = v7

    React.useEffect(
        function() -- Line: 82; upvalues: ContextActionService (upval), u50 (val)
            local v1 = ContextActionService
            local ButtonB = Enum.KeyCode.ButtonB

            v1:BindCoreAction(
                "VIPServerJoinCloseButtonBind",
                function(a1, a2) -- Line: 83; upvalues: u50 (upval)
                    if a2 == Enum.UserInputState.Begin then
                        u50.current()
                    end
                end,
                false,
                ButtonB
            )

            return function() -- Line: 88; upvalues: ContextActionService (upval)
                ContextActionService:UnbindCoreAction("VIPServerJoinCloseButtonBind")
            end
        end,
        {}
    )

    return {
        locales = v1,
        serverName = a1.serverName,
        gameName = a1.gameName,
        thumbnailUrl = a1.thumbnailUrl,
        hasError = v3,
        isJoining = v2,
        onJoin = v5,
        onClose = v7,
        focusRootRef = a1.focusRootRef,
        joinButtonRef = a1.joinButtonRef,
    }
end