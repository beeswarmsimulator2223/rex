-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.PlayerProfile.AddConnectionButton
-- Decompile time: 2.61 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local Foundation = require(CorePackages.Packages.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local Button = Foundation.Button
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local PeopleService = require(CorePackages.Workspace.Packages.PeopleService)

return React.memo(function(a1)
    -- Line: 22
    -- upvalues: useLocalization (val), React (val), PeopleService (val), Players (val), SignalsReact (val)
    -- upvalues: Button (val), ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    local v1 = useLocalization({
        isFriend = "CommonUI.Features.Label.Connection",
        addPerson = "CommonUI.Features.Label.Add",
        requestSent = "CommonUI.Features.Label.Sent",
    })
    local u8 = React.useMemo(
        function() -- Line: 29; upvalues: PeopleService (upval)
            return PeopleService.getService("Constants")
        end,
        {}
    )
    local u13 = React.useMemo(
        function() -- Line: 33; upvalues: PeopleService (upval)
            return PeopleService.getService("PeopleAnalyticsManager")
        end,
        {}
    )
    local u18 = React.useMemo(
        function() -- Line: 37; upvalues: PeopleService (upval)
            return PeopleService.getService("FriendStatusStore")
        end,
        {}
    )
    local useMemo_4 = React.useMemo
    local v2 = {a1.userId}
    local u24 = useMemo_4(
        function() -- Line: 41; upvalues: a1 (val), Players (upval)
            if a1.userId then
                return (Players:GetPlayerByUserId(a1.userId))
            end

            return nil
        end,
        v2
    )
    local v3 = SignalsReact.useSignalState(u18.getFriendButtonText(a1.userId, v1))
    v2 = SignalsReact.useSignalState(u18.getIsFriendButtonDisabled(a1.userId))
    local createElement = React.createElement
    local v4 = {text = v3}
    local Subtle = if not v2 then ButtonVariant.Emphasis else ButtonVariant.Subtle
    v4.variant = Subtle
    v4.fillBehavior = FillBehavior.Fill
    v4.isDisabled = v2
    v4.LayoutOrder = a1.layoutOrder

    function v4.onActivated() -- Line: 54; upvalues: u13 (val), u8 (val), u18 (val), u24 (val)
        u13:trackRequestFriendship(u8.ANALYTICS.ENTRY_POINT.PLAYER_PROFILE)
        u18.sendFriendRequest(u24)
    end

    return createElement(Button, v4)
end)