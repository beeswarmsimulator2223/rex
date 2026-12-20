-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.NoFriendsView
-- Decompile time: 8.48 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local FFlagFontFaceSocialFriends = require(Parent.SharedFlags).FFlagFontFaceSocialFriends
local dependencies = require(FriendsLanding.dependencies)
local React = dependencies.React
local Dash = dependencies.Dash
local UIBlox = dependencies.UIBlox
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local StandardButtonSize = UIBlox.App.Button.Enum.StandardButtonSize
local Colors = UIBlox.App.Style.Colors
local useStyle = UIBlox.Core.Style.useStyle
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useLocalization = dependencies.Hooks.useLocalization
local TextKeys = require(FriendsLanding.Common.TextKeys)
local AppFonts = require(Parent.Style).AppFonts
local Foundation = require(Parent.Foundation)
local Image = Foundation.Image
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local Assets = FoundationCloudAssets.Assets
local preloadAsset = FoundationCloudAssets.preloadAsset
local u70 = game:DefineFastFlag("MigrateNoFriendsViewToFoundation", false)
local u71 = {
    layoutOrder = 0,
    addFriendsBtnEnabled = true,
    openAddFriendsPage = Dash.noop,
    addFriendsBtnLabelKey = TextKeys.ADD_FRIENDS_BTN,
    noFriendsTextLabelKey = TextKeys.NO_FRIENDS_TEXT,
}

local function loadFoundationCloudAsset(a1)
    -- Line: 62
    -- upvalues: preloadAsset (val), Assets (val)
    -- types: a1: string
    preloadAsset(a1)

    local v1 = Assets[a1]

    return v1.assetId, v1.size
end

return function(a1)
    -- Line: 68
    -- upvalues: Dash (val), u71 (val), u70 (val), preloadAsset (val), Assets (val), React (val), useLocalization (val)
    -- upvalues: useStyle (val), useTokens (val), Image (val), ImageSetLabel (val), Images (val), Colors (val)
    -- upvalues: StyledTextLabel (val), FFlagFontFaceSocialFriends (val), AppFonts (val), normalizeFontFace (val)
    -- upvalues: Button (val), ButtonType (val), StandardButtonSize (val)
    local v1
    local u9 = Dash.join(
        u71,
        a1 or {}
    )
    local v2 = if not u70 then nil else "pictograms/collaborators"
    local v3 = nil
    local v4 = nil

    if u70 then
        preloadAsset(v2)

        v1 = Assets[v2]
        v3 = v1.assetId
        v4 = v1.size
    end

    local v5 = if not u70 then nil else v4 / 3
    React.useEffect(
        function() -- Line: 81; upvalues: u9 (val)
            if u9.pageLoadingTimeReport then
                u9.pageLoadingTimeReport()
            end

            if u9.pageRenderReport then
                u9.pageRenderReport()
            end
        end,
        {}
    )

    local v6 = useLocalization({
        addFriendsBtn = u9.addFriendsBtnLabelKey,
        noFriendsText = u9.noFriendsTextLabelKey,
        noFriendsHeader = u9.noFriendsHeaderKey,
    })
    v1 = useStyle()
    local v7 = useTokens()
    local createElement = React.createElement
    local v8 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        LayoutOrder = u9.layoutOrder,
    }
    local v9 = {}
    local createElement_2 = React.createElement
    local v10 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
    local v11 = {
        SidePadding = React.createElement(
            "UIPadding",
            {PaddingRight = UDim.new(0, 30), PaddingLeft = UDim.new(0, 30)}
        ),
    }
    v11.UIList = React.createElement(
        "UIListLayout",
        {
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            Padding = UDim.new(0, 15),
        }
    )
    local v12 = if not u70 then
        React.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Image = Images["icons/graphic/findfriends_xlarge"],
                ImageColor3 = Colors.White,
                Size = UDim2.fromOffset(96, 96),
            }
        )
    else
        React.createElement(
            Image,
            {
                LayoutOrder = 1,
                Image = v3,
                imageStyle = v7.Color.Content.Emphasis,
                Size = UDim2.fromOffset(v5.X, v5.Y),
            }
        )
    v11.Imagelabel = v12
    v11.Headerlabel = if not u9.noFriendsHeaderKey or not v6.noFriendsHeader then
        nil
    else
        React.createElement(
            StyledTextLabel,
            {
                layoutOrder = 2,
                text = v6.noFriendsHeader,
                fontStyle = v1.Font.Header1,
                colorStyle = v1.Theme.TextEmphasis,
                automaticSize = Enum.AutomaticSize.Y,
                size = UDim2.new(1, 0, 0, 0),
                textXAlignment = Enum.TextXAlignment.Center,
                textYAlignment = Enum.TextYAlignment.Center,
            }
        )
    v11.Textlabel = React.createElement(
        "TextLabel",
        {
            TextWrapped = true,
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            AutomaticSize = Enum.AutomaticSize.Y,
            Font = if not FFlagFontFaceSocialFriends then AppFonts.default:getDefault() else nil,
            FontFace = if not FFlagFontFaceSocialFriends then
                nil
            else
                normalizeFontFace(v1.Tokens.Typography.BodySmall.Font),
            Size = UDim2.new(1, 0, 0, 0),
            Text = v6.noFriendsText,
            TextColor3 = v1.Theme.TextMuted.Color,
            TextSize = v1.Font.Header2.RelativeSize * v1.Font.BaseSize,
            TextTransparency = v1.Theme.TextMuted.Transparency,
        }
    )
    v11.Padding = React.createElement(
        "Frame",
        {LayoutOrder = 4, BackgroundTransparency = 1, Size = UDim2.new(0, 0, 0, 10)}
    )
    local addFriendsBtnEnabled = u9.addFriendsBtnEnabled
        and React.createElement(
            Button,
            {
                layoutOrder = 5,
                buttonType = ButtonType.PrimarySystem,
                text = v6.addFriendsBtn,
                standardSize = StandardButtonSize.Regular,
                onActivated = u9.openAddFriendsPage,
            }
        )
    v11.AddFriendsButton = addFriendsBtnEnabled
    v9.IndicatorInner = createElement_2("Frame", v10, v11)

    return createElement("Frame", v8, v9)
end