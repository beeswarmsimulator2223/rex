-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.ItemsView.AvatarItemsView
-- Decompile time: 8.92 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Skeleton = Foundation.Skeleton
local useTokens = Foundation.Hooks.useTokens
local ViewType = require(AvatarExperienceInspectAndBuy.Enums.ViewType)

require(AvatarExperienceInspectAndBuy.Types)

local ItemCardRowContainer = require(AvatarExperienceInspectAndBuy.Components.ItemsView.ItemCardRowContainer)

local function u27(a1, a2) -- Line: 45; upvalues: ViewType (val)
    if a1 == ViewType.WideLandscape then
        return {
            left = UDim.new(0, a2.Padding.XLarge),
            right = UDim.new(0, a2.Padding.XLarge),
            bottom = UDim.new(0, a2.Padding.Large),
        }
    end

    if a1 == ViewType.Compact then
        return {
            left = UDim.new(0, a2.Padding.Large),
            right = UDim.new(0, a2.Padding.Large),
            bottom = UDim.new(0, a2.Padding.Large),
        }
    end

    return {
        top = UDim.new(0, a2.Padding.Medium),
        left = UDim.new(0, a2.Margin.Large * 2),
        right = UDim.new(0, a2.Margin.Large * 2),
        bottom = UDim.new(0, a2.Padding.Large),
    }
end

return (React.forwardRef(function(a1, a2)
    -- Line: 68
    -- upvalues: useTokens (val), React (val), ViewType (val), u27 (val), ItemCardRowContainer (val), Skeleton (val)
    -- types: a1: table
    local u3 = useTokens()
    local u5 = a1.headerHeightOffset or 0
    local u7 = a1.actionBarHeightOffset or 0
    local useMemo = React.useMemo
    local v1 = {a1.view, u3}
    local u14 = useMemo(
        function() -- Line: 73; upvalues: a1 (val), ViewType (upval), u3 (val)
            if a1.view == ViewType.Wide then
                return u3.Size.Size_2500
            end

            return u3.Size.Size_2000
        end,
        v1
    )

    return React.createElement(
        "ScrollingFrame",
        {
            ScrollBarThickness = 0,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 2,
            Size = React.useMemo(
                function() -- Line: 130; upvalues: a1 (val), ViewType (upval), u5 (val), u3 (val), u7 (val)
                    if a1.view == ViewType.Compact then
                        return UDim2.new(1, 0, 1, -u5 - u3.Padding.Small - u7)
                    end

                    return UDim2.new(1, 0, 1, -u5 - u3.Padding.Small)
                end,
                {a1.view, u5, u3, u7}
            ),
            Position = UDim2.new(0, 0, 0, u5),
            CanvasSize = UDim2.new(1, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ref = a2,
        },
        React.useCallback(
            function()
                -- Line: 81
                -- upvalues: u27 (upval), a1 (val), u3 (val), React (upval), ItemCardRowContainer (upval), u14 (val)
                -- upvalues: Skeleton (upval)
                local v1
                local v2 = u27(a1.view, u3)
                local v3 = {
                    UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            FillDirection = Enum.FillDirection.Vertical,
                            Padding = UDim.new(0, u3.Padding.Large),
                        }
                    ),
                }
                v3.UIPadding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = v2.top,
                        PaddingLeft = v2.left,
                        PaddingRight = v2.right,
                        PaddingBottom = v2.bottom,
                    }
                )

                if a1.items and #a1.items > 0 then
                    local v4

                    for i, j in a1.items do
                        v4 = "Item" .. i
                        v3[v4] = (React.createElement(
                            ItemCardRowContainer,
                            {
                                item = j,
                                view = a1.view,
                                LayoutOrder = i,
                                onItemCardActivated = a1.onItemCardActivated,
                                itemCardWidth = u14,
                            }
                        ))
                    end

                    return v3
                end

                for k = 1, 5 do
                    v1 = "Skeleton" .. k
                    v3[v1] = (React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            Size = UDim2.new(1, 0, 0, u14),
                            LayoutOrder = k,
                        },
                        {
                            Skeleton = React.createElement(
                                Skeleton,
                                {Size = UDim2.new(1, 0, 1, 0)}
                            ),
                        }
                    ))
                end

                return v3
            end,
            {a1.items, a1.view, u7, u3}
        )()
    )
end))