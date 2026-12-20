-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.PartyQuickStartContainer
-- Decompile time: 6.31 ms

local HttpService = game:GetService("HttpService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext)
local EventNames = require(AppChat.Analytics.EventNames)
local useAnalytics = require(AppChat.Analytics.useAnalytics)
local useChatPlacementContext = ChatPlacementContext.useChatPlacementContext
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local UIBlox = require(Parent.UIBlox)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigation = require(Parent.Navigation).useNavigation
local Images = UIBlox.App.ImageSet.Images
local IconName = Foundation.Enums.IconName
local DomLocators = require(AppChat.Utils.DomLocators)
local CustomConversationListEntry = require(script.Parent.CustomConversationListEntry)
local CustomConversationListRow = require(script.Parent.CustomConversationListRow.CustomConversationListRow)
local FFlagAppChatUseFoundationCustomConversationListRow = require(AppChat.Flags.FFlagAppChatUseFoundationCustomConversationListRow)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local EnumScreens = require(AppChat.EnumScreens)
local u80 = if not (0 < game.PlaceId) then nil else tostring(game.PlaceId)
local u88 = if not (0 < game.GameId) then nil else tostring(game.GameId)

function PartyQuickStartContainer(a1)
    -- Line: 35
    -- upvalues: useAnalytics (val), useChatPlacementContext (val), useNavigation (val), useLocalization (val)
    -- upvalues: React (val), HttpService (val), EventNames (val), u80 (val), u88 (val), EnumScreens (val)
    -- upvalues: FFlagDebugAppChatEnableDomLocators (val), DomLocators (val)
    -- upvalues: FFlagAppChatUseFoundationCustomConversationListRow (val), CustomConversationListRow (val)
    -- upvalues: IconName (val), CustomConversationListEntry (val), Images (val)
    -- types: a1: table
    local u2 = useAnalytics()
    local u4 = useChatPlacementContext()
    local u6 = useNavigation()
    local v1 = useLocalization({
        titleText = "Feature.Squads.Label.StartParty",
        subTitleText = "Feature.Squads.Label.JoinExperiencesTogether",
    })
    local useCallback = React.useCallback
    local v2 = {u2, u6, u4.chatPlacement}
    local v3 = useCallback(
        function()
            -- Line: 44
            -- upvalues: HttpService (upval), u2 (val), EventNames (upval), u4 (val), u80 (upval), u88 (upval), u6 (val)
            -- upvalues: EnumScreens (upval)
            local v1 = HttpService:GenerateGUID(false)
            u2.fireAnalyticsEvent(
                EventNames.ChatLandingPartyQuickStartButtonClicked,
                {
                    clickLocation = u4.chatPlacement,
                    partyAttemptId = v1,
                    placeId = u80,
                    universeId = u88,
                }
            )

            u6.navigate(
                EnumScreens.QuickStartSquadInviteFriends,
                {partyAttemptId = v1}
            )
        end,
        v2
    )
    local startParty = if not FFlagDebugAppChatEnableDomLocators then
        nil
    else
        DomLocators.chatLandingConversationListHeader("startParty")

    if FFlagAppChatUseFoundationCustomConversationListRow then
        return React.createElement(
            CustomConversationListRow,
            {
                entryHeight = a1.entryHeight,
                entryIcon = IconName.PersonPlay,
                onActivated = v3,
                titleText = v1.titleText,
                subTitleText = v1.subTitleText,
                testId = startParty,
            }
        )
    end

    return React.createElement(
        CustomConversationListEntry,
        {
            entryHeight = a1.entryHeight,
            entryIcon = Images["icons/actions/friends/friendsplaying"],
            onActivated = v3,
            titleText = v1.titleText,
            subTitleText = v1.subTitleText,
            testId = startParty,
        }
    )
end

return PartyQuickStartContainer