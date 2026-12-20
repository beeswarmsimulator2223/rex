-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.IgnoreFriendRequestAction
-- Decompile time: 3.57 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Images = require(Parent.UIBlox).App.ImageSet.Images
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local refreshProfilePlatformActionInfo = require(ProfilePlatform.Networking.refreshProfilePlatformActionInfo)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local u41 = (require(Parent.DataHydration)).Friends.FriendsStore.get()
local v1 = {}

v1[Enums.ProfileActions.IgnoreFriendRequest] = function(a1)
    -- Line: 17
    -- upvalues: Enums (val), ProfileTypes (val), EventNames (val), u41 (val), SetCurrentToastMessage (val)
    -- upvalues: Images (val), refreshProfilePlatformActionInfo (val)
    local v1 = {text = a1.localized[Enums.ProfileActions.IgnoreFriendRequest]}
    local v2 = {}

    v2[ProfileTypes.User] = function()
        -- Line: 21
        -- upvalues: a1 (val), EventNames (upval), u41 (upval), SetCurrentToastMessage (upval), Images (upval)
        -- upvalues: refreshProfilePlatformActionInfo (upval)
        a1.analytics.fireAnalyticsEvent(
            EventNames.ContextualMenuButtonIgnoreFriendRequest,
            {buttonSurface = a1.buttonSurface}
        )
        return (u41.DeclineFriendRequest(a1.profileId)):andThen(function()
            -- Line: 26
            -- upvalues: a1 (upval), SetCurrentToastMessage (upval), Images (upval)
            -- upvalues: refreshProfilePlatformActionInfo (upval)
            a1.dispatch(
                SetCurrentToastMessage({
                    isLocalized = true,
                    toastMessage = a1.localized.friendRequestIgnoredToast,
                    toastIcon = Images["icons/actions/reject"],
                })
            )
            return a1.dispatch(refreshProfilePlatformActionInfo(a1.profileId, a1.actionsComponentRequest))
        end)
    end

    v1.onActivated = v2

    return v1
end

return v1