-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.SelectChatMembers.SelectChatMembersContainer
-- Decompile time: 7.49 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local Constants = require(AppChat.Constants)
require(AppChat.Models.ConversationChannels)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local View = (require(Parent.Foundation)).View
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigation = require(Parent.Navigation).useNavigation
local useAppChatIsWideMode = require(AppChat.Hooks.useAppChatIsWideMode)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local isUserInConversation = require(script.Parent.Utils.isUserInConversation)
local searchFilterPredicate = require(script.Parent.Utils.searchFilterPredicate)
local sortComparator = require(script.Parent.Utils.sortComparator)
local useFetchPaginatedFriendIds = require(script.Parent.useFetchPaginatedFriendIds)
local SelectChatMembers = require(script.Parent.SelectChatMembers)
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local FFlagFixPaginatedChatMembersCutoff = require(AppChat.Flags.FFlagFixPaginatedChatMembersCutoff)
local GetSelectedUsersStore = require(AppChat.Stores.GetSelectedUsersStore)
local u86 = {
    minSelections = 1,
    canOnlyCreateOneToOneChat = false,
    isDebugEnabled = false,
    maxSelections = Constants.MIN_PARTICIPANT_COUNT,
    maxConversationSize = Constants.MAX_PARTICIPANT_COUNT,
    filterPredicate = searchFilterPredicate,
    sortComparator = sortComparator,
}
u86.conversation = {participants = {}}

function u86.navigateToToast(a1) -- Line: 64
end

function u86.selectedUsersChanged(a1, a2) -- Line: 65
end

function SelectChatMembersContainer(a1)
    -- Line: 70
    -- upvalues: Cryo (val), u86 (val), GetSelectedUsersStore (val), FFlagFixPaginatedChatMembersCutoff (val)
    -- upvalues: useNavigation (val), React (val), Signals (val), useLocalization (val), GetFFlagIsSquadEnabled (val)
    -- upvalues: Constants (val), useFetchPaginatedFriendIds (val), isUserInConversation (val), useIsInExperience (val)
    -- upvalues: useAppChatIsWideMode (val), View (val), SelectChatMembers (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u86, a1)
    local u9 = GetSelectedUsersStore(false)
    local v1 = nil

    if FFlagFixPaginatedChatMembersCutoff then
        v1 = useNavigation().getScreenProps("topBarHeight", 0)
    end

    local useEffect = React.useEffect
    local v2 = {u6.maxSelections}

    useEffect(
        function() -- Line: 80; upvalues: u9 (val), u6 (val)
            u9.setMaxSize(u6.maxSelections)
            return function() -- Line: 82; upvalues: u9 (upval)
                u9.clearStore()
            end
        end,
        v2
    )

    local useEffect_2 = React.useEffect
    v2 = {u6.minSelections}

    useEffect_2(
        function() -- Line: 87; upvalues: Signals (upval), u9 (val), Cryo (upval), u6 (val)
            local u3 = Signals.createEffect(function(a1) -- Line: 88; upvalues: u9 (upval), Cryo (upval), u6 (upval)
                local v1 = u9.getSelectedUserIdsArray()(a1)
                local v2 = Cryo.List.map(
                    v1,
                    function(a1) -- Line: 93
                        return {id = a1}
                    end
                )

                u6.selectedUsersChanged(v2, u6.minSelections)
            end)
            return function() -- Line: 99; upvalues: u3 (val)
                u3()
            end
        end,
        v2
    )

    local u57 = useLocalization({
        searchFriendsText = "Feature.Chat.Label.SearchFriends",
        networkErrorText = "Feature.Chat.Response.NetworkError",
        systemButtonText = u6.systemButtonText,
        pageHeaderText = u6.pageHeaderText,
        tooManyFriendsText = {
            if not GetFFlagIsSquadEnabled() then
                "Feature.Chat.Message.AddFriendsLimit"
            else
                "Feature.Chat.Message.AddFriendsPartyLimit",
            friendNum = Constants.MAX_PARTICIPANT_COUNT,
            connectionsNum = Constants.MAX_PARTICIPANT_COUNT,
        },
        tooManyFriendsTextSingular = if not GetFFlagIsSquadEnabled() then
            "Feature.Chat.Message.GroupFriendLimitSingular"
        else
            "Feature.Chat.Message.AddFriendsPartyLimitSingular",
    })
    local useCallback = React.useCallback
    local v3 = {u6.canOnlyCreateOneToOneChat, u6.navigateToToast, u57}
    local u67 = useCallback(
        function() -- Line: 122; upvalues: u6 (val), u57 (val)
            u6.navigateToToast({
                toastProps = {
                    toastContent = {
                        toastTitle = if not u6.canOnlyCreateOneToOneChat then
                            u57.tooManyFriendsText
                        else
                            u57.tooManyFriendsTextSingular,
                    },
                },
            })
        end,
        v3
    )
    local v4 = {u67}

    React.useEffect(
        function() -- Line: 128; upvalues: u9 (val), u67 (val)
            local u3 = u9.onMaxSizeExceeded(u67)
            return function() -- Line: 130; upvalues: u3 (val)
                u3()
            end
        end,
        v4
    )

    local u77, u78, u79 = useFetchPaginatedFriendIds()

    return React.createElement(
        View,
        {
            Size = UDim2.new(1, 0, 1, if not not useAppChatIsWideMode((useIsInExperience())) then -(if not FFlagFixPaginatedChatMembersCutoff then 56 else v1) else 0),
        },
        {
            SelectMembers = React.createElement(
                SelectChatMembers,
                {
                    friendIds = React.useMemo(
                        function()
                            -- Line: 137
                            -- upvalues: Cryo (upval), u77 (val), isUserInConversation (upval), u6 (val)
                            return Cryo.List.filter(
                                u77,
                                function(a1) -- Line: 138; upvalues: isUserInConversation (upval), u6 (upval)
                                    return not isUserInConversation(a1, u6.conversation)
                                end
                            )
                        end,
                        {u77, u6.conversation}
                    ),
                    fetchMoreFriends = React.useCallback(
                        function() -- Line: 143; upvalues: u78 (val), u79 (val)
                            if u78 and not u79 then
                                u78()
                            end
                        end,
                        {u78, u79}
                    ),
                    searchFriendsText = u57.searchFriendsText,
                    shouldShowSelectChatMembersBar = not u6.canOnlyCreateOneToOneChat,
                    conversation = u6.conversation,
                    isDebugEnabled = u6.isDebugEnabled,
                }
            ),
        }
    )
end

return React.memo(SelectChatMembersContainer)