-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Tile.BaseTileContent
-- Decompile time: 4.49 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local getTestIdTag = require(Foundation.Utility.getTestIdTag)
local useTokens = require(Foundation.Providers.Style.useTokens)
local u21 = UDim2.fromScale(1, 0)

local function slotFrame(a1, a2) -- Line: 22; upvalues: React (val), u21 (val); types: a1: number
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1,
            Size = u21,
        },
        a2
    )
end

return React.memo(function(a1)
    -- Line: 33
    -- upvalues: useTokens (val), React (val), u21 (val), getTestIdTag (val)
    -- types: a1: table
    local v1, v2
    local v3 = useTokens()
    local v4 = a1.contentAction ~= nil
    local Small = v3.Gap.Small
    local v5 = UDim.new(0, if not a1.isContained then v3.Padding.Small else v3.Padding.Medium)
    local v6 = if not a1.isContained then nil else v5
    local Size_1200 = v3.Size.Size_1200
    local title = a1.title
    local createElement = React.createElement
    local v7 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = u21,
    }
    local v8 = createElement("Frame", v7, title)

    if a1.metadata == nil then
        v1 = nil
    else
        local metadata = a1.metadata
        v1 = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = 2,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = u21,
            },
            metadata
        )
    end

    if a1.footer == nil then
        v2 = nil
    else
        local createElement_3 = React.createElement
        v7 = {
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 3,
            Size = u21,
        }
        v7[React.Tag] = (getTestIdTag((("%*--footer"):format(a1.testId))))
        v2 = createElement_3(
            "Frame",
            v7,
            {
                Padding = React.createElement(
                    "UIPadding",
                    {PaddingTop = UDim.new(0, Small)}
                ),
                Content = a1.footer,
            }
        )
    end

    local v9 = {
        Padding = React.createElement(
            "UIPadding",
            {PaddingTop = v5, PaddingBottom = v6, PaddingLeft = v6, PaddingRight = v6}
        ),
    }
    local createElement_6 = React.createElement
    local v10 = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    v9.Layout = createElement_6("UIListLayout", v10)
    v9.Footer = v2

    if not v4 then
        v9.Title = v8
        v9.Metadata = v1
    else
        local createElement_7 = React.createElement
        v10 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = u21,
        }
        local v11 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, Small),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                }
            ),
            Text = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, -(Size_1200 + Small), 0, 0),
                },
                {
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    Title = v8,
                    Metadata = v1,
                }
            ),
        }
        local createElement_11 = React.createElement
        local v12 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 2,
            Size = UDim2.fromOffset(Size_1200, v3.Size.Size_800),
        }
        v12[React.Tag] = (getTestIdTag((("%*--content-action"):format(a1.testId))))
        v11.ContentAction = createElement_11(
            "Frame",
            v12,
            {Content = a1.contentAction}
        )
        v9.Header = createElement_7("Frame", v10, v11)
    end

    local createElement_12 = React.createElement
    v10 = {
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = a1.LayoutOrder,
        Size = u21,
    }
    v10[React.Change.AbsoluteSize] = a1.onAbsoluteSizeChanged
    v10[React.Tag] = (getTestIdTag((("%*--content"):format(a1.testId))))

    return createElement_12("Frame", v10, v9)
end)