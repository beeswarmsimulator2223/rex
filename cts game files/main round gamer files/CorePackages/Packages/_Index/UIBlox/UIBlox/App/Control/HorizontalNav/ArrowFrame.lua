-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Control.HorizontalNav.ArrowFrame
-- Decompile time: 2.69 ms

local Parent_3 = script.Parent.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local ArrowNav = require(Parent_3.HorizontalNav.ArrowNav)
local NavigationDirection = require(Parent_3.HorizontalNav.NavigationDirection)
local Images = require(Parent.ImageSet.Images)
local u24 = Images["icons/actions/cycleLeft"]
local u25 = Images["icons/actions/cycleRight"]
local v1 = Roact.PureComponent:extend("ArrowFrame")
v1.validateProps = t.strictInterface({
    ZIndex = t.optional(t.number),
    isVisibleLeft = t.optional(t.union(t.boolean, t.table)),
    isVisibleRight = t.optional(t.union(t.boolean, t.table)),
    onPressHoldInputBegan = t.optional(t.callback),
    onPressHoldInputEnded = t.optional(t.callback),
    defaultUseProps = t.optional(
        t.strictInterface({
            scrollingFrameRef = t.table,
            buttonRefs = t.optional(t.table),
            buttonWidth = t.optional(t.number),
            padOutsideEdges = t.optional(t.boolean),
            numButtons = t.optional(t.number),
            buttonPadding = t.number,
            updateCanvasPosition = t.callback,
        })
    ),
})
v1.defaultProps = {ZIndex = 1, isVisibleRight = true, isVisibleLeft = true}

function v1.init(a1) -- Line: 52
    a1.state = {isHovered = false}

    function a1.onMouseEnter() -- Line: 57; upvalues: a1 (val)
        a1:setState({isHovered = true})
    end

    function a1.onMouseLeave() -- Line: 63; upvalues: a1 (val)
        a1:setState({isHovered = false})
    end
end

function v1.render(a1)
    -- Line: 70
    -- upvalues: Roact (val), ArrowNav (val), u24 (val), NavigationDirection (val), u25 (val)
    local isVisibleLeft = a1.props.isVisibleLeft
    local isVisibleRight = a1.props.isVisibleRight
    local defaultUseProps = a1.props.defaultUseProps
    local onPressHoldInputBegan = a1.props.onPressHoldInputBegan
    local onPressHoldInputEnded = a1.props.onPressHoldInputEnded
    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        ZIndex = a1.props.ZIndex,
    }
    v1[Roact.Event.MouseEnter] = a1.onMouseEnter
    v1[Roact.Event.MouseLeave] = a1.onMouseLeave

    return createElement(
        "Frame",
        v1,
        {
            ArrowLeft = Roact.createElement(
                ArrowNav,
                {
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, -6, 0.5, 0),
                    Image = u24,
                    Visible = a1.state.isHovered and isVisibleLeft,
                    navDirection = NavigationDirection.IsLeft,
                    defaultUseProps = defaultUseProps,
                    onPressHoldInputBegan = onPressHoldInputBegan,
                    onPressHoldInputEnded = onPressHoldInputEnded,
                }
            ),
            ArrowRight = Roact.createElement(
                ArrowNav,
                {
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(1, -30, 0.5, 0),
                    Image = u25,
                    Visible = a1.state.isHovered and isVisibleRight,
                    navDirection = NavigationDirection.IsRight,
                    defaultUseProps = defaultUseProps,
                    onPressHoldInputBegan = onPressHoldInputBegan,
                    onPressHoldInputEnded = onPressHoldInputEnded,
                }
            ),
        }
    )
end

return v1