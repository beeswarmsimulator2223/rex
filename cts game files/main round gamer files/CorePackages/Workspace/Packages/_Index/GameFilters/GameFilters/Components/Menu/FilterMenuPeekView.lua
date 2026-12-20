-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.Components.Menu.FilterMenuPeekView
-- Decompile time: 9.08 ms

local GameFilters = script:FindFirstAncestor("GameFilters")
local Parent = GameFilters.Parent
local AppCommonLib = require(Parent.AppCommonLib)

require(Parent.DiscoveryTypes)

local PeekView_2 = require(Parent.PeekView)
local PeekView = PeekView_2.PeekView
local PeekViewState = PeekView_2.PeekViewState
local React = require(Parent.React)
local Signal = AppCommonLib.Signal
local useNavigation = require(Parent.Navigation).useNavigation
local useNavigationProps = require(Parent.RobloxAppNavigation).useNavigationProps
local FilterClickButtonName = require(GameFilters.Analytics.FilterClickButtonName)
local FilterMenuActionBar = require(GameFilters.Components.Menu.FilterMenuActionBar)
local FilterMenuHeader = require(GameFilters.Components.Menu.FilterMenuHeader)
local FilterMenuOptions = require(GameFilters.Components.Menu.FilterMenuOptions)
local useTopBarHeightSelector = require(GameFilters.Components.Menu.useTopBarHeightSelector)
local getOptionContextTag = require(GameFilters.Analytics.getOptionContextTag)
local FFlagLuaAppChartsFilterOptionTextTag = (require(Parent.SharedFlags)).FFlagLuaAppChartsFilterOptionTextTag

return function()
    -- Line: 34
    -- upvalues: useNavigationProps (val), React (val), useNavigation (val), PeekViewState (val)
    -- upvalues: FilterClickButtonName (val), FFlagLuaAppChartsFilterOptionTextTag (val), getOptionContextTag (val)
    -- upvalues: useTopBarHeightSelector (val), Signal (val), PeekView (val), FilterMenuActionBar (val)
    -- upvalues: FilterMenuHeader (val), FilterMenuOptions (val)
    local u56, v1, v2
    local u2 = useNavigationProps(function(a1, a2) -- Line: 35
        return {
            filter = a2.filter,
            onFilterApplied = a2.onFilterApplied,
            onFilterMenuClosed = a2.onFilterMenuClosed,
            sendFilterClick = a2.sendFilterClick,
        }
    end)
    local filter = u2.filter
    local u7, u8 = React.useState(filter.selectedOptionId)
    local u12 = React.useRef(false)
    local u14 = useNavigation()
    local useCallback = React.useCallback
    local v3 = {}
    local selectedOptionId = if not FFlagLuaAppChartsFilterOptionTextTag then
        filter.selectedOptionId
    else
        nil
    local onFilterMenuClosed = u2.onFilterMenuClosed
    local sendFilterClick = u2.sendFilterClick
    v3[1] = selectedOptionId
    v3[2] = u7
    v3[3] = u14
    v3[4] = onFilterMenuClosed
    v3[5] = sendFilterClick
    v3[6] = if not FFlagLuaAppChartsFilterOptionTextTag then nil else filter
    local v4 = useCallback(
        function(a1, a2)
            -- Line: 53
            -- upvalues: PeekViewState (upval), u14 (val), u2 (val), u12 (val), FilterClickButtonName (upval)
            -- upvalues: filter (val), u7 (val), FFlagLuaAppChartsFilterOptionTextTag (upval)
            -- upvalues: getOptionContextTag (upval)
            if a1 == PeekViewState.Closed or a1 == PeekViewState.Hidden then
                u14.goBack()
                u2.onFilterMenuClosed()

                if not u12.current then
                    local sendFilterClick = u2.sendFilterClick
                    local ClosePeekView = FilterClickButtonName.ClosePeekView
                    local selectedOptionId = filter.selectedOptionId
                    local v1 = if not FFlagLuaAppChartsFilterOptionTextTag then
                        nil
                    else
                        getOptionContextTag(filter, u7)

                    sendFilterClick(ClosePeekView, selectedOptionId, u7, if not FFlagLuaAppChartsFilterOptionTextTag then nil else getOptionContextTag(filter, filter.selectedOptionId), v1, true)
                end
            end
        end,
        v3
    )
    local u48 = useTopBarHeightSelector()
    v3, u56 = React.useBinding(Vector2.new(0, 0))
    local v5, v6 = React.useBinding(0)
    local v7 = nil
    local v8 = nil
    local v9 = nil
    local v10 = nil

    if not FFlagLuaAppChartsFilterOptionTextTag then
        v1, v2 = React.useBinding(Vector2.new(0, 0))
        v7 = v1
        v8 = v2
    else
        v1, v2 = React.useBinding(0)
        v9 = v1
        local u74 = v2
        v10 = React.useCallback(
            function(a1) -- Line: 90; upvalues: u74 (ref); types: a1: userdata
                u74(a1.AbsoluteCanvasSize.Y)
            end,
            {}
        )
    end

    v1 = if not FFlagLuaAppChartsFilterOptionTextTag then
        v3:map(function(a1) -- Line: 99; types: a1: userdata
            return a1.X
        end)
    else
        nil
    local joinBindings = React.joinBindings
    v2 = (joinBindings({v3, v5, if not FFlagLuaAppChartsFilterOptionTextTag then v7 else v9})):map(function(a1)
        -- Line: 107
        -- upvalues: FFlagLuaAppChartsFilterOptionTextTag (upval), u48 (val)
        -- types: a1: table
        return UDim2.new(1, 0, 0, (math.min(a1[2] + (if not FFlagLuaAppChartsFilterOptionTextTag then a1[3].Y else a1[3]), a1[1].Y - 84 - 25 - u48)))
    end)
    local v11 = v5:map(function(a1) -- Line: 119; types: a1: number
        return UDim2.new(1, 0, 1, -a1)
    end)
    local u134 = React.useRef(nil)
    local v12 = React.useCallback(
        function(a1) -- Line: 125; upvalues: u134 (val); types: a1: userdata
            local current = u134.current

            if current then
                local Y = a1.AbsoluteSize.Y
                current.AutomaticSize = Enum.AutomaticSize.None
                current.Size = UDim2.new(1, 0, 0, Y)
            end
        end,
        {}
    )
    local u145 = React.useRef(Signal.new())
    local u150 = React.useCallback(
        function() -- Line: 138; upvalues: u145 (val)
            u145.current:fire()
        end,
        {}
    )
    local v13 = React.useCallback(
        function(a1) -- Line: 143; upvalues: u8 (val); types: a1: string
            u8(a1)
        end,
        {}
    )
    local v14 = u7 ~= filter.selectedOptionId
    local useCallback_6 = React.useCallback
    local v15 = {}
    local filterType = if not FFlagLuaAppChartsFilterOptionTextTag then filter.filterType else nil
    local selectedOptionId_2 = if not FFlagLuaAppChartsFilterOptionTextTag then
        filter.selectedOptionId
    else
        nil
    local onFilterApplied = u2.onFilterApplied
    local sendFilterClick_2 = u2.sendFilterClick
    v15[1] = filterType
    v15[2] = selectedOptionId_2
    v15[3] = u7
    v15[4] = onFilterApplied
    v15[5] = u150
    v15[6] = sendFilterClick_2
    v15[7] = if not FFlagLuaAppChartsFilterOptionTextTag then nil else filter
    local v16 = useCallback_6(
        function()
            -- Line: 150
            -- upvalues: u2 (val), filter (val), u7 (val), u12 (val), u150 (val), FilterClickButtonName (upval)
            -- upvalues: FFlagLuaAppChartsFilterOptionTextTag (upval), getOptionContextTag (upval)
            u2.onFilterApplied(filter.filterType, u7)

            u12.current = true
            u150()

            local sendFilterClick = u2.sendFilterClick
            local Apply = FilterClickButtonName.Apply
            local selectedOptionId = filter.selectedOptionId
            local v1 = if not FFlagLuaAppChartsFilterOptionTextTag then
                nil
            else
                getOptionContextTag(filter, filter.selectedOptionId)

            sendFilterClick(Apply, u7, selectedOptionId, if not FFlagLuaAppChartsFilterOptionTextTag then nil else getOptionContextTag(filter, u7), v1, true)
        end,
        v15
    )
    local createElement = React.createElement
    local v17 = {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ClipsDescendants = false}

    v17[React.Change.AbsoluteSize] = function(a1) -- Line: 176; upvalues: u56 (val)
        u56(a1.AbsoluteSize)
    end

    return (createElement(
        "Frame",
        v17,
        {
            PeekView = React.createElement(
                PeekView,
                {
                    hasScrim = true,
                    mountAsFullView = true,
                    returnToFullView = true,
                    showDraggerInClosedState = false,
                    thumbstickScrollEnabled = true,
                    bottomDockedContainerHeight = 84,
                    briefViewContentHeight = UDim.new(0, 0),
                    contentFrameRef = u134,
                    closeSignal = u145.current,
                    viewStateChanged = v4,
                    bottomDockedContainerContent = React.createElement(
                        FilterMenuActionBar,
                        {Size = UDim2.new(1, 0, 0, 84), applyEnabled = v14, onApply = v16}
                    ),
                },
                {
                    Content = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = v2,
                            [React.Change.AbsoluteSize] = v12,
                        },
                        {
                            Layout = React.createElement(
                                "UIListLayout",
                                {
                                    FillDirection = Enum.FillDirection.Vertical,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                    HorizontalFlex = Enum.UIFlexAlignment.Fill,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                }
                            ),
                            Header = React.createElement(
                                FilterMenuHeader,
                                {
                                    LayoutOrder = 1,
                                    title = filter.filterDisplayName,
                                    onCloseButtonActivated = u150,
                                    onHeightChanged = v6,
                                }
                            ),
                            Options = React.createElement(
                                FilterMenuOptions,
                                {
                                    LayoutOrder = 2,
                                    Size = v11,
                                    containerMaxWidthBinding = if not FFlagLuaAppChartsFilterOptionTextTag then v1 else nil,
                                    options = filter.filterOptions,
                                    selectedOptionId = u7,
                                    onSelectedOptionChanged = v13,
                                    onCanvasSizeChanged = if not FFlagLuaAppChartsFilterOptionTextTag then v8 else v10,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    ))
end