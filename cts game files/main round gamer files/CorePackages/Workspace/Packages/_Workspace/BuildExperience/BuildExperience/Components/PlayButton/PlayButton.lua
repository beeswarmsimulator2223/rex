-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PlayButton.PlayButton
-- Decompile time: 2.73 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local IconButton = Foundation.IconButton
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local DisabledPlaytestTooltip = require(script.Parent.DisabledPlaytestTooltip)

return function(a1)
    -- Line: 29
    -- upvalues: React (val), ButtonVariant (val), InputSize (val), IconButton (val), DisabledPlaytestTooltip (val)
    -- upvalues: View (val)
    -- types: a1: table
    local activeIcon = if not a1.isActive then a1.inActiveIcon else a1.activeIcon
    local u7 = a1.isDisabled == true
    local v1, u12 = React.useState(false)
    local useCallback = React.useCallback
    local v2 = {u7, a1.onActivated}
    local v3 = useCallback(
        function() -- Line: 34; upvalues: u7 (val), u12 (val), a1 (val)
            if u7 then
                u12(function(a1) -- Line: 36; types: a1: boolean
                    return not a1
                end)
                return
            end

            a1.onActivated()
        end,
        v2
    )
    local v4 = React.useCallback(
        function() -- Line: 44; upvalues: u12 (val)
            u12(false)
        end,
        {}
    )
    v2 = {isCircular = true, icon = activeIcon}
    local variant = a1.variant or ButtonVariant.OverMedia
    v2.variant = variant
    v2.size = InputSize.Medium
    local v5 = u7 or a1.isUnavailable == true
    v2.isDisabled = v5
    v2.onActivated = v3
    v2.LayoutOrder = if not u7 then a1.LayoutOrder else nil
    v2.testId = if not u7 then "build-header-play-button" else nil
    v5 = React.createElement(IconButton, v2)

    if not u7 then
        return v5
    end

    return React.createElement(
        DisabledPlaytestTooltip,
        {LayoutOrder = a1.LayoutOrder, isOpen = v1, onPressedOutside = v4},
        {
            PlayButtonAnchor = React.createElement(
                View,
                {
                    tag = "auto-xy",
                    testId = "build-header-play-button",
                    onActivated = v3,
                    selection = {Selectable = true},
                },
                {Button = v5}
            ),
        }
    )
end