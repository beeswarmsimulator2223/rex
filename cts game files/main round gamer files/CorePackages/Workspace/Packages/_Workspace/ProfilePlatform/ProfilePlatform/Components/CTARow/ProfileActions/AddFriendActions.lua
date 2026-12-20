-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.AddFriendActions
-- Decompile time: 14.87 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local HttpService = game:GetService("HttpService")
local Foundation = require(Parent.Foundation)
local UIBlox = require(Parent.UIBlox)
local Promise = require(Parent.Promise)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Images = UIBlox.App.ImageSet.Images
local ButtonVariant = Foundation.Enums.ButtonVariant
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local refreshProfilePlatformActionInfo = require(ProfilePlatform.Networking.refreshProfilePlatformActionInfo)
local refreshProfilePlatform = require(ProfilePlatform.Networking.refreshProfilePlatform)
local SeededPymk = require(ProfilePlatform.Networking.SeededPymk)
local Constants = require(ProfilePlatform.Common.Constants)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local friendsStoreChallengeNetwork = require(ProfilePlatform.Networking.friendsStoreChallengeNetwork)
local FFlagProfilePlatformSeededPymk = require(Parent.SharedFlags).FFlagProfilePlatformSeededPymk
local u78 = require(Parent.DataHydration).Friends.FriendsStore.get()
local USER_FRIENDING_ERRORS = Constants.USER_FRIENDING_ERRORS
local STATUS_CODES = Constants.STATUS_CODES

local function loadSeededPymkRow(a1)
    -- Line: 29
    -- upvalues: Enums (val), Promise (val), SeededPymk (val), AppPage (val)
    local profileSessionId = a1.profileWrapperContext.profileSessionId

    if a1.buttonSurface == Enums.ButtonSurface.Actions and profileSessionId ~= nil then
        (Promise.try(SeededPymk.fetchSeededPymkPage, profileSessionId, a1.profileId, AppPage.ProfilePlatform)):catch(function()
            -- Line: 36
        end)
    end
end

local function setErrorToast(a1, a2, a3)
    -- Line: 39
    -- upvalues: Enums (val), STATUS_CODES (val), USER_FRIENDING_ERRORS (val), HttpService (val)
    -- upvalues: SetCurrentToastMessage (val)
    -- types: a2: string
    local function getErrorToastMessage(a1_2, a2_2)
        -- Line: 40
        -- upvalues: a2 (val), Enums (upval), STATUS_CODES (upval), USER_FRIENDING_ERRORS (upval), a1 (val)
        local v1

        if a2 ~= Enums.ProfileActions.AddFriend
            and a2 ~= Enums.ProfileActions.AddFriendFromContacts then
            return nil
        end

        if a1_2 == STATUS_CODES.BAD_REQUEST then
            v1 = {}
            v1[USER_FRIENDING_ERRORS.INVALID_TARGET_USER_ERROR] = a1.localized.invalidTargetUserError
            v1[USER_FRIENDING_ERRORS.ALREADY_FRIEND_ERROR] = a1.localized.alreadyFriendError
            v1[USER_FRIENDING_ERRORS.MAX_FRIENDS_ERROR] = a1.localized.maxFriendsError
            v1[USER_FRIENDING_ERRORS.INVALID_NICKNAME_ERROR] = a1.localized.invalidNicknameError

            return v1[a2_2]
        end

        if a1_2 == STATUS_CODES.UNAUTHORIZED then
            v1 = {}
            v1[USER_FRIENDING_ERRORS.UNAUTHORIZED_ERROR] = a1.localized.unauthorizedError

            return v1[a2_2]
        end

        if a1_2 == STATUS_CODES.FORBIDDEN then
            v1 = {}
            v1[USER_FRIENDING_ERRORS.USER_BANNED_ERROR] = a1.localized.userBannedError
            v1[USER_FRIENDING_ERRORS.USER_BLOCKED_ERROR] = a1.localized.userBlockedError
            v1[USER_FRIENDING_ERRORS.USER_NOT_PASSED_CAPTCHA_ERROR] = a1.localized.userNotPassedCaptchaError

            return v1[a2_2]
        end

        if a1_2 ~= STATUS_CODES.TOO_MANY_REQUESTS then
            return nil
        end

        v1 = {}
        v1[USER_FRIENDING_ERRORS.TOO_MANY_REQUESTS_ERROR] = a1.localized.tooManyRequestsError

        return v1[a2_2]
    end

    if a3 == nil then
        a1.dispatch(
            SetCurrentToastMessage({isLocalized = true, toastMessage = a1.localized.defaultFriendingError})
        )
        return
    end

    local StatusCode = a3.StatusCode
    local v1 = if not a3.Body then nil else HttpService:JSONDecode(a3.Body)

    a1.dispatch(
        SetCurrentToastMessage({
            isLocalized = true,
            toastMessage = getErrorToastMessage(StatusCode, if not v1 then nil else if not v1.errors then nil else if not v1.errors[1] then nil else if not v1.errors[1].code then nil else v1.errors[1].code)
                or a1.localized.defaultFriendingError,
        })
    )
end

local v1 = {}

v1[Enums.ProfileActions.AddFriend] = function(a1)
    -- Line: 91
    -- upvalues: Enums (val), ButtonVariant (val), ProfileTypes (val), EventNames (val), SetCurrentToastMessage (val)
    -- upvalues: Images (val), u78 (val), friendsStoreChallengeNetwork (val), FFlagProfilePlatformSeededPymk (val)
    -- upvalues: loadSeededPymkRow (val), refreshProfilePlatformActionInfo (val), setErrorToast (val)
    local v1 = {
        text = a1.localized[Enums.ProfileActions.AddFriend],
        variant = ButtonVariant.Emphasis,
    }
    local v2 = {}

    v2[ProfileTypes.User] = function()
        -- Line: 96
        -- upvalues: a1 (val), EventNames (upval), Enums (upval), SetCurrentToastMessage (upval), Images (upval)
        -- upvalues: u78 (upval), friendsStoreChallengeNetwork (upval), FFlagProfilePlatformSeededPymk (upval)
        -- upvalues: loadSeededPymkRow (upval), refreshProfilePlatformActionInfo (upval), setErrorToast (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.CTAButtonAddFriend,
            {
                buttonSurface = a1.buttonSurface,
                absolutePosition = a1.profileWrapperContext.sourceInfo.homepageCarouselAbsolutePosition,
                isHomePageCarousel = a1.profileWrapperContext.sourceInfo.source
                    == Enums.Sources.HomepageFriendsCarousel,
                isRecommendation = a1.profileWrapperContext.sourceInfo.isRecommendation,
                source = a1.profileWrapperContext.sourceInfo.source,
                contextualInfoType = a1.profileWrapperContext.sourceInfo.contextualInfoType,
                recommendationContextType = a1.profileWrapperContext.sourceInfo.recommendationContextType,
                recommendationRank = a1.profileWrapperContext.sourceInfo.recommendationRank,
                recommendationSessionId = a1.profileWrapperContext.sourceInfo.recommendationSessionId,
            }
        )

        a1.dispatch(
            SetCurrentToastMessage({
                isLocalized = true,
                toastMessage = a1.localized.friendRequestSentToast,
                toastIcon = Images["icons/actions/friends/friendAdd"],
            })
        )

        return ((u78.RequestFriendship(a1.profileId, a1.profileWrapperContext.sourceInfo.friendshipOriginSourceType, nil, friendsStoreChallengeNetwork)):andThen(function()
            -- Line: 122
            -- upvalues: FFlagProfilePlatformSeededPymk (upval), loadSeededPymkRow (upval), a1 (upval)
            -- upvalues: refreshProfilePlatformActionInfo (upval)
            if FFlagProfilePlatformSeededPymk then
                loadSeededPymkRow(a1)
            end

            return a1.dispatch(refreshProfilePlatformActionInfo(a1.profileId, a1.actionsComponentRequest))
        end)):catch(function(a1_2) -- Line: 130; upvalues: setErrorToast (upval), a1 (upval), Enums (upval)
            setErrorToast(a1, Enums.ProfileActions.AddFriend, a1_2)
        end)
    end

    v1.onActivated = v2

    return v1
end

v1[Enums.ProfileActions.AddFriendFromContacts] = function(a1)
    -- Line: 138
    -- upvalues: ButtonVariant (val), Enums (val), ProfileTypes (val), SetCurrentToastMessage (val), Images (val)
    -- upvalues: u78 (val), friendsStoreChallengeNetwork (val), refreshProfilePlatform (val), setErrorToast (val)
    local v1 = {
        variant = ButtonVariant.Emphasis,
        text = a1.localized[Enums.ProfileActions.AddFriendFromContacts],
    }
    local v2 = {}

    v2[ProfileTypes.Contact] = function()
        -- Line: 143
        -- upvalues: a1 (val), SetCurrentToastMessage (upval), Images (upval), u78 (upval)
        -- upvalues: friendsStoreChallengeNetwork (upval), refreshProfilePlatform (upval), Enums (upval)
        -- upvalues: setErrorToast (upval)
        a1.dispatch(
            SetCurrentToastMessage({
                isLocalized = true,
                toastMessage = a1.localized.friendRequestSentToast,
                toastIcon = Images["icons/actions/friends/friendAdd"],
            })
        )
        return ((u78.RequestFriendship(
            a1.profileId,
            nil,
            {isContact = true},
            friendsStoreChallengeNetwork
        )):andThen(function() -- Line: 156; upvalues: a1 (upval), refreshProfilePlatform (upval), Enums (upval)
            return a1.dispatch(
                refreshProfilePlatform({
                    profileType = a1.profileType,
                    profileId = a1.profileId,
                    components = {
                        Enums.Components.ContactProfileHeader,
                        Enums.Components.Actions,
                        Enums.Components.ContactDescription,
                    },
                })
            )
        end)):catch(function(a1_2) -- Line: 167; upvalues: setErrorToast (upval), a1 (upval), Enums (upval)
            setErrorToast(a1, Enums.ProfileActions.AddFriendFromContacts, a1_2)
        end)
    end

    v1.onActivated = v2

    return v1
end

v1[Enums.ProfileActions.AddFriendFromContactsSent] = function(a1)
    -- Line: 175
    -- upvalues: ButtonVariant (val), Enums (val), ProfileTypes (val)
    local v1 = {
        isDisabled = true,
        variant = ButtonVariant.Subtle,
        text = a1.localized[Enums.ProfileActions.AddFriendFromContactsSent],
    }
    local v2 = {}

    v2[ProfileTypes.Contact] = function() -- Line: 180
    end

    v1.onActivated = v2

    return v1
end

v1[Enums.ProfileActions.CannotAddFriend] = function(a1) -- Line: 186; upvalues: Enums (val), ProfileTypes (val)
    local v1 = {isDisabled = true, text = a1.localized[Enums.ProfileActions.CannotAddFriend]}
    local v2 = {}

    v2[ProfileTypes.User] = function() -- Line: 190
    end

    v1.onActivated = v2

    return v1
end

return v1