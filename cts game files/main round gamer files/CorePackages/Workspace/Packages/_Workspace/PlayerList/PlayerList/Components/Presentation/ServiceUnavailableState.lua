-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.ServiceUnavailableState
-- Decompile time: 6.08 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local View = Foundation.View
local Empty = Foundation.Empty
local IconSize = Foundation.Enums.IconSize
local FFlagPlayerListLocalizeGameText = require(Parent_2.Flags.FFlagPlayerListLocalizeGameText)
local useLegacyAndTransparencyAwarePanelStyle = require(Parent_2.Hooks.useLegacyAndTransparencyAwarePanelStyle)

local function u28() -- Line: 16
end

return React.memo(function(a1)
    -- Line: 25
    -- upvalues: useLegacyAndTransparencyAwarePanelStyle (val), FFlagPlayerListLocalizeGameText (val)
    -- upvalues: useLocalization (val), React (val), View (val), Empty (val), IconSize (val), u28 (val)
    -- types: a1: table
    local body, retry
    local v1 = useLegacyAndTransparencyAwarePanelStyle(a1.useLegacyPanelStyling)

    if not FFlagPlayerListLocalizeGameText then
        body = "Leaderboard unavailable. Please try again later."
        retry = "Retry"
    else
        local v2 = useLocalization({body = "InGame.PlayerList.LeaderboardUnavailable", retry = "InGame.PlayerList.Retry"})
        body = v2.body
        retry = v2.retry
    end

    local createElement = React.createElement
    local v3 = {
        tag = v1.panelTag,
        LayoutOrder = a1.layoutOrder,
        backgroundStyle = v1.backgroundStyle,
    }
    local v4 = {}
    local createElement_2 = React.createElement
    local v5 = {icon = {name = "triangle-exclamation", size = IconSize.Large}, text = body}
    local v6 = {text = retry}
    local onRetry = a1.onRetry or u28
    v6.onActivated = onRetry
    v5.button = v6
    v4.Content = createElement_2(Empty, v5)

    return createElement(View, v3, v4)
end)