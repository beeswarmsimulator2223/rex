-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Analytics
-- Decompile time: 3.01 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CorePackages = game:GetService("CorePackages")

game:GetService("GuiService")
game:GetService("CoreGui"):WaitForChild("RobloxGui")
game:GetService("UserInputService")
game:GetService("Players")

local EngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local Cryo = require(CorePackages.Packages.Cryo)
local Parent = script.Parent
local Constants = require(Parent.Constants)

require(Parent.Flags.GetFFlagEnableTopBarAnalytics)()

local u53 = {}
u53.__index = u53

function u53.new()
    -- Line: 42
    -- upvalues: RbxAnalyticsService (val), u53 (val), EngineFeature (val), Cryo (val), Constants (val)
    local v1 = {
        _target = "client",
        _context = "topbar",
        _defaultProps = {
            universeid = tostring(game.GameId),
            placeid = tostring(game.PlaceId),
            sessionid = RbxAnalyticsService:GetSessionId(),
        },
    }
    local u16 = setmetatable(v1, u53)

    if EngineFeature then
        u16._defaultProps.playsessionid = RbxAnalyticsService:GetPlaySessionId()
    end

    function u16._sendEvent(a1, a2)
        -- Line: 59
        -- upvalues: Cryo (upval), u16 (val), RbxAnalyticsService (upval)
        -- types: a1: string
        local v1 = a2 or {}
        local v2 = Cryo.Dictionary.join(u16._defaultProps, v1)

        RbxAnalyticsService:SendEventDeferred(u16._target, u16._context, a1, v2)

        return nil
    end

    function u16._onButtonActivated(a1, a2)
        -- Line: 65
        -- upvalues: u16 (val), Constants (upval)
        -- types: a1: string, a2: boolean
        local _sendEvent = u16._sendEvent
        local EventNameTopBarButtonActivated = Constants.Analytics.EventNameTopBarButtonActivated
        local v1 = {button = a1}
        local StatusActive = if not a2 then
            Constants.Analytics.StatusInactive
        else
            Constants.Analytics.StatusActive
        v1.status = StatusActive

        return _sendEvent(EventNameTopBarButtonActivated, v1)
    end

    return u16
end

function u53.onChatButtonActivated(a1, a2) -- Line: 75; upvalues: Constants (val); types: a1: table, a2: boolean
    return a1._onButtonActivated(Constants.Analytics.ChatButtonName, a2)
end

function u53.onMoreMenuActivated(a1) -- Line: 79; upvalues: Constants (val)
    return a1._onButtonActivated(Constants.Analytics.MoreMenuButtonName, true)
end

function u53.onInventoryActivated(a1, a2) -- Line: 84; upvalues: Constants (val); types: a1: table, a2: boolean
    return a1._onButtonActivated(Constants.Analytics.InventoryButtonName, a2)
end

function u53.onLeaderboardActivated(a1, a2) -- Line: 88; upvalues: Constants (val); types: a1: table, a2: boolean
    return a1._onButtonActivated(Constants.Analytics.LeaderboardButtonName, a2)
end

function u53.onEmotesActivated(a1, a2) -- Line: 92; upvalues: Constants (val); types: a1: table, a2: boolean
    return a1._onButtonActivated(Constants.Analytics.EmotesButtonName, a2)
end

function u53.onShowGamepadNavigationDialog(a1) -- Line: 96; upvalues: Constants (val)
    return a1._sendEvent(Constants.Analytics.ShowGamepadNavigationDialog)
end

function u53.onDismissGamepadNavigationDialog(a1) -- Line: 100; upvalues: Constants (val)
    return a1._sendEvent(Constants.Analytics.DismissGamepadNavigationDialog)
end

u53.default = u53.new()

return u53