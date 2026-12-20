-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Hooks.useFriendingHandlers
-- Decompile time: 4.21 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local Localization = require(Parent.Localization)
local DataHydration = require(Parent.DataHydration)
local Enums = require(UserList.Common.Enums)
local TextKeys = require(UserList.Common.TextKeys)
local friendingActions = require(UserList.Cta.friendingActions)
local friendsStoreChallengeNetwork = require(UserList.Networking.friendsStoreChallengeNetwork)
local Requests = DataHydration.Friends.Requests
local FriendsStore = DataHydration.Friends.FriendsStore
local ButtonTypes = Enums.ButtonTypes
local useLocalization = Localization.Hooks.useLocalization

return function(a1)
    -- Line: 37
    -- upvalues: useLocalization (val), TextKeys (val), React (val), friendingActions (val), ButtonTypes (val)
    -- upvalues: Requests (val), friendsStoreChallengeNetwork (val), FriendsStore (val)
    -- types: a1: table
    local u29 = useLocalization({
        friendRequestSent = TextKeys.FriendRequestSent,
        friendAdded = TextKeys.FriendAdded,
        invalidTargetUserError = TextKeys.InvalidTargetUserError,
        alreadyFriendError = TextKeys.AlreadyFriendError,
        maxFriendsError = TextKeys.MaxFriendsError,
        invalidNicknameError = TextKeys.InvalidNicknameError,
        unauthorizedError = TextKeys.UnauthorizedError,
        userBannedError = TextKeys.UserBannedError,
        userBlockedError = TextKeys.UserBlockedError,
        userNotPassedCaptchaError = TextKeys.UserNotPassedCaptchaError,
        tooManyRequestsError = TextKeys.TooManyRequestsError,
        defaultFriendingError = TextKeys.DefaultFriendingError,
        acceptOrDeclineError = TextKeys.SomethingIsWrong,
    })
    local showToast = a1.showToast
    local friendshipOriginSourceType = a1.friendshipOriginSourceType

    return React.useMemo(
        function()
            -- Line: 56
            -- upvalues: showToast (val), friendingActions (upval), u29 (val), ButtonTypes (upval), Requests (upval)
            -- upvalues: friendshipOriginSourceType (val), friendsStoreChallengeNetwork (upval), FriendsStore (upval)
            local function handleResult(a1, a2, a3, a4)
                -- Line: 57
                -- upvalues: showToast (upval), friendingActions (upval), u29 (upval)
                -- types: a2: string?, a3: string, a4: function?
                return a1:andThen(
                    function() -- Line: 63; upvalues: a2 (val), showToast (upval), a4 (val)
                        if a2 then
                            showToast(a2, false)
                        end

                        if a4 then
                            a4()
                        end
                    end,
                    function(a1)
                        -- Line: 70
                        -- upvalues: friendingActions (upval), u29 (upval), a3 (val), showToast (upval)
                        local v1 = if type(a1) ~= "table" then {} else a1
                        local v2 = friendingActions.getErrorToastMessage(u29, v1.statusCode, v1.firstErrorCode)
                            or a3

                        showToast(v2, true)
                    end
                )
            end

            local v1 = {}

            v1[ButtonTypes.Add] = function(a1, a2)
                -- Line: 82
                -- upvalues: Requests (upval), friendshipOriginSourceType (upval), friendsStoreChallengeNetwork (upval)
                -- upvalues: handleResult (val), u29 (upval)
                -- types: a1: string, a2: function?
                return handleResult(Requests.RequestFriendshipFromUserId(a1, friendshipOriginSourceType, friendsStoreChallengeNetwork), u29.friendRequestSent, u29.defaultFriendingError, a2)
            end

            v1[ButtonTypes.Accept] = function(a1, a2)
                -- Line: 90
                -- upvalues: FriendsStore (upval), handleResult (val), u29 (upval)
                -- types: a1: string, a2: function?
                return handleResult(FriendsStore.get().AcceptFriendRequest(a1), u29.friendAdded, u29.acceptOrDeclineError, a2)
            end

            v1[ButtonTypes.Dismiss] = function(a1, a2)
                -- Line: 94
                -- upvalues: FriendsStore (upval), handleResult (val), u29 (upval)
                -- types: a1: string, a2: function?
                return handleResult(FriendsStore.get().DeclineFriendRequest(a1), nil, u29.acceptOrDeclineError, a2)
            end

            return v1
        end,
        {u29, showToast, friendshipOriginSourceType}
    )
end