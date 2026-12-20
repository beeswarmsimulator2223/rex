-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Cta.friendingActions
-- Decompile time: 5.13 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local DataHydration = require(Parent.DataHydration)
local ProfileCTAStore = DataHydration.Profile.ProfileCTAStore
local Requests = DataHydration.Friends.Requests
local FriendsStore = DataHydration.Friends.FriendsStore
local friendsStoreChallengeNetwork = require(UserList.Networking.friendsStoreChallengeNetwork)
local Images = (require(Parent.UIBlox)).App.ImageSet.Images
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local FriendingErrorCodes = require(script.Parent.FriendingErrorCodes)
local u35 = Images["icons/actions/friends/friendAdd"]

local function getErrorToastMessage(a1, a2, a3)
    -- Line: 67
    -- upvalues: FriendingErrorCodes (val)
    -- types: a1: table, a2: number?, a3: number?
    local v1

    if a2 == 400 then
        v1 = {}
        v1[FriendingErrorCodes.INVALID_TARGET_USER] = a1.invalidTargetUserError
        v1[FriendingErrorCodes.ALREADY_FRIEND] = a1.alreadyFriendError
        v1[FriendingErrorCodes.MAX_FRIENDS] = a1.maxFriendsError
        v1[FriendingErrorCodes.INVALID_NICKNAME] = a1.invalidNicknameError

        return v1[a3]
    end

    if a2 == 401 then
        v1 = {}
        v1[FriendingErrorCodes.UNAUTHORIZED] = a1.unauthorizedError

        return v1[a3]
    end

    if a2 == 403 then
        v1 = {}
        v1[FriendingErrorCodes.USER_BANNED] = a1.userBannedError
        v1[FriendingErrorCodes.USER_BLOCKED] = a1.userBlockedError
        v1[FriendingErrorCodes.USER_NOT_PASSED_CAPTCHA] = a1.userNotPassedCaptchaError

        return v1[a3]
    end

    if a2 ~= 429 then
        return nil
    end

    v1 = {}
    v1[FriendingErrorCodes.TOO_MANY_REQUESTS] = a1.tooManyRequestsError

    return v1[a3]
end

local function showErrorToast(a1, a2, a3)
    -- Line: 93
    -- upvalues: getErrorToastMessage (val), SetCurrentToastMessage (val)
    -- types: a1: function, a2: table
    a1(
        SetCurrentToastMessage({
            isLocalized = true,
            toastMessage = getErrorToastMessage(a2, if type(a3) ~= "table" then nil else a3.statusCode, if type(a3) ~= "table" then nil else a3.firstErrorCode)
                or a2.defaultFriendingError,
        })
    )
end

return {
    FRIEND_ADD_ICON = u35,
    refreshCTA = function(a1) -- Line: 62; upvalues: ProfileCTAStore (val); types: a1: string
        ProfileCTAStore.get().getCTA(a1, true)
    end,
    getErrorToastMessage = getErrorToastMessage,
    executeAddFriend = function(a1)
        -- Line: 104
        -- upvalues: Requests (val), friendsStoreChallengeNetwork (val), ProfileCTAStore (val)
        -- upvalues: SetCurrentToastMessage (val), u35 (val), showErrorToast (val)
        -- types: a1: table
        return ((Requests.RequestFriendshipFromUserId(a1.targetUserId, a1.friendshipOriginSourceType, friendsStoreChallengeNetwork)):andThen(function()
            -- Line: 110
            -- upvalues: a1 (val), ProfileCTAStore (upval), SetCurrentToastMessage (upval), u35 (upval)
            local targetUserId = a1.targetUserId
            ProfileCTAStore.get().getCTA(targetUserId, true)

            a1.dispatch(
                SetCurrentToastMessage({
                    isLocalized = true,
                    toastMessage = a1.localized.friendRequestSent,
                    toastIcon = u35,
                })
            )
        end)):catch(function(a1_2) -- Line: 118; upvalues: showErrorToast (upval), a1 (val)
            showErrorToast(a1.dispatch, a1.localized, a1_2)
        end)
    end,
    executeAcceptFriendRequest = function(a1)
        -- Line: 123
        -- upvalues: FriendsStore (val), ProfileCTAStore (val), SetCurrentToastMessage (val), u35 (val)
        -- upvalues: showErrorToast (val)
        -- types: a1: table
        return (((FriendsStore.get()).AcceptFriendRequest(a1.targetUserId)):andThen(function()
            -- Line: 126
            -- upvalues: a1 (val), ProfileCTAStore (upval), SetCurrentToastMessage (upval), u35 (upval)
            local targetUserId = a1.targetUserId
            ProfileCTAStore.get().getCTA(targetUserId, true)

            a1.dispatch(
                SetCurrentToastMessage({
                    isLocalized = true,
                    toastMessage = a1.localized.friendAdded,
                    toastIcon = u35,
                })
            )
        end)):catch(function(a1_2) -- Line: 134; upvalues: showErrorToast (upval), a1 (val)
            showErrorToast(a1.dispatch, a1.localized, a1_2)
        end)
    end,
    executeDeclineFriendRequest = function(a1)
        -- Line: 139
        -- upvalues: FriendsStore (val), ProfileCTAStore (val), showErrorToast (val)
        -- types: a1: table
        return (((FriendsStore.get()).DeclineFriendRequest(a1.targetUserId)):andThen(function()
            -- Line: 142
            -- upvalues: a1 (val), ProfileCTAStore (upval)
            local targetUserId = a1.targetUserId
            ProfileCTAStore.get().getCTA(targetUserId, true)
        end)):catch(function(a1_2) -- Line: 145; upvalues: showErrorToast (upval), a1 (val)
            showErrorToast(a1.dispatch, a1.localized, a1_2)
        end)
    end,
}