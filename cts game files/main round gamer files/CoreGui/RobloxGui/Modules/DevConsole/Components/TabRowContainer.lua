-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.TabRowContainer
-- Decompile time: 6.90 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local TextService = game:GetService("TextService")
local SetActiveTab = require(script.Parent.Parent.Actions.SetActiveTab)
local TabRowButton = require(script.Parent.TabRowButton)
local DropDown = require(script.Parent.DropDown)
local FullScreenDropDownButton = require(script.Parent.FullScreenDropDownButton)
local Constants = require(script.Parent.Parent.Constants)
local TabDropDownWidth = Constants.TabRowFormatting.TabDropDownWidth
local TabOverlapThreshold = Constants.TabRowFormatting.TabOverlapThreshold
local v1 = Roact.Component:extend("TabRowContainer")

local function initTabList(a1) -- Line: 19; upvalues: TextService (val), Constants (val)
    local TabBar, TabBar_2, TextSize, v1
    local v2 = {}
    local v3 = 0
    local v4 = 0

    for k, v in pairs(a1) do
        TabBar = Constants.DefaultFontSize.TabBar
        TabBar_2 = Constants.Font.TabBar
        v1 = Vector2.new(0, 0)
        TextSize = TextService:GetTextSize(k, TabBar, TabBar_2, v1)
        v2[k] = TextSize.X
        v3 = v3 + TextSize.X
        v4 = v4 + 1
    end

    return v2, v3, v4
end

function v1.init(a1) -- Line: 33; upvalues: initTabList (val)
    local v1, v2, v3 = initTabList(a1.props.tabList)
    a1.state = {currContainerWidth = 0, textWidths = v1, totalTextLength = v2, totalTabCount = v3}

    function a1.onTabButtonClicked(a1_2) -- Line: 45; upvalues: a1 (val)
        for k, v in pairs(a1.props.tabList) do
            if v.layoutOrder == a1_2 then
                a1.props.dispatchSetActiveTab(k, v.hasClientServer)
                return
            end
        end
    end
end

function v1.didUpdate(a1, a2, a3) -- Line: 55; upvalues: initTabList (val)
    if a2.tabList ~= a1.props.tabList then
        local v1, v2, v3 = initTabList(a1.props.tabList)
        a1:setState({textWidths = v1, totalTextLength = v2, totalTabCount = v3})
    end
end

function v1.render(a1)
    -- Line: 66
    -- upvalues: TabOverlapThreshold (val), Constants (val), Roact (val), FullScreenDropDownButton (val)
    -- upvalues: TabDropDownWidth (val), DropDown (val), TabRowButton (val)
    local tabList = a1.props.tabList
    local currTabIndex = a1.props.currTabIndex
    local formFactor = a1.props.formFactor
    local windowWidth = a1.props.windowWidth
    local frameHeight = a1.props.frameHeight
    local layoutOrder = a1.props.layoutOrder
    local textWidths = a1.state.textWidths
    local totalTextLength = a1.state.totalTextLength
    local totalTabCount = a1.state.totalTabCount
    local v1 = {}
    local v2 = (windowWidth - totalTextLength) / totalTabCount
    local v3 = v2 % 1 * totalTabCount / 2
    local v4 = false

    if v2 < TabOverlapThreshold then
        v4 = windowWidth > 0
    end

    local v5 = formFactor == Constants.FormFactor.Small

    if tabList then
        if not v4 and not v5 then
            local createElement, v6

            for k, v in pairs(tabList) do
                if textWidths[k] then
                    createElement = Roact.createElement
                    v6 = {index = v.layoutOrder, name = k, padding = v2}
                    v6.textWidth = v4 and TabDropDownWidth or textWidths[k]
                    v6.isSelected = k == currTabIndex
                    v6.layoutOrder = v.layoutOrder
                    v6.onTabButtonClicked = a1.onTabButtonClicked
                    v1[k] = (createElement(TabRowButton, v6))
                end
            end

            v1.UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    FillDirection = Enum.FillDirection.Horizontal,
                }
            )

            return Roact.createElement(
                "Frame",
                {
                    Transparency = 1,
                    Size = UDim2.new(1, 0, 0, frameHeight),
                    Position = UDim2.new(0, v3, 0, 0),
                    LayoutOrder = layoutOrder,
                },
                v1
            )
        end

        local v7 = {}
        local layoutOrder_2 = tabList[currTabIndex].layoutOrder

        for k2, i in pairs(tabList) do
            v7[i.layoutOrder] = k2
        end

        if v5 then
            return Roact.createElement(
                FullScreenDropDownButton,
                {
                    buttonSize = UDim2.new(0, TabDropDownWidth, 0, frameHeight),
                    dropDownList = v7,
                    selectedIndex = layoutOrder_2,
                    onSelection = a1.onTabButtonClicked,
                    layoutOrder = layoutOrder,
                }
            )
        end

        if v4 then
            return Roact.createElement(
                DropDown,
                {
                    buttonSize = UDim2.new(0, TabDropDownWidth, 0, frameHeight),
                    dropDownList = v7,
                    selectedIndex = layoutOrder_2,
                    onSelection = a1.onTabButtonClicked,
                }
            )
        end

        v1.UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                FillDirection = Enum.FillDirection.Horizontal,
            }
        )
    end

    return Roact.createElement(
        "Frame",
        {
            Transparency = 1,
            Size = UDim2.new(1, 0, 0, frameHeight),
            Position = UDim2.new(0, v3, 0, 0),
            LayoutOrder = layoutOrder,
        },
        v1
    )
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 146
        return {tabList = a1.MainView.tabList, currTabIndex = a1.MainView.currTabIndex}
    end,
    function(a1) -- Line: 153; upvalues: SetActiveTab (val)
        return {
            dispatchSetActiveTab = function(a1_2, a2) -- Line: 155; upvalues: a1 (val), SetActiveTab (upval)
                a1(SetActiveTab(a1_2, a2))
            end,
        }
    end
)(v1)