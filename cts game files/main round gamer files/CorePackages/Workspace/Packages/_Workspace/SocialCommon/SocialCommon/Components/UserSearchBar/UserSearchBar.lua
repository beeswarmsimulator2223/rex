-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Components.UserSearchBar.UserSearchBar
-- Decompile time: 19.49 ms

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local CallbackInputBox = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({}).Components.CallbackInputBox
local React = require(Parent.React)
local RoactAppExperiment = require(Parent.RoactAppExperiment)
local Dash = require(Parent.Dash)
local UIBlox = require(Parent.UIBlox)
local IconSize = UIBlox.App.Constant.IconSize
local TextButton = UIBlox.App.Button.TextButton
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local useStyle = UIBlox.Core.Style.useStyle
local Foundation = require(Parent.Foundation)
local useThemeBackground = require(Parent.ThemeBackground).useThemeBackground
local Icon = Foundation.Icon
local Enums = Foundation.Enums
local GetTextSize = require(Parent.Style).GetTextSize
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local u57 = Images["icons/actions/edit/clear_small"]
local FFlagDisableAutocorrectSocialUserSearch = require(Parent.SharedFlags).FFlagDisableAutocorrectSocialUserSearch
local FFlagLuaAppLogSocialUserSearchUXExposure = require(Parent.SharedFlags).FFlagLuaAppLogSocialUserSearchUXExposure
local u71 = game:DefineFastString("DisableAutocorrectExperimentLayer", "Social.UserSearchUX")
local u72 = {
    cancelText = "Cancel",
    searchPlaceholderText = "Text",
    LayoutOrder = 1,
    isDisabled = false,
    captureFocusOnMount = false,
}

function u72.focusChangedCallback() -- Line: 74
end

return function(a1)
    -- Line: 77
    -- upvalues: FFlagDisableAutocorrectSocialUserSearch (val), RoactAppExperiment (val), u71 (val)
    -- upvalues: FFlagLuaAppLogSocialUserSearchUXExposure (val), Dash (val), u72 (val), useStyle (val)
    -- upvalues: useThemeBackground (val), React (val), GetTextSize (val), TextButton (val), ImageSetLabel (val)
    -- upvalues: Icon (val), Enums (val), normalizeFontFace (val), CallbackInputBox (val), u57 (val), IconSize (val)
    local v1
    local v2 = if not FFlagDisableAutocorrectSocialUserSearch then
        nil
    else
        RoactAppExperiment.useUserExperiment(
            {u71},
            function(a1) -- Line: 79; upvalues: u71 (upval)
                local v1 = a1[u71] or {}
                return v1.disableAutocorrectSocialUserSearch
            end,
            not FFlagLuaAppLogSocialUserSearchUXExposure
        )
    local u20 = Dash.join(
        u72,
        a1 or {}
    )
    local u22 = useStyle()
    local v3 = useThemeBackground() ~= nil
    local v4 = React.useRef(nil)
    local v5, u35 = React.useState(nil)
    local v6, u40 = React.useState(nil)

    React.useEffect(
        function() -- Line: 93; upvalues: u20 (val)
            if u20.onSelectCallback then
                u20.onSelectCallback()
            end

            if u20.resetOnMount then
                u20.resetOnMount()
            end
        end,
        {}
    )

    local X = (GetTextSize(u20.cancelText, u22.Font.BaseSize * u22.Font.Header2.RelativeSize, u22.Tokens.Typography.TitleLarge.Font, (Vector2.new(10000, 10000)))).X
    local v7 = UDim.new(0, 4)
    local v8 = if not u20.isDisabled then
        UDim2.new(1, -X - 12, 1, 0)
    else
        UDim2.new(1, 0, 1, 0)
    local Body = u22.Font.Body
    local v9 = u22.Font.BaseSize * Body.RelativeSize

    local function v10(a1, a2) -- Line: 122; upvalues: u20 (val), u35 (val), u22 (val), u40 (val)
        if u20.focusChangedCallback then
            u20.focusChangedCallback(a1, a2)
        end

        if a1 then
            u35(u22.Theme.SecondaryOnHover.Color)
            u40(u22.Theme.SecondaryOnHover.Transparency)

            return
        end

        u35(u22.Theme.Divider.Color)
        u40(u22.Theme.Divider.Transparency)
    end

    local createElement = React.createElement
    local v11 = {
        BorderSizePixel = 0,
        BackgroundTransparency = if not v3 then u22.Theme.BackgroundDefault.Transparency else 1,
        BackgroundColor3 = u22.Theme.BackgroundDefault.Color,
        Size = UDim2.new(1, 0, 1, 0),
        LayoutOrder = u20.LayoutOrder,
    }
    local v12 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = v7,
            }
        ),
    }
    v12.Padding = React.createElement(
        "UIPadding",
        {PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6)}
    )
    v12.CancelTextButton = if not u20.isDisabled then
        u20.cancelCallback
            and React.createElement(
                TextButton,
                {layoutOrder = 2, text = u20.cancelText, onActivated = u20.cancelCallback}
            )
    else
        nil
    local createElement_5 = React.createElement
    local v13 = {
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = v8,
        BackgroundColor3 = u22.Theme.UIMuted.Color,
        BackgroundTransparency = u22.Theme.UIMuted.Transparency,
    }
    local v14 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, 4)}
        ),
    }
    v14.UIStroke = React.createElement(
        "UIStroke",
        {
            Thickness = 1,
            Color = v5 or u22.Theme.Divider.Color,
            Transparency = v6 or u22.Theme.Divider.Transparency,
        }
    )
    v14.UIListLayout = React.createElement(
        "UIListLayout",
        {
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4),
        }
    )
    v14.UIPadding = React.createElement(
        "UIPadding",
        {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)}
    )
    v14.SearchIcon = React.createElement(
        Icon,
        {name = Enums.IconName.MagnifyingGlass, size = Enums.IconSize.Medium}
    )
    local createElement_11 = React.createElement
    local v15 = {BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.new(1, -28, 1, 0)}
    local v16 = {}

    if not u20.isDisabled then
        local createElement_13 = React.createElement
        local v17 = {
            clearButtonDisabled = false,
            initialInputText = u20.initialInputText,
            inputTextColor3 = u22.Theme.TextEmphasis.Color,
            inputTextFont = Body.Font,
            inputTextSize = v9,
            inputTextTransparency = u22.Theme.TextEmphasis.Transparency,
            inputTextXAlignment = Enum.TextXAlignment.Left,
        }
        v17.textInputType = if not FFlagDisableAutocorrectSocialUserSearch then
            nil
        else
            if not v2 then nil else Enum.TextInputType.NoSuggestions
        v17.returnKeyType = if not FFlagDisableAutocorrectSocialUserSearch then
            nil
        else
            if not v2 then nil else Enum.ReturnKeyType.Search
        v17.placeholderText = u20.searchPlaceholderText
        v17.placeholderTextColor3 = u22.Theme.TextDefault.Color
        v17.placeholderTextTransparency = u22.Theme.TextMuted.Transparency
        v17.captureFocusOnMount = u20.captureFocusOnMount
        v17.clearIcon = u57
        v17.clearIconColor3 = u22.Theme.IconEmphasis.Color
        v17.clearIconTransparency = u22.Theme.IconEmphasis.Transparency
        v17.clearButtonSize = IconSize.Small
        v17.textChangedCallback = u20.textChangedCallback
        v17.onSelectCallback = u20.onSelectCallback
        v17.focusChangedCallback = v10
        v17.returnPressedFromOnScreenKeyboardCallback = u20.returnPressedFromOnScreenKeyboardCallback
        v17.inputBoxRef = v4
        v1 = createElement_13(CallbackInputBox, v17)
    else
        v1 = React.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = u20.searchPlaceholderText,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                Size = UDim2.fromScale(1, 1),
                TextSize = v9,
                FontFace = normalizeFontFace(u22.Tokens.Typography.BodyLarge.Font),
                TextColor3 = u22.Theme.TextDefault.Color,
                TextTransparency = u22.Theme.TextMuted.Transparency,
            }
        )
    end

    v16.filterBox = v1
    v14.FilterBoxContainer = createElement_11("Frame", v15, v16)
    v12.FilterBoxBackground = createElement_5(ImageSetLabel, v13, v14)

    return createElement("Frame", v11, v12)
end