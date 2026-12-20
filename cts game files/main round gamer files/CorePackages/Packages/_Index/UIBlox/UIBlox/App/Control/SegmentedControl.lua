-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Control.SegmentedControl
-- Decompile time: 14.62 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Core = Parent.Core
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local Cryo = require(Parent_2.Cryo)
local withStyle = require(Parent.Core.Style.withStyle)
local Otter = require(Parent_2.Otter)
local Images = require(Parent.App.ImageSet.Images)
local RoactGamepad = require(Parent_2.RoactGamepad)
local ControlState = require(Core.Control.Enum.ControlState)
local SegmentedControlTabName = require(script.Parent.SegmentedControlTabName)
local ImageSetComponent = require(Core.ImageSet.ImageSetComponent)
local getContentStyle = require(Core.Button.getContentStyle)
local getIconSize = require(Parent.App.ImageSet.getIconSize)
local IconSize = require(Parent.App.ImageSet.Enum.IconSize)
local GetTextSize = require(Parent.Core.Text.GetTextSize)
local GetFontFromFontStyle = require(Parent.Core.Text.GetFontFromFontStyle)
local u72 = getIconSize(IconSize.Medium)
local u73 = {frequency = 10, dampingRatio = 1}
local u74 = Images["component_assets/circle_17"]
local u75 = {[ControlState.Default] = "BackgroundUIDefault"}
local u78 = {[ControlState.Default] = "Divider"}
local u81 = {[ControlState.Default] = "UIEmphasis"}
local u84 = {[ControlState.Default] = "SecondaryDefault", [ControlState.Hover] = "SecondaryOnHover"}
local v1 = Roact.Component:extend("SegmentedControl")
v1.validateProps = t.strictInterface({
    tabs = function(a1) -- Line: 50; upvalues: t (val)
        local v1, v2 = t.array(
            t.strictInterface({
                tabName = t.string,
                isDisabled = t.optional(t.boolean),
                icon = t.optional(t.table),
            })
        )(a1)

        if not v1 then
            return v1, v2
        end

        local v3, v4 = t.numberMin(2)(#a1)

        if not v3 then
            return v3, v4
        end

        local v5, v6 = t.numberMax(4)(#a1)

        if not v5 then
            return v5, v6
        end

        return true
    end,
    width = t.UDim,
    height = t.optional(t.number),
    maxWidth = t.optional(t.number),
    selectedTabIndex = t.number,
    onTabActivated = t.callback,
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    layoutOrder = t.optional(t.number),
})
v1.defaultProps = {height = 44}

function v1.init(a1) -- Line: 113; upvalues: Roact (val), RoactGamepad (val), Otter (val), u73 (val)
    a1.rootRef = Roact.createRef()
    a1.tabRefs = RoactGamepad.createRefCache()
    local v1, v2 = Roact.createBinding(0)
    a1.selectedBackgroundPositionX = v1
    a1.setSelectedBackgroundPositionX = v2
    a1.selectedBackgroundMotor = Otter.createSingleMotor(4)

    a1.selectedBackgroundMotor:onStep(function(a1_2) -- Line: 119; upvalues: a1 (val)
        a1.setSelectedBackgroundPositionX(a1_2)
    end)

    a1:setState({tabWidth = 0, computedMinFrameWidth = 0})

    function a1.onTabActivated(a1_2) -- Line: 128; upvalues: a1 (val)
        a1.props.onTabActivated(a1_2)
    end

    function a1.setSize(a1_2) -- Line: 132; upvalues: a1 (val), Otter (upval), u73 (upval)
        local v1 = math.floor(((math.max(a1_2.AbsoluteSize.X, a1.state.computedMinFrameWidth)) - 8) / #a1.props.tabs)
        a1.selectedBackgroundMotor:setGoal((Otter.spring(4 + v1 * (a1.props.selectedTabIndex - 1), u73)))
        a1:setState({tabWidth = v1})
    end
end

function v1.render(a1)
    -- Line: 145
    -- upvalues: withStyle (val), ControlState (val), getContentStyle (val), u75 (val), u78 (val), u81 (val), u72 (val)
    -- upvalues: GetTextSize (val), GetFontFromFontStyle (val), Roact (val), RoactGamepad (val), Cryo (val)
    -- upvalues: SegmentedControlTabName (val), u84 (val), ImageSetComponent (val), u74 (val)
    return withStyle(function(a1_2)
        -- Line: 146
        -- upvalues: a1 (val), ControlState (upval), getContentStyle (upval), u75 (upval), u78 (upval), u81 (upval)
        -- upvalues: u72 (upval), GetTextSize (upval), GetFontFromFontStyle (upval), Roact (upval), RoactGamepad (upval)
        -- upvalues: Cryo (upval), SegmentedControlTabName (upval), u84 (upval), ImageSetComponent (upval), u74 (upval)
        local v1, v2
        local controlState = a1.state.controlState
        local u219 = #a1.props.tabs
        local Disabled = a1.props.tabs[a1.props.selectedTabIndex].isDisabled
            and ControlState.Disabled
            or controlState
        local u236 = getContentStyle(u75, controlState, a1_2)
        local v3 = getContentStyle(u78, controlState, a1_2)
        local u246 = getContentStyle(u81, Disabled, a1_2)
        local tabWidth = a1.state.tabWidth
        local v4 = if not a1.props.icon then 0 else u72
        local height = a1.props.height
        local u228 = a1.props.height - 12
        local u212 = a1.props.height - 16
        local v5 = a1_2.Font.Header2.RelativeSize * a1_2.Font.BaseSize

        if a1.state.computedMinFrameWidth == 0 then
            local tabName
            local v6 = 0

            for i = 1, u219 do
                tabName = a1.props.tabs[i].tabName
                v6 = math.max(v6, (GetTextSize(tabName, v5, GetFontFromFontStyle(a1_2.Font.Header2), (Vector2.new((1 / 0), (1 / 0))))).X)
            end

            v1 = v6 + 8
            local v7 = (v4 + 80) * u219 + 8
            local v8 = (v4 + v1) * u219 + 8
            local v9 = a1
            local v10 = {}
            v2 = if not a1.props.maxWidth then
                math.max(v8, v7)
            else
                math.min(v8, a1.props.maxWidth)
            v10.computedMinFrameWidth = v2

            v9:setState(v10)
        end

        local u213 = {}
        v1 = u219 - 1

        for j = 1, v1 do
            if j ~= a1.props.selectedTabIndex and j ~= a1.props.selectedTabIndex - 1 then
                v2 = Roact.createElement(
                    "Frame",
                    {
                        Size = UDim2.fromOffset(1, u212),
                        BackgroundTransparency = v3.Transparency,
                        BackgroundColor3 = v3.Color,
                        Position = UDim2.fromOffset(4 + tabWidth * j, (height - u212) / 2),
                    }
                )
                table.insert(u213, j, v2)
            end
        end

        return RoactGamepad.withFocusController(function(a1_2)
            -- Line: 210
            -- upvalues: a1 (upval), u219 (val), Cryo (upval), Roact (upval), RoactGamepad (upval), tabWidth (val)
            -- upvalues: height (val), SegmentedControlTabName (upval), u84 (upval), ImageSetComponent (upval)
            -- upvalues: u228 (val), u74 (upval), u236 (val), u213 (val), u212 (val), u246 (val)
            local function v1(a1_3) -- Line: 211; upvalues: a1_2 (val), a1 (upval)
                if a1_3 > 1 then
                    a1_2.moveFocusTo(a1.tabRefs[a1_3 - 1])
                end
            end

            local function v2(a1_3) -- Line: 216; upvalues: u219 (upval), a1_2 (val), a1 (upval)
                if a1_3 < u219 then
                    a1_2.moveFocusTo(a1.tabRefs[a1_3 + 1])
                end
            end

            local function u3() -- Line: 221; upvalues: a1_2 (val), a1 (upval)
                a1_2.moveFocusTo(a1.rootRef)
            end

            local v3 = Cryo.List.map(
                a1.props.tabs,
                function(a1_3, a2)
                    -- Line: 226
                    -- upvalues: Roact (upval), RoactGamepad (upval), tabWidth (upval), height (upval), a1 (upval)
                    -- upvalues: u219 (upval), u3 (val), a1_2 (val), SegmentedControlTabName (upval), u84 (upval)
                    local createElement = Roact.createElement
                    local Frame = RoactGamepad.Focusable.Frame
                    local v1 = {
                        key = a1_3.tabName,
                        LayoutOrder = a2,
                        Size = UDim2.fromOffset(tabWidth, height),
                        BackgroundTransparency = 1,
                    }
                    v1[Roact.Ref] = a1.tabRefs[a2]
                    v1.NextSelectionLeft = a2 > 1 and a1.tabRefs[a2 - 1] or nil
                    v1.NextSelectionRight = a2 < u219 and a1.tabRefs[a2 + 1] or nil
                    v1.inputBindings = {
                        LeaveA = RoactGamepad.Input.onBegin(Enum.KeyCode.ButtonA, u3),
                        LeaveB = RoactGamepad.Input.onBegin(Enum.KeyCode.ButtonB, u3),
                        SelectNext1 = RoactGamepad.Input.onBegin(
                            Enum.KeyCode.ButtonR1,
                            function() -- Line: 238; upvalues: a2 (val), u219 (upval), a1_2 (upval), a1 (upval)
                                if a2 < u219 then
                                    a1_2.moveFocusTo(a1.tabRefs[a2 + 1])
                                end
                            end
                        ),
                        SelectPre1 = RoactGamepad.Input.onBegin(
                            Enum.KeyCode.ButtonL1,
                            function() -- Line: 241; upvalues: a2 (val), a1_2 (upval), a1 (upval)
                                if a2 > 1 then
                                    a1_2.moveFocusTo(a1.tabRefs[a2 - 1])
                                end
                            end
                        ),
                        SelectNext2 = RoactGamepad.Input.onBegin(
                            Enum.KeyCode.ButtonR2,
                            function() -- Line: 244; upvalues: a2 (val), u219 (upval), a1_2 (upval), a1 (upval)
                                if a2 < u219 then
                                    a1_2.moveFocusTo(a1.tabRefs[a2 + 1])
                                end
                            end
                        ),
                        SelectPre2 = RoactGamepad.Input.onBegin(
                            Enum.KeyCode.ButtonL2,
                            function() -- Line: 247; upvalues: a2 (val), a1_2 (upval), a1 (upval)
                                if a2 > 1 then
                                    a1_2.moveFocusTo(a1.tabRefs[a2 - 1])
                                end
                            end
                        ),
                        SelectNext3 = RoactGamepad.Input.onBegin(
                            Enum.KeyCode.ButtonR3,
                            function() -- Line: 250; upvalues: a2 (val), u219 (upval), a1_2 (upval), a1 (upval)
                                if a2 < u219 then
                                    a1_2.moveFocusTo(a1.tabRefs[a2 + 1])
                                end
                            end
                        ),
                        SelectPre3 = RoactGamepad.Input.onBegin(
                            Enum.KeyCode.ButtonL3,
                            function() -- Line: 253; upvalues: a2 (val), a1_2 (upval), a1 (upval)
                                if a2 > 1 then
                                    a1_2.moveFocusTo(a1.tabRefs[a2 - 1])
                                end
                            end
                        ),
                    }
                    local v2 = {}
                    local createElement_2 = Roact.createElement
                    local v3 = {
                        text = a1_3.tabName,
                        onActivated = function() -- Line: 260; upvalues: a1 (upval), a2 (val)
                            a1.onTabActivated(a2)
                        end,
                        Size = UDim2.fromScale(1, 1),
                        isDisabled = a1_3.isDisabled,
                        isSelectedStyle = a1.props.selectedTabIndex == a2,
                        icon = a1_3.icon,
                        iconStateColorMap = u84,
                    }
                    v2.Tab = createElement_2(SegmentedControlTabName, v3)

                    return createElement(Frame, v1, v2)
                end
            )
            local createElement = Roact.createElement
            local v4 = {
                Size = UDim2.new(a1.props.width.Scale, a1.props.width.Offset, 0, height),
                BackgroundTransparency = 1,
            }
            v4[Roact.Change.AbsoluteSize] = a1.setSize
            v4.LayoutOrder = a1.props.layoutOrder
            local v5 = {
                SizeConstraint = Roact.createElement(
                    "UISizeConstraint",
                    {
                        MinSize = Vector2.new(a1.state.computedMinFrameWidth, height),
                        MaxSize = Vector2.new(640, height),
                    }
                ),
                Background = Roact.createElement(
                    ImageSetComponent.Label,
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        ZIndex = 1,
                        Size = UDim2.new(1, 0, 0, u228),
                        Position = UDim2.fromOffset(0, (height - u228) / 2),
                        Image = u74,
                        ImageColor3 = u236.Color,
                        ImageTransparency = u236.Transparency,
                        ScaleType = Enum.ScaleType.Slice,
                        SliceCenter = Rect.new(8, 8, 9, 9),
                    }
                ),
            }
            local createElement_4 = Roact.createElement
            local Frame = RoactGamepad.Focusable.Frame
            local v6 = {
                Size = UDim2.new(1, 0, 0, height),
                Position = UDim2.fromOffset(0, 0),
                BackgroundTransparency = 1,
                ZIndex = 2,
                NextSelectionLeft = a1.props.NextSelectionLeft,
                NextSelectionRight = a1.props.NextSelectionRight,
                NextSelectionUp = a1.props.NextSelectionUp,
                NextSelectionDown = a1.props.NextSelectionDown,
            }
            v6[Roact.Ref] = a1.rootRef
            v6.inputBindings = {
                Enter = RoactGamepad.Input.onBegin(
                    Enum.KeyCode.ButtonA,
                    function() -- Line: 307; upvalues: a1_2 (val), a1 (upval)
                        a1_2.moveFocusTo(a1.tabRefs[a1.props.selectedTabIndex])
                    end
                ),
            }
            v5.Dividers = createElement_4(Frame, v6, u213)
            v5.SelectedBackground = Roact.createElement(
                ImageSetComponent.Label,
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    ZIndex = 4,
                    Size = UDim2.fromOffset(tabWidth, u212),
                    Position = a1.selectedBackgroundPositionX:map(function(a1)
                        -- Line: 315
                        -- upvalues: height (upval), u212 (upval)
                        return UDim2.fromOffset(a1, (height - u212) / 2)
                    end),
                    Image = u74,
                    ImageColor3 = u246.Color,
                    ImageTransparency = u246.Transparency,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(8, 8, 9, 9),
                }
            )
            v5.TabContainer = Roact.createElement(
                RoactGamepad.Focusable.Frame,
                {
                    BackgroundTransparency = 1,
                    ZIndex = 5,
                    Size = UDim2.fromScale(1, 1),
                    Position = UDim2.fromScale(0, 0),
                    defaultChild = a1.tabRefs[a1.props.selectedTabIndex],
                },
                {
                    TabLayout = Roact.createElement(
                        "UIListLayout",
                        {
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    Roact.createFragment(v3),
                }
            )

            return createElement("Frame", v4, v5)
        end)
    end)
end

function v1.didUpdate(a1, a2) -- Line: 348; upvalues: Otter (val), u73 (val)
    if a2.selectedTabIndex ~= a1.props.selectedTabIndex then
        a1.selectedBackgroundMotor:setGoal((Otter.spring(4 + a1.state.tabWidth * (a1.props.selectedTabIndex - 1), u73)))
    end
end

return v1