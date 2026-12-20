-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.RobuxBalance.RobuxBalance
-- Decompile time: 3.71 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local CursorType = Foundation.Enums.CursorType
local useCursor = Foundation.Hooks.useCursor
local FFlagAXResetAvatarButton = AvatarExperienceFlags.FFlagAXResetAvatarButton
local FFlagAXRobuxBalanceAndPhotoboothButtonOverMedia = AvatarExperienceFlags.FFlagAXRobuxBalanceAndPhotoboothButtonOverMedia

return (React.forwardRef(function(a1, a2)
    -- Line: 23
    -- upvalues: Foundation (val), useCursor (val), CursorType (val), React (val), FFlagAXResetAvatarButton (val)
    -- upvalues: FFlagAXRobuxBalanceAndPhotoboothButtonOverMedia (val)
    -- types: a1: table
    local u5 = Foundation.Hooks.useTokens()
    local v1 = useCursor(CursorType.SmallPill)
    local v2, u14 = React.useBinding(false)
    local v3 = React.useCallback(
        function(a1) -- Line: 30; upvalues: Foundation (upval), u14 (val)
            if a1 == Foundation.Enums.ControlState.Default then
                u14(false)
                return
            end

            if a1 == Foundation.Enums.ControlState.Hover then
                u14(true)
            end
        end,
        {}
    )
    local createElement = React.createElement
    local View = Foundation.View
    local v4 = {
        testId = "RobuxBalance",
        tag = if not FFlagAXResetAvatarButton then
            "row auto-xy align-y-center radius-circle padding-x-large gap-xsmall size-0-1100"
        else
            "row auto-xy align-y-center radius-circle padding-x-large gap-xsmall size-0-1000",
        ref = a2,
        onActivated = a1.onActivated,
        onStateChanged = if not FFlagAXRobuxBalanceAndPhotoboothButtonOverMedia then v3 else nil,
    }
    local OverMedia_0 = if not FFlagAXRobuxBalanceAndPhotoboothButtonOverMedia then
        v2:map(function(a1) -- Line: 52; upvalues: u5 (val)
            if a1 then
                return u5.Color.Shift.Shift_200
            end

            return u5.Color.Surface.Surface_0
        end)
    else
        u5.Color.OverMedia.OverMedia_0
    v4.backgroundStyle = OverMedia_0
    v4.stateLayer = if not FFlagAXRobuxBalanceAndPhotoboothButtonOverMedia then
        {affordance = Foundation.Enums.StateLayerAffordance.None}
    else
        nil
    v4.selection = {Selectable = true, SelectionImageObject = v1, NextSelectionLeft = a1.NextSelectionLeft}

    return createElement(
        View,
        v4,
        {
            RobuxBalanceIcon = React.createElement(
                Foundation.Icon,
                {
                    name = "robux",
                    LayoutOrder = 1,
                    testId = "RobuxBalanceIcon",
                    style = u5.Color.ActionStandard.Foreground,
                    size = Foundation.Enums.IconSize.Small,
                }
            ),
            RobuxBalanceText = React.createElement(
                Foundation.Text,
                {
                    tag = "auto-xy",
                    testId = "RobuxBalanceText",
                    LayoutOrder = 2,
                    Text = a1.text,
                    textStyle = u5.Color.Content.Emphasis,
                    fontStyle = u5.Typography.LabelMedium,
                    selection = {Selectable = false},
                }
            ),
        }
    )
end))