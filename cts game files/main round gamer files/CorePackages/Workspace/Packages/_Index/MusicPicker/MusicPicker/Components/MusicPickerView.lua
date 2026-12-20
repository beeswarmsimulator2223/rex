-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MusicPicker.MusicPicker.Components.MusicPickerView
-- Decompile time: 6.96 ms

local MusicPicker = script:FindFirstAncestor("MusicPicker")
local Parent = MusicPicker.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local View = Foundation.View
local useStyleTags = Foundation.Hooks.useStyleTags
local useTokens = Foundation.Hooks.useTokens
local MusicPickerList = require(MusicPicker.Components.MusicPickerList)
local MusicPickerTabStrip = require(MusicPicker.Components.MusicPickerTabStrip)

require(MusicPicker.Types.MusicPickerTypes)

local MagnifyingGlass = BuilderIcons.Icon.MagnifyingGlass
local X = BuilderIcons.Icon.X

local function findActiveTab(a1, a2) -- Line: 52; types: a1: table, a2: string?
    for i, j in a1 do
        if j.id == a2 then
            return j
        end
    end

    if #a1 > 0 then
        return a1[1]
    end

    return nil
end

return function(a1)
    -- Line: 61
    -- upvalues: useTokens (val), useStyleTags (val), React (val), MusicPickerList (val), MusicPickerTabStrip (val)
    -- upvalues: View (val), Foundation (val), Text (val), IconButton (val), X (val), Icon (val), MagnifyingGlass (val)
    -- types: a1: table
    local createElement_11, createElement_4, createElement_9, safeAreaInsets, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = useTokens()
    local v10 = useStyleTags("fill size-0-full text-body-large text-align-x-left text-align-y-center text-no-wrap clip gui-object-defaults")
    local Emphasis = v9.Color.Content.Emphasis

    if a1.mode ~= "search" then
        local v11
        local tabs = a1.tabs

        for i, j in tabs do
            if j.id == a1.activeTabId then
                v11 = j
                v7 = {}

                if a1.showTabs ~= false then
                    v7.TabStrip = React.createElement(
                        MusicPickerTabStrip,
                        {
                            LayoutOrder = 1,
                            tabs = a1.tabs,
                            activeTabId = a1.activeTabId,
                            onTabSelected = a1.onTabSelected,
                        }
                    )
                end

                if v11 ~= nil then
                    v7.Content = React.createElement(
                        MusicPickerList,
                        {LayoutOrder = 2, content = v11.content, onSelect = a1.onSelect}
                    )
                end

                v6 = React.createElement(React.Fragment, nil, v7)
                safeAreaInsets = a1.safeAreaInsets
                v7 = math.max(if safeAreaInsets == nil then 0 else safeAreaInsets.left, v9.Padding.XLarge)
                v8 = math.max(if safeAreaInsets == nil then 0 else safeAreaInsets.right, v9.Padding.XLarge)
                createElement_4 = React.createElement
                v1 = {
                    tag = "col align-x-center align-y-top gap-small position-bottom-center anchor-bottom-center size-full-0 radius-medium bg-surface-100",
                    ZIndex = 5,
                    onActivated = function() -- Line: 111
                    end,
                    Size = UDim2.fromScale(1, 0.6666666666666666),
                    stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                    padding = {
                        top = UDim.new(0, v9.Padding.Medium),
                        left = UDim.new(0, v7),
                        right = UDim.new(0, v8),
                    },
                }
                v2 = {
                    DragHandle = React.createElement(
                        View,
                        {
                            LayoutOrder = 1,
                            tag = "radius-circle bg-surface-300",
                            Size = UDim2.fromOffset(32, 4),
                        }
                    ),
                    ModalHeaderBar = React.createElement(
                        View,
                        {
                            LayoutOrder = 2,
                            tag = "row flex-x-between align-x-center align-y-center size-full-0 auto-y",
                        },
                        {
                            Title = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 1,
                                    tag = "auto-xy text-heading-small text-align-x-left text-align-y-top text-truncate-end content-emphasis",
                                    Text = a1.titleText,
                                }
                            ),
                            CloseButton = React.createElement(
                                IconButton,
                                {
                                    LayoutOrder = 2,
                                    icon = X,
                                    onActivated = a1.onClose,
                                    size = Foundation.Enums.IconSize.Small,
                                    variant = Foundation.Enums.ButtonVariant.Utility,
                                }
                            ),
                        }
                    ),
                }
                createElement_9 = React.createElement
                v3 = {
                    LayoutOrder = 3,
                    tag = "row align-y-center gap-large size-full-1000 padding-x-medium stroke-standard stroke-emphasis",
                    cornerRadius = UDim.new(0.5, 0),
                }
                v4 = {
                    SearchIcon = React.createElement(
                        Icon,
                        {
                            name = MagnifyingGlass,
                            size = Foundation.Enums.IconSize.Medium,
                            style = Emphasis,
                        }
                    ),
                }
                createElement_11 = React.createElement
                v5 = {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ClearTextOnFocus = false,
                    MultiLine = false,
                    PlaceholderColor3 = Emphasis.Color3,
                    PlaceholderText = a1.searchPlaceholder,
                    Text = a1.searchText,
                    TextColor3 = Emphasis.Color3,
                    TextTransparency = Emphasis.Transparency,
                    [React.Tag] = v10,
                }

                v5[React.Change.Text] = function(a1_2) -- Line: 101; upvalues: a1 (val); types: a1_2: userdata
                    a1.onSearchChanged(a1_2.Text)
                end

                v5[React.Event.FocusLost] = function(a1_2, a2)
                    -- Line: 104
                    -- upvalues: a1 (val)
                    -- types: a1_2: userdata, a2: boolean
                    if a2 then
                        a1.onSubmitSearch()
                    end
                end

                v4.Input = createElement_11("TextBox", v5)
                v2.SearchBar = createElement_9(View, v3, v4)
                v2.Body = React.createElement(
                    View,
                    {
                        LayoutOrder = 4,
                        tag = "col align-x-center align-y-top gap-xsmall size-full",
                        flexItem = {FlexMode = Enum.UIFlexMode.Shrink},
                    },
                    v6
                )

                return createElement_4(View, v1, v2)
            end
        end

        v11 = if not (#tabs > 0) then nil else tabs[1]
        v7 = {}

        if a1.showTabs ~= false then
            v7.TabStrip = React.createElement(
                MusicPickerTabStrip,
                {
                    LayoutOrder = 1,
                    tabs = a1.tabs,
                    activeTabId = a1.activeTabId,
                    onTabSelected = a1.onTabSelected,
                }
            )
        end

        if v11 ~= nil then
            v7.Content = React.createElement(
                MusicPickerList,
                {LayoutOrder = 2, content = v11.content, onSelect = a1.onSelect}
            )
        end

        v6 = React.createElement(React.Fragment, nil, v7)
    else
        v6 = React.createElement(
            MusicPickerList,
            {LayoutOrder = 1, content = a1.searchContent, onSelect = a1.onSelect}
        )
    end

    safeAreaInsets = a1.safeAreaInsets
    v7 = math.max(if safeAreaInsets == nil then 0 else safeAreaInsets.left, v9.Padding.XLarge)
    v8 = math.max(if safeAreaInsets == nil then 0 else safeAreaInsets.right, v9.Padding.XLarge)
    createElement_4 = React.createElement
    v1 = {
        tag = "col align-x-center align-y-top gap-small position-bottom-center anchor-bottom-center size-full-0 radius-medium bg-surface-100",
        ZIndex = 5,
        onActivated = function() -- Line: 111
        end,
        Size = UDim2.fromScale(1, 0.6666666666666666),
        stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
        padding = {
            top = UDim.new(0, v9.Padding.Medium),
            left = UDim.new(0, v7),
            right = UDim.new(0, v8),
        },
    }
    v2 = {
        DragHandle = React.createElement(
            View,
            {
                LayoutOrder = 1,
                tag = "radius-circle bg-surface-300",
                Size = UDim2.fromOffset(32, 4),
            }
        ),
        ModalHeaderBar = React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = "row flex-x-between align-x-center align-y-center size-full-0 auto-y",
            },
            {
                Title = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "auto-xy text-heading-small text-align-x-left text-align-y-top text-truncate-end content-emphasis",
                        Text = a1.titleText,
                    }
                ),
                CloseButton = React.createElement(
                    IconButton,
                    {
                        LayoutOrder = 2,
                        icon = X,
                        onActivated = a1.onClose,
                        size = Foundation.Enums.IconSize.Small,
                        variant = Foundation.Enums.ButtonVariant.Utility,
                    }
                ),
            }
        ),
    }
    createElement_9 = React.createElement
    v3 = {
        LayoutOrder = 3,
        tag = "row align-y-center gap-large size-full-1000 padding-x-medium stroke-standard stroke-emphasis",
        cornerRadius = UDim.new(0.5, 0),
    }
    v4 = {
        SearchIcon = React.createElement(
            Icon,
            {
                name = MagnifyingGlass,
                size = Foundation.Enums.IconSize.Medium,
                style = Emphasis,
            }
        ),
    }
    createElement_11 = React.createElement
    v5 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClearTextOnFocus = false,
        MultiLine = false,
        PlaceholderColor3 = Emphasis.Color3,
        PlaceholderText = a1.searchPlaceholder,
        Text = a1.searchText,
        TextColor3 = Emphasis.Color3,
        TextTransparency = Emphasis.Transparency,
        [React.Tag] = v10,
    }

    v5[React.Change.Text] = function(a1_2) -- Line: 101; upvalues: a1 (val); types: a1_2: userdata
        a1.onSearchChanged(a1_2.Text)
    end

    v5[React.Event.FocusLost] = function(a1_2, a2)
        -- Line: 104
        -- upvalues: a1 (val)
        -- types: a1_2: userdata, a2: boolean
        if a2 then
            a1.onSubmitSearch()
        end
    end

    v4.Input = createElement_11("TextBox", v5)
    v2.SearchBar = createElement_9(View, v3, v4)
    v2.Body = React.createElement(
        View,
        {
            LayoutOrder = 4,
            tag = "col align-x-center align-y-top gap-xsmall size-full",
            flexItem = {FlexMode = Enum.UIFlexMode.Shrink},
        },
        v6
    )

    return createElement_4(View, v1, v2)
end