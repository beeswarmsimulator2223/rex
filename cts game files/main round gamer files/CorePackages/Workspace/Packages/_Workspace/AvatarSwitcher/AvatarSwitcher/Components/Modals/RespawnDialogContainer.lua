-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.Modals.RespawnDialogContainer
-- Decompile time: 8.13 ms

local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local Parent = AvatarSwitcher.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useEventConnection = (require(Parent.ReactUtils)).useEventConnection
local sendAXCounterV2 = (require(Parent.AvatarExperienceAnalytics)).sendAXCounterV2
local RespawnChoiceDialog = require(AvatarSwitcher.Components.Modals.RespawnChoiceDialog)
local RespawnLaterDialog = require(AvatarSwitcher.Components.Modals.RespawnLaterDialog)
local getAvatarSwitcherStore = require(AvatarSwitcher.Stores.getAvatarSwitcherStore)
local respawnAvatar = require(AvatarSwitcher.Utils.respawnAvatar)
local Constants = require(AvatarSwitcher.Constants)
local FFlagAvatarSwitcherCounters = (require(Parent.AvatarExperienceFlags)).FFlagAvatarSwitcherCounters

return function(a1)
    -- Line: 31
    -- upvalues: SignalsReact (val), getAvatarSwitcherStore (val), React (val), useEventConnection (val)
    -- upvalues: FFlagAvatarSwitcherCounters (val), sendAXCounterV2 (val), Constants (val), respawnAvatar (val)
    -- upvalues: RespawnChoiceDialog (val), RespawnLaterDialog (val)
    -- types: a1: table
    local u4 = SignalsReact.useSignalState(getAvatarSwitcherStore)
    local v1 = SignalsReact.useSignalState(u4.getRespawnPromptShown)
    local u12, v2 = React.useState(function() -- Line: 35; upvalues: a1 (val)
        return (a1.getRespawnBehaviour())
    end)

    useEventConnection(
        a1.respawnBehaviorChangedEvent.Event,
        v2,
        {}
    )

    local useCallback = React.useCallback
    local v3 = {a1.getRespawnBehaviour, a1.toggleWindow}
    local v4 = useCallback(
        function()
            -- Line: 42
            -- upvalues: u4 (val), a1 (val), FFlagAvatarSwitcherCounters (upval), sendAXCounterV2 (upval)
            -- upvalues: Constants (upval), respawnAvatar (upval)
            u4.toggleRespawnPrompt(false)
            a1.toggleWindow()

            if FFlagAvatarSwitcherCounters then
                sendAXCounterV2(Constants.Counters.ConfirmRespawn)
            end

            u4.switchAvatar()
            respawnAvatar(a1.getRespawnBehaviour)
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v5 = {a1.toggleWindow}
    local v6 = useCallback_2(
        function()
            -- Line: 53
            -- upvalues: u4 (val), a1 (val), FFlagAvatarSwitcherCounters (upval), sendAXCounterV2 (upval)
            -- upvalues: Constants (upval), u12 (val)
            u4.toggleRespawnPrompt(false)
            a1.toggleWindow()

            if FFlagAvatarSwitcherCounters then
                sendAXCounterV2(
                    Constants.Counters.DeferRespawn,
                    {respawnEnabled = tostring(u12)}
                )
            end

            u4.switchAvatar()
        end,
        v5
    )
    v3 = React.useCallback(
        function()
            -- Line: 63
            -- upvalues: FFlagAvatarSwitcherCounters (upval), sendAXCounterV2 (upval), Constants (upval), u4 (val)
            if FFlagAvatarSwitcherCounters then
                sendAXCounterV2(Constants.Counters.CancelSwitchAvatar)
            end

            u4.toggleRespawnPrompt(false)
        end,
        {}
    )

    return React.createElement(
        React.Fragment,
        nil,
        {
            RespawnChoiceDialog = v1
                and u12
                    and React.createElement(
                        RespawnChoiceDialog,
                        {onConfirm = v4, onDefer = v6, onClose = v3}
                    ),
            RespawnLaterDialog = v1
                and not u12
                    and React.createElement(
                        RespawnLaterDialog,
                        {onDefer = v6, onClose = v3}
                    ),
        }
    )
end