-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.ExperienceInviteCard.ExperienceInviteCard
-- Decompile time: 2.80 ms

local Parent = script.Parent
local SocialCards = Parent:FindFirstAncestor("SocialCards")
local Parent_2 = SocialCards.Parent
local Localization = require(Parent_2.Localization)
local React = require(Parent_2.React)
local Signals = require(Parent_2.Signals)
local InviteCardView = require(Parent.InviteCardView)
local InviteTypes = require(Parent.InviteTypes)
local parseExperienceInvite = require(Parent.parseExperienceInvite)
local useInviteCardViewModel = require(Parent.useInviteCardViewModel)
local useJoinConfirmation = require(Parent.useJoinConfirmation)
local FFlagExperienceInviteJoinConfirmation = require(SocialCards.Flags.FFlagExperienceInviteJoinConfirmation)
local useLocalization = Localization.Hooks.useLocalization

local function ConnectedInviteCard(a1)
    -- Line: 25
    -- upvalues: React (val), Signals (val), useInviteCardViewModel (val), FFlagExperienceInviteJoinConfirmation (val)
    -- upvalues: useJoinConfirmation (val), InviteTypes (val), InviteCardView (val)
    local universeId = a1.universeId
    local actorId = a1.actorId
    local shareLinkId = a1.shareLinkId
    local v1 = {universeId, actorId, shareLinkId}
    local v2 = useInviteCardViewModel(
        React.useMemo(
            function() -- Line: 27; upvalues: Signals (upval), universeId (val), actorId (val), shareLinkId (val)
                return (Signals.createSignal({universeId = universeId, actorId = actorId, shareLinkId = shareLinkId}))
            end,
            v1
        ),
        a1.conversationId
    )

    if (if not FFlagExperienceInviteJoinConfirmation then
        nil
    else
        useJoinConfirmation(if v2.status ~= InviteTypes.InviteCardStatus.Ready then nil else v2.onJoin, a1))
        == nil then
        return React.createElement(InviteCardView, v2)
    end

    local v3 = table.clone(v2)
    v3.onJoin = v1.onJoin

    return React.createElement(
        React.Fragment,
        nil,
        {
            Card = React.createElement(InviteCardView, v3),
            JoinConfirmation = v1.dialog,
        }
    )
end

local function UnavailableInviteCard()
    -- Line: 50
    -- upvalues: useLocalization (val), React (val), InviteCardView (val), InviteTypes (val)
    local u2 = useLocalization({unavailable = "Feature.Chat.Label.Unavailable", join = "Common.VisitGame.Label.Play"})
    local useMemo = React.useMemo
    local v1 = {u2.unavailable}
    local v2 = useMemo(
        function() -- Line: 55; upvalues: React (upval), u2 (val)
            return {
                thumbnail = React.createBinding(""),
                title = React.createBinding(u2.unavailable),
                description = React.createBinding(""),
            }
        end,
        v1
    )

    return React.createElement(
        InviteCardView,
        {
            status = InviteTypes.InviteCardStatus.Unavailable,
            thumbnail = v2.thumbnail,
            title = v2.title,
            description = v2.description,
            joinText = u2.join,
        }
    )
end

return function(a1)
    -- Line: 71
    -- upvalues: parseExperienceInvite (val), React (val), UnavailableInviteCard (val), ConnectedInviteCard (val)
    local v1 = parseExperienceInvite(a1)

    if v1 == nil then
        return React.createElement(UnavailableInviteCard)
    end

    return React.createElement(
        ConnectedInviteCard,
        {
            universeId = v1.universeId,
            actorId = v1.actorId,
            shareLinkId = v1.shareLinkId,
            conversationId = a1.conversationId,
        }
    )
end