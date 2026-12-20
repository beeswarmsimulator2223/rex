-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Components.UserSearchTile.useSearchTileButtons
-- Decompile time: 10.43 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local Dash = require(Parent.Dash)
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local useStyle = UIBlox.Core.Style.useStyle

require(UserSearch.Common.LocalTypes)

local useRelationshipSelector = require(script.Parent.useRelationshipSelector)
local EventNames = require(UserSearch.Analytics.EventNames)
local RoactUtils = require(Parent.RoactUtils)
local useJoinUserInExperience = (require(Parent.SocialExperienceJoin)).useJoinUserInExperience
local Contexts = require(Parent.SocialLuaAnalytics).Analytics.Enums.Contexts
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local PresenceHelpers = require(UserSearch.Utils.PresenceHelpers)
local FocusNavigationEventNameEnum = (require(Parent.FocusNavigationUtils)).FocusNavigationEventNameEnum
local FFlagUserSearchAddFocusActionsSupport = require(Parent.SharedFlags).FFlagUserSearchAddFocusActionsSupport
local FFlagSocialPlayIarcRatingLogo = require(Parent.SharedFlags).FFlagSocialPlayIarcRatingLogo
local FFlagUserSearchJoinPassStorePresence = require(UserSearch.Flags.FFlagUserSearchJoinPassStorePresence)
local useIsUserBlocked = require(script.Parent.useIsUserBlocked)
local friendsStoreChallengeNetwork = require(UserSearch.Networking.friendsStoreChallengeNetwork)
local u87 = (require(Parent.DataHydration)).Friends.FriendsStore.get()
local Enums = (require(Parent.DataHydration)).Friends.Enums

return function(a1, a2)
    -- Line: 48
    -- upvalues: useDispatch (val), useRelationshipSelector (val), useStyle (val), useIsUserBlocked (val)
    -- upvalues: useJoinUserInExperience (val), Contexts (val), FFlagUserSearchJoinPassStorePresence (val), Images (val)
    -- upvalues: PresenceHelpers (val), FFlagSocialPlayIarcRatingLogo (val), FFlagUserSearchAddFocusActionsSupport (val)
    -- upvalues: FocusNavigationEventNameEnum (val), u87 (val), SetCurrentToastMessage (val), EventNames (val)
    -- upvalues: Dash (val), Enums (val), friendsStoreChallengeNetwork (val)
    -- types: a2: function?
    local v1, v2
    local u3 = useDispatch()
    local v3 = useRelationshipSelector(a1.userId)
    local v4 = useStyle()
    local v5 = useIsUserBlocked(a1.userId)
    local u26 = useJoinUserInExperience(
        a1.userId,
        {
            analyticProps = {context = Contexts.PlayerSearch, subpage = a1.subpage},
            presence = if not FFlagUserSearchJoinPassStorePresence then nil else a1.userPresence,
        }
    )
    local v6 = if not a1.shouldUseCompactTiles then
        Images["icons/actions/friends/friendAdd"]
    else
        Images["icons/common/plus_small"]
    local v7 = if not a1.shouldUseCompactTiles then
        Images["icons/actions/friends/friendpending"]
    else
        Images["icons/common/plus_small"]
    local v8 = Images["icons/common/play"]

    if v5 then
        return nil
    end

    if v3.status == Enum.FriendStatus.Friend
        and a1.shouldUseCompactTiles
        and PresenceHelpers.isUserInGame(a1.userPresence) then
        v1 = {}
        v2 = {isSecondary = false, icon = v8}
        v2.isDisabled = if not FFlagSocialPlayIarcRatingLogo then
            u26.isLoading
        else
            if not a1.onPlayActivated then u26.isLoading else false

        function v2.onActivated() -- Line: 87; upvalues: FFlagSocialPlayIarcRatingLogo (upval), a1 (val), u26 (val)
            if FFlagSocialPlayIarcRatingLogo and a1.onPlayActivated then
                a1.onPlayActivated()
                return
            end

            u26.joinExperience()
        end

        v2.imageColor = v4.Theme.ContextualPrimaryContent.Color
        v2.backgroundColor = v4.Theme.OnlineStatus.Color
        v2.focusEventName = if not FFlagUserSearchAddFocusActionsSupport then
            nil
        else
            if not a1.shouldAddFocusEventName then nil else FocusNavigationEventNameEnum.HoldToPlay
        v1[1] = v2

        return v1
    end

    if not v3.isMyself and v3.status ~= Enum.FriendStatus.Friend then
        if v3.status == Enum.FriendStatus.FriendRequestReceived then
            v1 = {}
            v2 = {isSecondary = false, isDisabled = false, icon = v6}
            v2.focusEventName = if not FFlagUserSearchAddFocusActionsSupport then
                nil
            else
                if not a1.shouldAddFocusEventName then
                    nil
                else
                    FocusNavigationEventNameEnum.HoldToAcceptFriendRequest

            function v2.onActivated()
                -- Line: 115
                -- upvalues: u87 (upval), a1 (val), u3 (val), SetCurrentToastMessage (upval), a2 (val)
                -- upvalues: EventNames (upval)
                ((u87.AcceptFriendRequest(a1.userId)):andThen(function()
                    -- Line: 118
                    -- upvalues: u3 (upval), SetCurrentToastMessage (upval)
                    u3(
                        SetCurrentToastMessage({toastMessage = "Feature.Friends.Action.FriendAdded"})
                    )
                end)):catch(function() -- Line: 123; upvalues: u3 (upval), SetCurrentToastMessage (upval)
                    u3(
                        SetCurrentToastMessage({toastMessage = "Feature.Toast.NetworkingError.SomethingIsWrong"})
                    )
                end)

                if a2 then
                    a2(EventNames.PlayerFriendAccept)
                end
            end

            v1[1] = v2

            return v1
        end

        if v3.status == Enum.FriendStatus.FriendRequestSent then
            return {{isSecondary = false, isDisabled = true, icon = v7, onActivated = Dash.noop()}}
        end

        if v3.status and v3.status ~= Enum.FriendStatus.NotFriend then
            return nil
        end

        v1 = {}
        v2 = {isSecondary = false, isDisabled = false, icon = v6}
        v2.focusEventName = if not FFlagUserSearchAddFocusActionsSupport then
            nil
        else
            if not a1.shouldAddFocusEventName then
                nil
            else
                FocusNavigationEventNameEnum.HoldToAddFriend

        function v2.onActivated()
            -- Line: 152
            -- upvalues: u87 (upval), a1 (val), Enums (upval), friendsStoreChallengeNetwork (upval), u3 (val)
            -- upvalues: SetCurrentToastMessage (upval), a2 (val), EventNames (upval)
            ((u87.RequestFriendship(a1.userId, Enums.FriendshipOriginSourceType.PlayerSearch, nil, friendsStoreChallengeNetwork)):andThen(function()
                -- Line: 160
                -- upvalues: u3 (upval), SetCurrentToastMessage (upval)
                u3(
                    SetCurrentToastMessage({toastMessage = "Feature.Friends.Action.FriendRequestSent"})
                )
            end)):catch(function() -- Line: 165; upvalues: u3 (upval), SetCurrentToastMessage (upval)
                u3(
                    SetCurrentToastMessage({toastMessage = "Feature.Toast.NetworkingError.SomethingIsWrong"})
                )
            end)

            if a2 then
                a2(EventNames.PlayerFriendRequest)
            end
        end

        v1[1] = v2

        return v1
    end

    return nil
end