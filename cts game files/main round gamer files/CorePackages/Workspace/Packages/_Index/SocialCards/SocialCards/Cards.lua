-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Cards
-- Decompile time: 4.85 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local AltTextCard = require(Parent_2.Components).AltTextCard.AltTextCard
local CardComponent = require(Parent_2.utils).CardsHelper.CardComponent

require(Parent_2.CardsType)

local useTokens = Foundation.Hooks.useTokens
local u27 = {layoutOrder = 1}
u27.anchorPoint = Vector2.new(0, 0)
u27.position = UDim2.fromScale(0, 0)

local function renderCard(a1, a2, a3, a4, a5)
    -- Line: 32
    -- upvalues: CardComponent (val), Cryo (val), React (val), AltTextCard (val), Foundation (val)
    -- types: a2: string?, a3: table?, a4: table?
    local v1
    local v2 = {}
    local v3, v4, v5, v6 = a2, a3, a4, a1

    for i, v in ipairs(a1.components) do
        if not CardComponent[v.type] then
            v2 = {
                React.createElement(
                    AltTextCard,
                    {altText = v6.alt_text}
                ),
            }
            break
        else
            v1 = Cryo.Dictionary.join(
                v.data,
                {conversationId = v3, otherParticipantIds = v4}
            )

            if v5 then
                v1 = Cryo.Dictionary.join(v1, v5)
            end

            table.insert(v2, (React.createElement(CardComponent[v.type], v1)))
        end
    end

    return React.createElement(
        Foundation.View,
        {
            AutomaticSize = Enum.AutomaticSize.XY,
            backgroundStyle = v7.Color.Shift.Shift_200,
            cornerRadius = UDim.new(0, v7.Radius.Large),
        },
        v2
    )
end

return function(a1)
    -- Line: 66
    -- upvalues: Cryo (val), u27 (val), useTokens (val), renderCard (val), React (val), Foundation (val)
    -- types: a1: table
    local analyticsInfo, conversationId, otherParticipantIds
    local v1 = Cryo.Dictionary.union(u27, a1)
    local v2 = useTokens()
    local v3 = {}

    for k, v in pairs(v1.cards) do
        conversationId = v1.conversationId
        otherParticipantIds = v1.otherParticipantIds
        analyticsInfo = v1.analyticsInfo

        table.insert(v3, (renderCard(v, conversationId, otherParticipantIds, analyticsInfo, v2)))
    end

    return React.createElement(
        Foundation.View,
        {
            AutomaticSize = Enum.AutomaticSize.XY,
            AnchorPoint = v1.anchorPoint,
            Position = v1.position,
            LayoutOrder = v1.layoutOrder,
        },
        v3
    )
end