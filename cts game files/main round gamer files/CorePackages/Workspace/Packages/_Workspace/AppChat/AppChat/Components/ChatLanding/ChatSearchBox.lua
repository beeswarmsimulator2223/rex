-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ChatSearchBox
-- Decompile time: 2.45 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local SearchTopBar = require(AppChat.Components.ChatLanding.SearchTopBar)
local u22 = {
    paddingTop = 0,
    paddingBottom = 6,
    paddingLeft = 12,
    paddingRight = 12,
    layoutOrder = -1,
}

local function u23() -- Line: 32
end

return function(a1)
    -- Line: 34
    -- upvalues: Cryo (val), u22 (val), useLocalization (val), React (val), SearchTopBar (val), u23 (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.union(u22, a1)
    local v2 = useLocalization({searchPlaceholderText = "Feature.Chat.Label.SearchWord", cancelText = "Feature.Chat.Action.Cancel"})

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v1.height - v1.paddingBottom - v1.paddingTop),
            LayoutOrder = v1.layoutOrder,
        },
        {
            filterBox = React.createElement(
                SearchTopBar,
                {
                    shouldShowCancel = false,
                    captureFocusOnMount = false,
                    initialInputText = v1.initialText or "",
                    cancelText = v2.cancelText,
                    searchPlaceholderText = v2.searchPlaceholderText,
                    cancelCallback = u23,
                    filterBoxPaddingTop = v1.paddingTop,
                    filterBoxPaddingBottom = v1.paddingBottom,
                    filterBoxPaddingLeft = v1.paddingLeft,
                    filterBoxPaddingRight = v1.paddingRight,
                    textChangedCallback = v1.onFilter,
                }
            ),
            heightFlexOverride = React.createElement(
                "UIFlexItem",
                {FlexMode = Enum.UIFlexMode.None}
            ),
        }
    )
end