-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Utils.friendingActions
-- Decompile time: 7.26 ms

local HttpService = game:GetService("HttpService")
local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local DataHydration = require(Parent.DataHydration)
local ProfileCTAStore = DataHydration.Profile.ProfileCTAStore
local friendsStoreChallengeNetwork = require(SocialTabsPage.Networking.friendsStoreChallengeNetwork)
local u23 = DataHydration.Friends.FriendsStore.get()
local FriendingErrorCodes = require(SocialTabsPage.Enums.FriendingErrorCodes)
local Images = (require(Parent.UIBlox)).App.ImageSet.Images
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local u39 = Images["icons/actions/friends/friendAdd"]

local function refreshCTA(a1) -- Line: 60; upvalues: ProfileCTAStore (val); types: a1: string
    ProfileCTAStore.get().getCTA(a1, true)
end

local function getErrorToastMessage(a1, a2, a3)
    -- Line: 65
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
    -- Line: 91
    -- upvalues: HttpService (val), getErrorToastMessage (val), SetCurrentToastMessage (val)
    -- types: a1: function, a2: table
    local defaultFriendingError = a2.defaultFriendingError

    if a3 ~= nil then
        local StatusCode = a3.StatusCode
        local success, err = pcall(function() -- Line: 96; upvalues: a3 (val), HttpService (upval)
            if a3.Body then
                return (HttpService:JSONDecode(a3.Body))
            end

            return nil
        end)
        defaultFriendingError = getErrorToastMessage(a2, StatusCode, if not success then nil else if not err then nil else if not err.errors then nil else if not err.errors[1] then nil else if not err.errors[1].code then nil else err.errors[1].code)
            or defaultFriendingError
    end

    a1(
        SetCurrentToastMessage({isLocalized = true, toastMessage = defaultFriendingError})
    )
end

return {
    executeAddFriend = function(a1)
        -- Line: 115
        -- upvalues: u23 (val), friendsStoreChallengeNetwork (val), ProfileCTAStore (val), SetCurrentToastMessage (val)
        -- upvalues: u39 (val), showErrorToast (val)
        -- types: a1: table
        return ((u23.RequestFriendship(a1.targetUserId, a1.friendshipOriginSourceType, nil, friendsStoreChallengeNetwork)):andThen(function()
            -- Line: 123
            -- upvalues: a1 (val), ProfileCTAStore (upval), SetCurrentToastMessage (upval), u39 (upval)
            local targetUserId = a1.targetUserId
            ProfileCTAStore.get().getCTA(targetUserId, true)

            a1.dispatch(
                SetCurrentToastMessage({
                    isLocalized = true,
                    toastMessage = a1.localized.friendRequestSent,
                    toastIcon = u39,
                })
            )
        end)):catch(function(a1_2) -- Line: 131; upvalues: showErrorToast (upval), a1 (val)
            showErrorToast(a1.dispatch, a1.localized, a1_2)
        end)
    end,
    executeAcceptFriendRequest = function(a1)
        -- Line: 136
        -- upvalues: u23 (val), ProfileCTAStore (val), SetCurrentToastMessage (val), u39 (val), showErrorToast (val)
        -- types: a1: table
        return ((u23.AcceptFriendRequest(a1.targetUserId)):andThen(function()
            -- Line: 139
            -- upvalues: a1 (val), ProfileCTAStore (upval), SetCurrentToastMessage (upval), u39 (upval)
            local targetUserId = a1.targetUserId
            ProfileCTAStore.get().getCTA(targetUserId, true)

            a1.dispatch(
                SetCurrentToastMessage({
                    isLocalized = true,
                    toastMessage = a1.localized.friendAdded,
                    toastIcon = u39,
                })
            )
        end)):catch(function(a1_2) -- Line: 147; upvalues: showErrorToast (upval), a1 (val)
            showErrorToast(a1.dispatch, a1.localized, a1_2)
        end)
    end,
}