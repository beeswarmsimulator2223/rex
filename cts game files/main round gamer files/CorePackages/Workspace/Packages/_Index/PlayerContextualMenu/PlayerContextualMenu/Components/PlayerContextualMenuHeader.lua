-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerContextualMenu.PlayerContextualMenu.Components.PlayerContextualMenuHeader
-- Decompile time: 5.67 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Style = require(Parent.Style)
local SharedFlags = require(Parent.SharedFlags)
local SocialCommon = require(Parent.SocialCommon)
local UIBlox = require(Parent.UIBlox)
local FFlagSocialPlayIarcRatingLogo = SharedFlags.FFlagSocialPlayIarcRatingLogo
local useDesignTokens = Style.useDesignTokens
local PlayerName = UIBlox.App.Indicator.PlayerName
local PlayerContext = UIBlox.App.Indicator.PlayerContext
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local View = Foundation.View
local appendIarcRatingIcon = SocialCommon.Components.appendIarcRatingIcon

return function(a1)
    -- Line: 49
    -- upvalues: useDesignTokens (val), FFlagSocialPlayIarcRatingLogo (val), React (val), Button (val), ButtonType (val)
    -- upvalues: PlayerName (val), PlayerContext (val), View (val), appendIarcRatingIcon (val)
    local u3 = useDesignTokens(function(a1) -- Line: 50; upvalues: FFlagSocialPlayIarcRatingLogo (upval)
        return {
            contextTextSpacing = a1.Size.Size_150,
            joinEventSpacing = a1.Size.Size_300,
            padding = a1.Size.Size_400,
            joinEventButtonHeight = a1.Size.Size_1200,
            iarcRatingIconHeight = if not FFlagSocialPlayIarcRatingLogo then nil else a1.Size.Size_1300,
        }
    end)

    local function v1() -- Line: 60; upvalues: a1 (val), React (upval), u3 (val), Button (upval), ButtonType (upval)
        if not a1.renderJoinEventButton and not a1.joinEventText then
            return nil
        end

        local createElement = React.createElement
        local v1 = {
            LayoutOrder = 5,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        }
        local v2 = {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                }
            ),
            JoinEventSpacing = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 4,
                    Size = UDim2.new(1, 0, 0, u3.joinEventSpacing),
                }
            ),
        }
        local v3 = if not a1.renderJoinEventButton then
            React.createElement(
                Button,
                {
                    isLoading = false,
                    layoutOrder = 5,
                    buttonType = ButtonType.PrimaryContextual,
                    onActivated = a1.joinEventOnActivated,
                    size = UDim2.new(1, 0, 0, u3.joinEventButtonHeight),
                    text = a1.joinEventText,
                }
            )
        else
            a1.renderJoinEventButton()
        v2.JoinButton = v3

        return createElement("Frame", v1, v2)
    end

    local v2 = FFlagSocialPlayIarcRatingLogo

    if v2 then
        v2 = false

        if a1.iarcRatingIcon ~= nil then
            v2 = a1.iarcRatingIconAspectRatio ~= nil
        end
    end

    local v3 = React.createElement(
        PlayerName,
        {
            layoutOrder = 1,
            automaticSize = Enum.AutomaticSize.XY,
            displayNameItem = a1.displayNameItem,
            userNameItem = a1.userNameItem,
            vendorNameItem = a1.vendorNameItem,
        }
    )
    local v4 = if not a1.contextText then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, u3.contextTextSpacing),
            }
        )
    local v5 = if not a1.contextText then
        nil
    else
        React.createElement(
            PlayerContext,
            {
                layoutOrder = 3,
                Selectable = false,
                icon = a1.contextIcon,
                iconColor = a1.contextIconColor,
                iconTransparency = a1.contextIconTransparency,
                text = a1.contextText,
            }
        )
    local createElement_4 = React.createElement
    local v6 = {
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        BackgroundTransparency = 1,
    }

    v6[React.Change.AbsoluteSize] = function(a1_2) -- Line: 126; upvalues: a1 (val)
        a1.onHeaderHeightChanged(a1_2.AbsoluteSize.Y)
    end

    local v7 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
            }
        ),
    }
    v7.UIPadding = React.createElement(
        "UIPadding",
        {
            PaddingTop = UDim.new(0, u3.padding),
            PaddingBottom = UDim.new(0, u3.padding),
            PaddingLeft = UDim.new(0, u3.padding),
            PaddingRight = UDim.new(0, u3.padding),
        }
    )
    v7.HeaderInfoRow = if not FFlagSocialPlayIarcRatingLogo or not a1.contextText or not v2 then
        nil
    else
        React.createElement(
            View,
            {tag = "row align-y-center gap-small size-full-0 auto-y", LayoutOrder = 1},
            appendIarcRatingIcon(
                {
                    HeaderInfoColumn = React.createElement(
                        View,
                        {tag = "col fill auto-y", LayoutOrder = 1},
                        {PlayerName = v3, ContextTextSpacing = v4, PlayerContext = v5}
                    ),
                },
                a1.iarcRatingIcon,
                a1.iarcRatingIconAspectRatio,
                u3.iarcRatingIconHeight
            )
        )
    v7.PlayerName = if not FFlagSocialPlayIarcRatingLogo then
        v3
    else
        if not a1.contextText then v3 else if v2 then nil else v3
    v7.ContextTextSpacing = if not FFlagSocialPlayIarcRatingLogo then
        v4
    else
        if not a1.contextText then v4 else if v2 then nil else v4
    v7.PlayerContext = if not FFlagSocialPlayIarcRatingLogo then
        v5
    else
        if not a1.contextText then v5 else if v2 then nil else v5
    v7.JoinButton = v1()

    return createElement_4("Frame", v6, v7)
end