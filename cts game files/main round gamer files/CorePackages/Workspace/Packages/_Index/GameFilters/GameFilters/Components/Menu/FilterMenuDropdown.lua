-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.Components.Menu.FilterMenuDropdown
-- Decompile time: 8.28 ms

local GameFilters = script:FindFirstAncestor("GameFilters")
local Parent = GameFilters.Parent

require(Parent.DiscoveryTypes)

local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useTokens = Foundation.Hooks.useTokens
local FilterClickButtonName = require(GameFilters.Analytics.FilterClickButtonName)
local FilterMenuActionBar = require(GameFilters.Components.Menu.FilterMenuActionBar)
local FilterMenuHeader = require(GameFilters.Components.Menu.FilterMenuHeader)
local FilterMenuOptions = require(GameFilters.Components.Menu.FilterMenuOptions)
local getOptionContextTag = require(GameFilters.Analytics.getOptionContextTag)
local FFlagLuaAppChartsFilterOptionTextTag = require(Parent.SharedFlags).FFlagLuaAppChartsFilterOptionTextTag
local u51 = if not FFlagLuaAppChartsFilterOptionTextTag then 10000 else nil

local function applyTokenScaling(a1, a2) -- Line: 38; types: a1: number
    return a1 * a2.Config.UI.Scale
end

return function(a1)
    -- Line: 43
    -- upvalues: useTokens (val), useDispatch (val), React (val), FFlagLuaAppChartsFilterOptionTextTag (val), u51 (val)
    -- upvalues: FilterClickButtonName (val), getOptionContextTag (val), FilterMenuHeader (val), FilterMenuOptions (val)
    -- upvalues: FilterMenuActionBar (val)
    local v1, v2, v3, v4
    local v5 = useTokens()
    local u4 = useDispatch()
    local u9 = 260 * v5.Config.UI.Scale
    local u14 = 84 * v5.Config.UI.Scale
    local u19, v6 = React.useState(a1.filter.selectedOptionId)
    local Scrim = v5.Color.Common.Scrim
    local Surface_100 = v5.Color.Surface.Surface_100
    local Border = v5.Color.ActionStandard.Border

    if not a1.openPosition then
        v1 = UDim2.fromScale(0.5, 0.5)
        v2 = Vector2.new(0.5, 0.5)
    else
        v1 = UDim2.fromOffset(a1.openPosition.X, a1.openPosition.Y)
        v2 = Vector2.new(0, 0)
    end

    local v7, u62 = React.useBinding(Vector2.new(0, 0))
    local v8, v9 = React.useBinding(0)
    local v10 = nil
    local v11 = nil
    local v12 = nil
    local v13 = nil

    if not FFlagLuaAppChartsFilterOptionTextTag then
        v3, v4 = React.useBinding(Vector2.new(u51, 0))
        v10 = v3
        v11 = v4
    else
        v3, v4 = React.useBinding(0)
        v12 = v3
        local u80 = v4
        v13 = React.useCallback(
            function(a1) -- Line: 73; upvalues: u80 (ref); types: a1: userdata
                u80(a1.AbsoluteCanvasSize.Y)
            end,
            {}
        )
    end

    v3 = v7:map(function(a1_2) -- Line: 80; upvalues: a1 (val), u9 (val); types: a1_2: userdata
        local v1, v2

        if not a1.openPosition then
            v1 = a1_2.X - 48
            v2 = a1_2.Y - 48
        else
            v1 = math.max(a1_2.X - a1.openPosition.X - 24, u9)
            v2 = math.max(a1_2.Y - a1.openPosition.Y - 24, 0)
        end

        return Vector2.new(v1, v2)
    end)
    v4 = if not FFlagLuaAppChartsFilterOptionTextTag then
        v3:map(function(a1) -- Line: 97; types: a1: userdata
            return a1.X
        end)
    else
        nil
    local joinBindings = React.joinBindings
    local v14 = (joinBindings({v8, if not FFlagLuaAppChartsFilterOptionTextTag then v10 else v12})):map(function(a1)
        -- Line: 104
        -- upvalues: FFlagLuaAppChartsFilterOptionTextTag (upval), u14 (val)
        -- types: a1: table
        local v1 = a1[1]

        if FFlagLuaAppChartsFilterOptionTextTag then
            return UDim2.fromOffset(0, v1 + a1[2] + u14)
        end

        local v2 = a1[2]

        return UDim2.fromOffset(v2.X, v1 + v2.Y + u14)
    end)
    local v15 = v8:map(function(a1)
        -- Line: 117
        -- upvalues: FFlagLuaAppChartsFilterOptionTextTag (upval), u14 (val)
        -- types: a1: number
        return UDim2.new(if not FFlagLuaAppChartsFilterOptionTextTag then 1 else 0, 0, 1, -a1 - u14)
    end)
    local useCallback_2 = React.useCallback
    local v16 = {
        a1.filter,
        u19,
        a1.closeCentralOverlayThunk,
        a1.onFilterMenuClosed,
        a1.sendFilterClick,
    }
    local v17 = useCallback_2(
        function()
            -- Line: 121
            -- upvalues: u4 (val), a1 (val), FilterClickButtonName (upval), u19 (val)
            -- upvalues: FFlagLuaAppChartsFilterOptionTextTag (upval), getOptionContextTag (upval)
            u4(a1.closeCentralOverlayThunk())
            a1.onFilterMenuClosed()

            local sendFilterClick = a1.sendFilterClick
            local CloseDropdown = FilterClickButtonName.CloseDropdown
            local selectedOptionId = a1.filter.selectedOptionId
            local v1 = if not FFlagLuaAppChartsFilterOptionTextTag then
                nil
            else
                getOptionContextTag(a1.filter, u19)

            sendFilterClick(CloseDropdown, selectedOptionId, u19, if not FFlagLuaAppChartsFilterOptionTextTag then nil else getOptionContextTag(a1.filter, a1.filter.selectedOptionId), v1, true)
        end,
        v16
    )
    local v18 = u19 ~= a1.filter.selectedOptionId
    local useCallback_3 = React.useCallback
    local v19 = {
        a1.filter,
        u19,
        a1.onFilterApplied,
        a1.closeCentralOverlayThunk,
        a1.onFilterMenuClosed,
        a1.sendFilterClick,
    }
    v16 = useCallback_3(
        function()
            -- Line: 144
            -- upvalues: a1 (val), u19 (val), u4 (val), FilterClickButtonName (upval)
            -- upvalues: FFlagLuaAppChartsFilterOptionTextTag (upval), getOptionContextTag (upval)
            a1.onFilterApplied(a1.filter.filterType, u19)
            u4(a1.closeCentralOverlayThunk())
            a1.onFilterMenuClosed()

            local sendFilterClick = a1.sendFilterClick
            local Apply = FilterClickButtonName.Apply
            local selectedOptionId = a1.filter.selectedOptionId
            local v1 = if not FFlagLuaAppChartsFilterOptionTextTag then
                nil
            else
                getOptionContextTag(a1.filter, a1.filter.selectedOptionId)

            sendFilterClick(Apply, u19, selectedOptionId, if not FFlagLuaAppChartsFilterOptionTextTag then nil else getOptionContextTag(a1.filter, u19), v1, true)
        end,
        v19
    )
    local createElement = React.createElement
    local v20 = {
        BackgroundColor3 = Scrim.Color3,
        BackgroundTransparency = Scrim.Transparency,
        Size = UDim2.fromScale(1, 1),
        ClipsDescendants = false,
        Text = "",
        AutoButtonColor = false,
        [React.Event.Activated] = v17,
    }

    v20[React.Change.AbsoluteSize] = function(a1) -- Line: 176; upvalues: u62 (val)
        u62(a1.AbsoluteSize)
    end

    v20.Selectable = false

    return (createElement(
        "TextButton",
        v20,
        {
            Dropdown = React.createElement(
                "TextButton",
                {
                    ClipsDescendants = true,
                    Text = "",
                    AutoButtonColor = false,
                    Selectable = false,
                    BackgroundColor3 = Surface_100.Color3,
                    BackgroundTransparency = Surface_100.Transparency,
                    BorderColor3 = Border.Color3,
                    Position = v1,
                    AnchorPoint = v2,
                    Size = v14,
                    AutomaticSize = if not FFlagLuaAppChartsFilterOptionTextTag then nil else Enum.AutomaticSize.X,
                },
                {
                    Corner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, v5.Radius.Medium)}
                    ),
                    SizeConstraint = React.createElement(
                        "UISizeConstraint",
                        {MinSize = Vector2.new(u9, 0), MaxSize = v3}
                    ),
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            HorizontalFlex = if not FFlagLuaAppChartsFilterOptionTextTag then
                                nil
                            else
                                Enum.UIFlexAlignment.Fill,
                        }
                    ),
                    Header = React.createElement(
                        FilterMenuHeader,
                        {
                            LayoutOrder = 1,
                            title = a1.filter.filterDisplayName,
                            onCloseButtonActivated = v17,
                            onHeightChanged = v9,
                        }
                    ),
                    Options = React.createElement(
                        FilterMenuOptions,
                        {
                            LayoutOrder = 2,
                            Size = v15,
                            containerMaxWidthBinding = if not FFlagLuaAppChartsFilterOptionTextTag then v4 else nil,
                            options = a1.filter.filterOptions,
                            selectedOptionId = u19,
                            onSelectedOptionChanged = v6,
                            onCanvasSizeChanged = if not FFlagLuaAppChartsFilterOptionTextTag then v11 else v13,
                        }
                    ),
                    ActionBar = React.createElement(
                        FilterMenuActionBar,
                        {
                            LayoutOrder = 3,
                            Size = UDim2.new(if not FFlagLuaAppChartsFilterOptionTextTag then 1 else 0, 0, 0, u14),
                            applyEnabled = v18,
                            onApply = v16,
                        }
                    ),
                }
            ),
        }
    ))
end