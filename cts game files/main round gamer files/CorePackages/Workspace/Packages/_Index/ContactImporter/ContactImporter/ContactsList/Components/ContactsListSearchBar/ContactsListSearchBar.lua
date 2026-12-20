-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsListSearchBar.ContactsListSearchBar
-- Decompile time: 5.17 ms

local ContactImporter = script:FindFirstAncestor("ContactImporter")
local dependencies = require(ContactImporter.dependencies)
local Roact = dependencies.Roact
local React = dependencies.React
local UIBlox = dependencies.UIBlox
local SocialLibraries = dependencies.SocialLibraries
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local IconSize = UIBlox.App.Constant.IconSize
local CallbackInputBox = SocialLibraries.Components.CallbackInputBox
local Images = UIBlox.App.ImageSet.Images
local TextKeys = require(ContactImporter.Common.TextKeys)
local useStyle = dependencies.useStyle
local useLocalization = dependencies.useLocalization
local u29 = Images["icons/common/search"]
local u30 = Images["icons/actions/edit/clear_small"]

function ContactsListSearchBar(a1)
    -- Line: 29
    -- upvalues: useLocalization (val), TextKeys (val), useStyle (val), React (val), Roact (val), ImageSetLabel (val)
    -- upvalues: IconSize (val), u29 (val), CallbackInputBox (val), u30 (val)
    -- types: a1: table
    local v1 = useLocalization({searchContacts = TextKeys.SEARCH_CONTACTS})
    local v2 = useStyle()
    local v3, v4 = React.useState(false)
    local createElement = Roact.createElement
    local v5 = {
        BorderSizePixel = 0,
        BackgroundTransparency = v2.Theme.BackgroundMuted.Transparency,
        BackgroundColor3 = v2.Theme.BackgroundMuted.Color,
        Size = UDim2.new(1, 0, 0, a1.height),
        LayoutOrder = a1.layoutOrder,
    }
    local v6 = {
        layout = Roact.createElement(
            "UIListLayout",
            {
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 4),
            }
        ),
        BorderRadius = Roact.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, 4)}
        ),
    }
    local createElement_4 = React.createElement
    local v7 = {Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}
    local Color = if not v3 then
        v2.Theme.Divider.Color
    else
        v2.Theme.SecondaryOnHover.Color
    v7.Color = Color
    local Transparency = if not v3 then
        v2.Theme.Divider.Transparency
    else
        v2.Theme.SecondaryOnHover.Transparency
    v7.Transparency = Transparency
    v6.Border = createElement_4("UIStroke", v7)
    v6.padding = Roact.createElement(
        "UIPadding",
        {PaddingLeft = UDim.new(0, 13), PaddingRight = UDim.new(0, 13)}
    )
    v6.icon = Roact.createElement(
        ImageSetLabel,
        {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(0, IconSize.Small, 0, IconSize.Small),
            Image = u29,
            ImageColor3 = v2.Theme.IconEmphasis.Color,
        }
    )
    v6.searchBarWrapper = Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(1, -IconSize.Small, 0, a1.height),
        },
        {
            searchBar = Roact.createElement(
                CallbackInputBox,
                {
                    clearButtonDisabled = false,
                    clearIcon = u30,
                    clearIconColor3 = v2.Theme.IconEmphasis.Color,
                    clearIconTransparency = v2.Theme.IconEmphasis.Transparency,
                    clearButtonSize = IconSize.Small,
                    focusChangedCallback = v4,
                    inputTextColor3 = v2.Theme.TextEmphasis.Color,
                    inputTextTransparency = v2.Theme.TextEmphasis.Transparency,
                    placeholderText = v1.searchContacts,
                    placeholderTextColor3 = v2.Theme.TextMuted.Color,
                    placeholderTextTransparency = v2.Theme.TextMuted.Transparency,
                    inputTextXAlignment = Enum.TextXAlignment.Left,
                    textChangedCallback = a1.textChangeCallback,
                }
            ),
        }
    )

    return createElement("Frame", v5, v6)
end

return ContactsListSearchBar