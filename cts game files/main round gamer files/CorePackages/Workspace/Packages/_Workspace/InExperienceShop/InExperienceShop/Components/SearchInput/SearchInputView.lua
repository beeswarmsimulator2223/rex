-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.SearchInput.SearchInputView
-- Decompile time: 6.38 ms

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local u21 = {searchPlaceholder = "Feature.Catalog.Label.Search", clear = "Feature.Avatar.Action.Clear"}

return function(a1)
    -- Line: 32
    -- upvalues: useTokens (val), useLocalization (val), u21 (val), normalizeFontFace (val), React (val)
    -- upvalues: Foundation (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useLocalization(u21)
    local v3 = normalizeFontFace(v1.Typography.BodyMedium.Font)
    local FontSize = v1.Typography.BodyMedium.FontSize
    local createElement = React.createElement
    local View = Foundation.View
    local v4 = {
        BackButton = React.createElement(
            Foundation.IconButton,
            {
                LayoutOrder = 0,
                icon = Foundation.Enums.IconName.ChevronLargeLeft,
                variant = Foundation.Enums.ButtonVariant.Utility,
                size = Foundation.Enums.ButtonSize.Small,
                onActivated = a1.onBack,
            }
        ),
    }
    local createElement_3 = React.createElement
    local View_2 = Foundation.View
    local v5 = {
        tag = "fill radius-medium bg-surface-200",
        LayoutOrder = 1,
        Size = UDim2.fromOffset(0, 36),
    }
    local v6 = {
        SearchIcon = React.createElement(
            Foundation.Icon,
            {
                name = Foundation.Enums.IconName.MagnifyingGlass,
                size = Foundation.Enums.IconSize.Small,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 12, 0.5, 0),
            }
        ),
    }
    local createElement_5 = React.createElement
    local v7 = {
        ref = a1.textBoxRef,
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClearTextOnFocus = false,
        ClipsDescendants = true,
        FontFace = v3,
        PlaceholderText = v2.searchPlaceholder,
        PlaceholderColor3 = v1.Color.Content.Default.Color3,
        Position = UDim2.new(0, 40, 0.5, 0),
        Size = UDim2.new(1, -40, 1, 0),
        Text = a1.text,
        TextColor3 = v1.Color.Content.Emphasis.Color3,
        TextSize = FontSize,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = false,
    }
    v7[React.Change.Text] = a1.onTextChanged
    v7[React.Event.FocusLost] = a1.onFocusLost
    v6.TextBox = createElement_5("TextBox", v7)
    v4.SearchField = createElement_3(View_2, v5, v6)
    v4.ClearButton = React.createElement(
        Foundation.Button,
        {
            LayoutOrder = 2,
            text = v2.clear,
            variant = Foundation.Enums.ButtonVariant.Utility,
            size = Foundation.Enums.InputSize.XSmall,
            onActivated = a1.onClear,
        }
    )

    return createElement(
        View,
        {
            tag = "row align-y-center gap-small size-full-0 auto-y padding-x-xlarge radius-medium",
            testId = "SearchInputView",
        },
        v4
    )
end