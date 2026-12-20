-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Navigation.ShortcutBar.ShortcutBar
-- Decompile time: 7.79 ms

local UserInputService = game:GetService("UserInputService")
local Parent_3 = script.Parent.Parent
local Parent = Parent_3.Parent.Parent
local Parent_2 = Parent.Parent
local UIBloxConfig = require(Parent.UIBloxConfig)
local React = require(Parent_2.React)
local ReactOtter = require(Parent_2.ReactOtter)
local Foundation = require(Parent_2.Foundation)
local ReactUtils = require(Parent_2.ReactUtils)
local useDelayedActionHandler = ReactUtils.useDelayedActionHandler
local useEventConnection = ReactUtils.useEventConnection
local Object = (require(Parent_2.LuauPolyfill)).Object
local useStyle = require(Parent.Core.Style.useStyle)

require(script.Parent.Types)

local Shortcut = require(script.Parent.Shortcut)
local useInputType = require(Parent.Utility.useInputType)
local Utilities = require(Parent_3.Utilities)

require(Parent.Enums.InputType)

local u58 = {dampingRatio = 2, frequency = 3}
local u59 = {
    spacingTop = 12,
    spacingTrailing = 30,
    spacingBottom = 12,
    spacingLeading = 18,
    itemsGap = 24,
    itemIconLabelGap = 6,
    actionTextSpacingLeading = 12,
    items = {},
}

return function(a1)
    -- Line: 71
    -- upvalues: Object (val), u59 (val), useStyle (val), Foundation (val), UIBloxConfig (val), React (val)
    -- upvalues: useInputType (val), ReactOtter (val), useDelayedActionHandler (val), u58 (val), Utilities (val)
    -- upvalues: useEventConnection (val), UserInputService (val), Shortcut (val)
    -- types: a1: table
    local v1
    local u328 = Object.assign(
        {},
        u59,
        a1
    )
    local v2 = useStyle()
    local v3 = Foundation.Hooks.useTokens()
    local v4 = nil
    local v5 = nil
    local v6 = nil
    local v7 = nil
    local v8 = nil
    local v9 = nil
    local v10 = nil

    if UIBloxConfig.useTokenizedShortcutBar then
        v4 = a1.spacingTop or v3.Padding.Small
        v5 = a1.spacingTrailing or v3.Padding.XLarge
        v6 = a1.spacingBottom or v3.Padding.Small
        v7 = a1.spacingLeading or v3.Padding.Medium
        v8 = a1.itemsGap or v3.Gap.Large
        v9 = a1.itemIconLabelGap or v3.Gap.XSmall
        v10 = a1.actionTextSpacingLeading or v3.Padding.Small
    end

    local v11 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0.5, 0)}
        ),
    }
    v11.Padding = React.createElement(
        "UIPadding",
        {
            PaddingTop = UDim.new(0, v4 or u328.spacingTop),
            PaddingRight = UDim.new(0, v5 or u328.spacingTrailing),
            PaddingBottom = UDim.new(0, v6 or u328.spacingBottom),
            PaddingLeft = UDim.new(0, v7 or u328.spacingLeading),
        }
    )
    v11.ListLayout = React.createElement(
        "UIListLayout",
        {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, v8 or u328.itemsGap),
        }
    )
    local u200 = useInputType()
    local v12, u205 = ReactOtter.useAnimatedBinding(0)
    local u216 = useDelayedActionHandler(
        if not u328.transitionDelaySeconds then 0 else u328.transitionDelaySeconds,
        0.1,
        function() -- Line: 114; upvalues: u205 (val), ReactOtter (upval), u58 (upval)
            u205(ReactOtter.spring(0, u58))
        end
    )
    local v13, u228 = React.useState(Utilities.filterItems(u328.items, u200))

    useEventConnection(
        UserInputService.InputChanged,
        function() -- Line: 119; upvalues: u328 (val), u205 (val), ReactOtter (upval), u58 (upval), u216 (val)
            if u328.transitionDelaySeconds then
                u205(ReactOtter.spring(1, u58))
                u216()
            end
        end
    )

    local useEffect = React.useEffect
    local v14 = {u200, u328.items}

    useEffect(
        function() -- Line: 129; upvalues: u228 (val), Utilities (upval), u328 (val), u200 (val)
            u228(Utilities.filterItems(u328.items, u200))
        end,
        v14
    )

    for i, v in ipairs(v13) do
        v1 = "Item" .. tostring(i)
        v11[v1] = (React.createElement(
            Shortcut,
            {
                index = i,
                iconLabelGap = v9 or u328.itemIconLabelGap,
                actionTextSpacingLeading = v10 or u328.actionTextSpacingLeading,
                publicProps = v,
            }
        ))
    end

    if not (#v13 > 0) then
        return nil
    end

    local OverMedia_0 = v2.Tokens.Color.OverMedia.OverMedia_0

    return React.createElement(
        "CanvasGroup",
        {
            BackgroundTransparency = 1,
            Position = u328.position,
            AnchorPoint = u328.anchorPoint,
            GroupTransparency = if not u328.transitionDelaySeconds then 0 else v12,
            AutomaticSize = Enum.AutomaticSize.XY,
        },
        {
            ShortcutBarComponent = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.fromOffset(0, 0),
                    BackgroundColor3 = OverMedia_0.Color3,
                    BackgroundTransparency = OverMedia_0.Transparency,
                    AutomaticSize = Enum.AutomaticSize.XY,
                },
                v11
            ),
        }
    )
end