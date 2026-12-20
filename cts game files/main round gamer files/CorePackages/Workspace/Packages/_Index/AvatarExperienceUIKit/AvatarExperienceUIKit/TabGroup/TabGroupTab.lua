-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.TabGroup.TabGroupTab
-- Decompile time: 2.88 ms

local AvatarExperienceUIKit = script:FindFirstAncestor("AvatarExperienceUIKit")
local Parent = AvatarExperienceUIKit.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local getFixedTabHeight = require(AvatarExperienceUIKit.Utils.getFixedTabHeight)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXCategoryMenuVisualFixes = AvatarExperienceFlags.FFlagAXCategoryMenuVisualFixes
local FFlagAXCategoryTabFullRowTapArea = AvatarExperienceFlags.FFlagAXCategoryTabFullRowTapArea
local FFlagLuaAppAddTestIdsForArrow = (require(Parent.SharedFlags)).FFlagLuaAppAddTestIdsForArrow
local Text = Foundation.Text
local View = Foundation.View
local u29 = {Transparency = 1}
local u30 = {
    FillDirection = Enum.FillDirection.Vertical,
    HorizontalAlignment = Enum.HorizontalAlignment.Left,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder,
}
local u35 = {Transparency = 1}
local u36 = {offset = 0}

return (React.forwardRef(function(a1, a2)
    -- Line: 57
    -- upvalues: useTokens (val), React (val), View (val), u29 (val), FFlagAXCategoryMenuVisualFixes (val)
    -- upvalues: getFixedTabHeight (val), u30 (val), FFlagAXCategoryTabFullRowTapArea (val), u36 (val)
    -- upvalues: FFlagLuaAppAddTestIdsForArrow (val), Text (val), u35 (val)
    -- types: a1: table
    local v1 = useTokens()
    local activeTextStyle = if not a1.isActive then
        a1.textStyle or v1.Color.Content.Muted
    else
        a1.activeTextStyle or v1.Color.Content.Emphasis
    local fontStyle = a1.fontStyle or v1.Typography.TitleLarge
    local padding = a1.padding
        or Vector2.new(v1.Padding.Small, v1.Padding.Medium)
    local createElement = React.createElement
    local v2 = {ref = a2, onActivated = a1.onActivated, backgroundStyle = u29}
    v2.padding = if not FFlagAXCategoryMenuVisualFixes then
        padding
    else
        Vector2.new(padding.X, 0)
    local v3 = if not FFlagAXCategoryMenuVisualFixes then
        UDim2.fromScale(0, 0)
    else
        UDim2.fromOffset(0, getFixedTabHeight(v1))
    v2.Size = v3
    v2.AutomaticSize = if not FFlagAXCategoryMenuVisualFixes then
        Enum.AutomaticSize.XY
    else
        Enum.AutomaticSize.X
    v2.layout = if not FFlagAXCategoryMenuVisualFixes then nil else u30
    v2.cursor = if not FFlagAXCategoryMenuVisualFixes then
        nil
    else
        if not FFlagAXCategoryTabFullRowTapArea then nil else u36
    v2.LayoutOrder = a1.LayoutOrder
    v2.testId = if not FFlagLuaAppAddTestIdsForArrow then nil else a1.testId

    return createElement(
        View,
        v2,
        {
            Text = React.createElement(
                Text,
                {
                    Text = a1.text,
                    textStyle = activeTextStyle,
                    fontStyle = fontStyle,
                    Size = UDim2.fromScale(0, 0),
                    AutomaticSize = Enum.AutomaticSize.XY,
                    backgroundStyle = u35,
                }
            ),
        }
    )
end))