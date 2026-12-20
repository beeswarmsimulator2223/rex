-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.FilteredScrollingList
-- Decompile time: 6.67 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local Roact = require(SocialLibraries.dependencies).Roact
local SortedList = require(script.Parent.SortedList)
local CallbackInputBoxWithIcon = require(script.Parent.CallbackInputBoxWithIcon)
local v1 = Roact.Component:extend("FilteredScrollingList")
v1.defaultProps = {
    searchBoxCornerRadius = 0,
    searchBoxHeight = 48,
    searchBoxTopPadding = 0,
    searchBoxLeftPadding = 0,
    searchBoxRightPadding = 0,
    searchBoxBottomPadding = 0,
    searchBackgroundTransparency = 0,
    searchBackgroundColor3 = Color3.new(1, 0, 1),
    searchBoxBorderThickness = 0,
    searchIconCellWidth = 60,
    searchIconSize = 24,
    searchIconColor3 = Color3.new(1, 0, 1),
    searchIconTransparency = 0,
    searchIconImage = "rbxasset://textures/ui/LuaChat/icons/ic-search.png",
    searchInputTextFont = nil,
    searchInputTextColor3 = nil,
    searchInputTextSize = nil,
    searchInputTextTransparency = nil,
    searchPlaceholderTextTransparency = nil,
    searchPlaceholderTextColor3 = nil,
    searchPlaceholderText = nil,
    searchClearIconColor3 = nil,
    searchClearIcon = "rbxasset://textures/ui/LuaChat/icons/ic-close-white.png",
    searchDividerColor3 = Color3.new(1, 0, 1),
    searchDividerTransparency = 0,
    searchDividerHeight = 1,
    scrollBarImageTransparency = 0,
    scrollBarImageColor3 = Color3.new(1, 0, 1),
    entries = {},
    renderEntry = nil,
    entryHeight = 54,
    scrollTouchedBottomCallback = nil,
    filterPredicate = function(a1, a2) -- Line: 52
        return true
    end,
    sortComparator = function(a1, a2) -- Line: 56
        return true
    end,
}

function v1.shouldUpdate(a1, a2, a3) -- Line: 61
    if a3 ~= a1.state then
        return true
    end

    if a2 == a1.props then
        return false
    end

    local v1, v2 = a1, a2

    for k, v in pairs(a2) do
        if k == "extraProps" and not v1.props.extraProps then
            return true
        end

        if v1.props[k] ~= v then
            return true
        end
    end

    for k2, i in pairs(v1.props) do
        if k2 == "extraProps" then
            if not v2.extraProps then
                return true
            end

            for k3, j in pairs(i) do
                if v2.extraProps[k3] ~= j then
                    return true
                end
            end
        elseif v2[k2] ~= i then
            return true
        end
    end

    return false
end

function v1.init(a1) -- Line: 105
    a1:setState({})
end

function v1.render(a1) -- Line: 109; upvalues: Roact (val), SortedList (val), CallbackInputBoxWithIcon (val)
    local v1 = {}
    local v2 = 0

    for k, v in pairs(a1.props.entries) do
        if a1.props.filterPredicate(a1.state.filterText, v) then
            v2 = v2 + 1
            table.insert(v1, v)
        end
    end

    local v3 = {
        sortedList = Roact.createElement(
            SortedList,
            {
                entries = v1,
                renderEntry = a1.props.renderEntry,
                entryHeight = a1.props.entryHeight,
                sortComparator = a1.props.sortComparator,
            }
        ),
    }
    local createElement_2 = Roact.createElement
    local v4 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
    local v5 = {
        layout = Roact.createElement(
            "UIListLayout",
            {
                VerticalAlignment = Enum.VerticalAlignment.Top,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
        dividerTop = Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                LayoutOrder = 1,
                BackgroundColor3 = a1.props.searchDividerColor3,
                BackgroundTransparency = a1.props.searchDividerTransparency,
                Size = UDim2.new(1, 0, 0, a1.props.searchDividerHeight),
            }
        ),
        callbackBoxContainer = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(1, -a1.props.searchBoxBorderThickness * 2, 0, a1.props.searchBoxHeight + a1.props.searchBoxTopPadding + a1.props.searchBoxBottomPadding),
            },
            {
                UIPadding = Roact.createElement(
                    "UIPadding",
                    {
                        PaddingBottom = UDim.new(0, a1.props.searchBoxBottomPadding),
                        PaddingLeft = UDim.new(0, a1.props.searchBoxLeftPadding),
                        PaddingRight = UDim.new(0, a1.props.searchBoxRightPadding),
                        PaddingTop = UDim.new(0, a1.props.searchBoxTopPadding),
                    }
                ),
                callbackBox = Roact.createElement(
                    CallbackInputBoxWithIcon,
                    {
                        backgroundTransparency = a1.props.searchBackgroundTransparency,
                        backgroundColor3 = a1.props.searchBackgroundColor3,
                        borderColor = a1.props.searchBoxBorderColor,
                        borderTransparency = a1.props.searchBoxBorderTransparency,
                        borderThickness = a1.props.searchBoxBorderThickness,
                        cornerRadius = a1.props.searchBoxCornerRadius,
                        iconCellWidth = a1.props.searchIconCellWidth,
                        iconSize = a1.props.searchIconSize,
                        iconColor3 = a1.props.searchIconColor3,
                        iconTransparency = a1.props.searchIconTransparency,
                        iconImage = a1.props.searchIconImage,
                        inputTextFont = a1.props.searchInputTextFont,
                        inputTextColor3 = a1.props.searchInputTextColor3,
                        inputTextSize = a1.props.searchInputTextSize,
                        inputTextTransparency = a1.props.searchInputTextTransparency,
                        placeholderTextTransparency = a1.props.searchPlaceholderTextTransparency,
                        placeholderTextColor3 = a1.props.searchPlaceholderTextColor3,
                        placeholderText = a1.props.searchPlaceholderText,
                        clearIconColor3 = a1.props.searchClearIconColor3,
                        clearIcon = a1.props.searchClearIcon,
                        textChangedCallback = function(a1_2) -- Line: 195; upvalues: a1 (val)
                            a1:setState({filterText = a1_2})
                        end,
                    }
                ),
            }
        ),
        dividerBottom = Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                LayoutOrder = 3,
                BackgroundColor3 = a1.props.searchDividerColor3,
                BackgroundTransparency = a1.props.searchDividerTransparency,
                Size = UDim2.new(1, 0, 0, a1.props.searchDividerHeight),
            }
        ),
    }
    local createElement_9 = Roact.createElement
    local v6 = {
        Size = UDim2.new(1, 0, 1, -a1.props.searchBoxHeight - a1.props.searchBoxTopPadding - a1.props.searchBoxBottomPadding - a1.props.searchDividerHeight * 2),
        CanvasSize = UDim2.new(0, 0, 0, v2 * a1.props.entryHeight),
        BackgroundTransparency = 1,
        ScrollBarThickness = 5,
        ElasticBehavior = Enum.ElasticBehavior.Always,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollBarImageTransparency = a1.props.scrollBarImageTransparency,
        ScrollBarImageColor3 = a1.props.scrollBarImageColor3,
        BottomImage = "rbxasset://textures/ui/LuaChat/9-slice/scroll-bar.png",
        MidImage = "rbxasset://textures/ui/LuaChat/9-slice/scroll-bar.png",
        TopImage = "rbxasset://textures/ui/LuaChat/9-slice/scroll-bar.png",
        LayoutOrder = 4,
    }

    v6[Roact.Change.CanvasPosition] = function(a1_2) -- Line: 234; upvalues: a1 (val)
        local Offset = a1_2.CanvasSize.Y.Offset

        if not a1.isTouchingBottom
            and Offset <= a1_2.CanvasPosition.Y + a1_2.AbsoluteSize.Y then
            a1.isTouchingBottom = true

            if not a1.props.scrollTouchedBottomCallback then
                return
            end

            a1.props.scrollTouchedBottomCallback()

            return
        end

        if a1_2.CanvasPosition.Y + a1_2.AbsoluteSize.Y < Offset then
            a1.isTouchingBottom = false
        end
    end

    v5.entryList = createElement_9("ScrollingFrame", v6, v3)

    return createElement_2("Frame", v4, v5)
end

return v1