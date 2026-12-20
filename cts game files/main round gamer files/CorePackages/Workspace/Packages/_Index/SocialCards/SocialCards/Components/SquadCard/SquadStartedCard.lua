-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.SquadCard.SquadStartedCard
-- Decompile time: 5.80 ms

local Parent = script:FindFirstAncestor("SocialCards").Parent
local Foundation = require(Parent.Foundation)
local getStandardSizeAvatarHeadShotRbxthumb = require(Parent.UserLib).Utils.getStandardSizeAvatarHeadShotRbxthumb
local ImagePile = require(Parent.AppBlox).ImagePile
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens
local SquadJoinButton = require(Parent.Squads.SquadJoinButton)
local SquadComponentAccessWrapper = require(Parent.Squads.SquadComponentAccessWrapper)
local SquadButtonSourceEnum = (require(Parent.Squads.Enums)).SquadButtonSourceEnum

return function(a1)
    -- Line: 23
    -- upvalues: useNavigation (val), useTokens (val), useLocalization (val), React (val)
    -- upvalues: getStandardSizeAvatarHeadShotRbxthumb (val), ImagePile (val), Foundation (val)
    -- upvalues: SquadComponentAccessWrapper (val), SquadJoinButton (val), SquadButtonSourceEnum (val)
    -- types: a1: table
    local u2 = useNavigation()
    local u4 = useTokens()
    local v1 = useLocalization({
        onePersonActive = "Feature.Squads.Description.OnePersonActive",
        partyStarted = "Feature.Squads.Label.PartyStartedText",
        manyPeopleActive = {"Feature.Squads.Description.ManyPeopleActive", userCount = #a1.participantUserIds},
    })
    local v2 = React.useCallback(
        function(a1)
            -- Line: 32
            -- upvalues: getStandardSizeAvatarHeadShotRbxthumb (upval), u4 (val), React (upval), ImagePile (upval)
            local v1 = {}

            for i, v in ipairs(a1) do
                table.insert(
                    v1,
                    {
                        Image = getStandardSizeAvatarHeadShotRbxthumb((tostring(v))),
                        BackgroundColor3 = u4.Color.Surface.Surface_200.Color3:lerp(u4.Color.ActionStandard.Background.Color3, 1 - u4.Color.ActionStandard.Background.Transparency),
                    }
                )
            end

            local createElement = React.createElement
            local v2 = ImagePile
            local v3 = {images = v1}
            local Color3 = if u4.Config.Theme.IsUIBlox ~= "true" then
                u4.Color.Surface.Surface_200.Color3
            else
                u4.Color.Shift.Shift_200.Color3
            v3.imageBorderColor = Color3

            return createElement(v2, v3)
        end,
        {}
    )
    local createElement = React.createElement
    local View = Foundation.View
    local v3 = {
        tag = "bg-shift-200 radius-large",
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0),
        layout = {
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, u4.Gap.Small),
            SortOrder = Enum.SortOrder.LayoutOrder,
        },
        padding = {
            bottom = UDim.new(0, u4.Padding.Medium),
            left = UDim.new(0, u4.Padding.Large),
            right = UDim.new(0, u4.Padding.Large),
            top = UDim.new(0, u4.Padding.Medium),
        },
        selection = {Selectable = true},
    }
    local v4 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v5 = {
        LayoutOrder = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.fromScale(1, 0),
        layout = {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, u4.Gap.Large),
            VerticalAlignment = Enum.VerticalAlignment.Center,
        },
    }
    local v6 = {
        Thumbnail = if not (#a1.participantUserIds > 0) then
            nil
        else
            React.createElement(
                Foundation.View,
                {
                    LayoutOrder = 1,
                    Size = UDim2.fromOffset(u4.Size.Size_1000, u4.Size.Size_1000),
                },
                {v2(a1.participantUserIds)}
            ),
    }
    local createElement_4 = React.createElement
    local View_4 = Foundation.View
    local v7 = {LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.Y}
    local v8 = if not (#a1.participantUserIds > 0) then
        UDim2.fromScale(1, 0)
    else
        UDim2.new(1, -u4.Size.Size_1000 - u4.Padding.Large, 0, 0)
    v7.Size = v8
    v7.layout = {
        FillDirection = Enum.FillDirection.Vertical,
        Padding = UDim.new(0, u4.Gap.XSmall),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    v8 = {
        Title = React.createElement(
            Foundation.Text,
            {
                LayoutOrder = 1,
                AutomaticSize = Enum.AutomaticSize.XY,
                backgroundStyle = u4.Color.None,
                fontStyle = u4.Typography.TitleMedium,
                Text = v1.partyStarted,
                textStyle = u4.Color.Content.Emphasis,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }
        ),
    }
    local createElement_6 = React.createElement
    local Text_2 = Foundation.Text
    local v9 = {
        LayoutOrder = 2,
        AutomaticSize = Enum.AutomaticSize.XY,
        backgroundStyle = u4.Color.None,
        fontStyle = u4.Typography.LabelSmall,
    }
    local onePersonActive = if #a1.participantUserIds ~= 1 then
        v1.manyPeopleActive
    else
        v1.onePersonActive
    v9.Text = onePersonActive
    v9.textStyle = u4.Color.Content.Muted
    v9.TextTruncate = Enum.TextTruncate.AtEnd
    v8.Status = createElement_6(Text_2, v9)
    v6.TextContainer = createElement_4(View_4, v7, v8)
    v4.InfoContainer = createElement_2(View_2, v5, v6)
    v4.ActionButton = React.createElement(
        SquadComponentAccessWrapper,
        {parentChannelId = a1.conversationId},
        {
            React.createElement(
                SquadJoinButton,
                {
                    isFullWidth = true,
                    isInCard = true,
                    layoutOrder = 3,
                    shouldAnimate = false,
                    conversationId = a1.conversationId,
                    onActivated = function() -- Line: 133; upvalues: u2 (val), a1 (val)
                        u2.navigate(
                            "SquadLobby",
                            {conversationId = a1.conversationId}
                        )
                    end,
                    squadButtonSource = SquadButtonSourceEnum.PartyStartedCard,
                    squadLocation = a1.squadLocation,
                }
            ),
        }
    )

    return createElement(View, v3, v4)
end