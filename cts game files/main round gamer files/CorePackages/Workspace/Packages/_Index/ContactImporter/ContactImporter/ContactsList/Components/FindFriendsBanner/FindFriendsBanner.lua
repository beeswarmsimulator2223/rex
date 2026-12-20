-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.FindFriendsBanner.FindFriendsBanner
-- Decompile time: 3.83 ms

local ContactImporter = script:FindFirstAncestor("ContactImporter")
local dependencies = require(ContactImporter.dependencies)
local React = dependencies.React
local UIBlox = dependencies.UIBlox
local useLocalization = dependencies.useLocalization
local useStyle = dependencies.useStyle
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local IconSize = UIBlox.App.Constant.IconSize
local StandardButtonSize = UIBlox.App.Button.Enum.StandardButtonSize
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local TextKeys = require(ContactImporter.Common.TextKeys)
local u39 = Images["icons/graphic/contacts_large"]

return function(a1)
    -- Line: 29
    -- upvalues: useLocalization (val), TextKeys (val), useStyle (val), React (val), ImageSetLabel (val), IconSize (val)
    -- upvalues: u39 (val), StyledTextLabel (val), Button (val), ButtonType (val), StandardButtonSize (val)
    -- types: a1: table
    local v1
    local openAmpUpsell = a1.openAmpUpsell
    local v2 = not a1.showMatchedContacts
    local isUserInGreenFindFriendsButtonExperiment = a1.isUserInGreenFindFriendsButtonExperiment
    local v3 = useLocalization({
        findFriendsButton = TextKeys.CONTACTS_FIND_FRIENDS_BUTTON,
        findFriendsDescription = TextKeys.CONTACTS_FIND_FRIENDS_DESCRIPTION,
        findFriendsDescriptionPV = TextKeys.CONTACTS_FIND_FRIENDS_DESCRIPTION_PV,
    })
    local v4 = useStyle()
    local createElement = React.createElement
    local v5 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 48),
        LayoutOrder = a1.layoutOrder,
    }
    local v6 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 12),
            }
        ),
    }
    v6.ImageIcon = React.createElement(
        ImageSetLabel,
        {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Size = UDim2.new(0, IconSize.Large, 0, IconSize.Large),
            ScaleType = Enum.ScaleType.Fit,
            Image = u39,
            ImageTransparency = v4.Theme.SystemPrimaryDefault.Transparency,
        }
    )
    local createElement_4 = React.createElement
    local v7 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.new(1, -((if not v2 then 0 else 122) + 48 + 12), 0, 48),
    }
    local v8 = {
        textLayout = React.createElement(
            "UIListLayout",
            {
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    local createElement_6 = React.createElement
    local v9 = {lineHeight = 1}
    local findFriendsDescription = if not v2 then
        v3.findFriendsDescriptionPV
    else
        v3.findFriendsDescription
    v9.text = findFriendsDescription
    v9.fontStyle = v4.Font.CaptionBody
    v9.colorStyle = v4.Theme.TextDefault
    v9.size = UDim2.new(1, 0, 1, 0)
    v9.textTruncate = Enum.TextTruncate.AtEnd
    v9.textXAlignment = Enum.TextXAlignment.Left
    v9.textYAlignment = Enum.TextYAlignment.Center
    v8.Description = createElement_6(StyledTextLabel, v9)
    v6.TextFrame = createElement_4("Frame", v7, v8)

    if not v2 then
        v1 = nil
    else
        local createElement_7 = React.createElement
        v7 = {
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.new(0, 110, 0, 48),
            AnchorPoint = Vector2.new(1, 0.5),
        }
        v8 = {
            ButtonLayout = React.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
        }
        local createElement_9 = React.createElement
        v9 = {fitContent = false}
        local PrimaryContextual = if not isUserInGreenFindFriendsButtonExperiment then
            ButtonType.PrimarySystem
        else
            ButtonType.PrimaryContextual
        v9.buttonType = PrimaryContextual
        v9.standardSize = StandardButtonSize.XSmall
        v9.text = v3.findFriendsButton
        v9.onActivated = openAmpUpsell
        v8.FindFriendsButton = createElement_9(Button, v9)
        v1 = createElement_7("Frame", v7, v8)
    end

    v6.ButtonFrame = v1

    return createElement("Frame", v5, v6)
end