-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.WindowedListFrame
-- Decompile time: 3.51 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local Roact = require(Parent.Roact)

require(Parent.React)

local ArgCheck = require(Parent.ArgCheck)
local Graphite = (require(Parent.Style)).Colors.Graphite
local v1 = Roact.PureComponent:extend("WindowedListFrame")

function v1.init(a1) -- Line: 34
    a1.state = {windowStart = 1, windowSize = 5, topPadding = 0}

    function a1.updateWindow(a1_2) -- Line: 41; upvalues: a1 (val); types: a1_2: userdata
        local v1 = a1.props.ButtonSizeY + 1
        local Y = a1_2.AbsoluteSize.Y
        local Y_2 = a1_2.CanvasPosition.Y

        if Y > 0 then
            local v2 = math.max(1, (math.floor(Y_2 / v1)) + 1)
            local v3 = math.floor(Y / v1) + 2

            if v2 ~= a1.state.windowStart or v3 ~= a1.state.windowSize then
                a1:setState({windowStart = v2, windowSize = v3, topPadding = v1 * (v2 - 1)})
            end
        end
    end
end

v1.defaultProps = {ButtonSizeY = 20, ScrollingFrameOffset = 0, List = {}, ListButtonProps = {}}

function v1.render(a1) -- Line: 70; upvalues: Roact (val), ArgCheck (val), Graphite (val)
    local props = a1.props
    local ListButton = props.ListButton
    local ListButtonProps = props.ListButtonProps
    local List = props.List
    local v1 = #List
    local v2 = {
        Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
            }
        ),
    }

    ArgCheck.isInTypes(
        ListButton,
        {"function", "table"},
        "ListButton prop in WindowedListFrame"
    )

    if ListButton then
        local v3
        local windowStart = a1.state.windowStart
        local windowSize = a1.state.windowSize
        local v4 = #List

        for i = windowStart, (math.min(v4, windowStart + windowSize)) do
            v3 = List[i]
            v4 = i + i
            v2[v4] = (Roact.createElement(
                ListButton,
                {
                    Size = UDim2.new(1, 0, 0, props.ButtonSizeY),
                    LayoutOrder = v4,
                    Data = v3,
                    ListButtonProps = ListButtonProps,
                }
            ))
            v4 = v4 + 1
            v2[v4] = (Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 1),
                    BackgroundColor3 = Graphite,
                    LayoutOrder = v4,
                }
            ))
        end
    end

    local createElement_4 = Roact.createElement
    local v5 = {
        Position = UDim2.new(0, 0, 0, props.ScrollingFrameOffset),
        Size = UDim2.new(1, 8, 1, -props.ScrollingFrameOffset),
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Graphite,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, v1 * (props.ButtonSizeY + 1)),
    }
    v5[Roact.Change.CanvasPosition] = a1.updateWindow
    v5[Roact.Change.AbsoluteSize] = a1.updateWindow

    return createElement_4(
        "ScrollingFrame",
        v5,
        {
            ListHolder = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, -8, 0, 1),
                    Position = UDim2.new(0, 0, 0, a1.state.topPadding),
                },
                v2
            ),
        }
    )
end

return v1