-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Navigation.ProfilePlatformNavigator
-- Decompile time: 26.63 ms

local v1
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Enums = require(ProfilePlatform.Common.Enums)
local SetAlias = require(Parent.SetAlias)
local ProfileContextualMenu = require(ProfilePlatform.Components.ProfileContextualMenu)
local EditProfileLanding = require(Parent.EditProfile.EditProfileLanding)
local EditDisplayNameErrorModal = require(Parent.EditProfile.EditDisplayNameErrorModal)
local UsernameInsufficientFundsModal = require(Parent.EditProfile.UsernameInsufficientFundsModal)
local Enums_2 = require(Parent.EditProfile.Enums)
local ProfilePlatformViewAdaptor = require(ProfilePlatform.Components.ProfilePlatformViewAdaptor)
local SetAliasModal = SetAlias.SetAliasModal
local EditProfileScreenViewAdapter = require(Parent.EditProfile.EditProfileScreenViewAdapter)
local EditProfileToastScreen = require(Parent.EditProfile.EditProfileToastScreen)
local EditProfileBackgroundContainer = require(ProfilePlatform.Components.EditProfileBackgroundContainer)
local CommunityVerificationModal = require(ProfilePlatform.Components.CommunityVerificationModal)
local FFlagEnableGroupHeader = require(Parent.SharedFlags).FFlagEnableGroupHeader
local CommunityVerificationModalRoute = if not FFlagEnableGroupHeader then
    nil
else
    require(ProfilePlatform.Components.CommunityVerificationModal.CommunityVerificationModalRoute)
local InspectAvatarSheetContainer = require(ProfilePlatform.Components.InspectAvatar.InspectAvatarSheetContainer)
local PurchaseConfirmationModal = require(ProfilePlatform.Components.InspectAvatar.PurchaseConfirmationModal)
local InsufficientRobuxDialog = require(ProfilePlatform.Components.InspectAvatar.InsufficientRobuxDialog)
local MomentsGridPage = require(ProfilePlatform.Components.Moments.MomentsGridPage)
local MomentsFeedPage = require(ProfilePlatform.Components.Moments.MomentsFeedPage)
local FFlagSocialEnableProfileInspectAndBuy = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuy
local FFlagProfilePlatformEnableMoments = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableMoments)
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local FFlagEditProfileBackgroundEnabled = require(Parent.SharedFlags).FFlagEditProfileBackgroundEnabled
local FFlagEnableCommunityVerificationModal = require(ProfilePlatform.Flags.FFlagEnableCommunityVerificationModal)
local FFlagEditProfileImageV2Enabled = require(Parent.SharedFlags).FFlagEditProfileImageV2Enabled
local FFlagAXEnableProfileTab = require(Parent.SharedFlags).FFlagAXEnableProfileTab
local FFlagAXHideBottomNavForEditProfileImage = require(Parent.SharedFlags).FFlagAXHideBottomNavForEditProfileImage
local FFlagEnableBottomNavOnMarketplace = require(Parent.SharedFlags).FFlagEnableBottomNavOnMarketplace
local FFlagAXSaveManagerOutsideAX = require(Parent.SharedFlags).FFlagAXSaveManagerOutsideAX
local u133 = {overlayEnabled = true, overlayTransparency = 0.5, absorbInput = true}
local u134 = {overlayEnabled = false, absorbInput = true, renderUnderlyingPage = true}

local function makeFullBleedNavigationOptions(a1, a2)
    -- Line: 61
    -- upvalues: u134 (val)
    -- types: a1: table, a2: table?
    local u3 = a2

    if not u3 then
        u3 = u134
    end

    return function(a1_2) -- Line: 66; upvalues: u3 (val), a1 (val)
        if a1_2.navigation.getParam("fullBleed") then
            return u3
        end

        return a1
    end
end

local function LazyEditProfileImageContainer(a1) -- Line: 76; upvalues: ProfilePlatform (val), React (val)
    return React.createElement(require(ProfilePlatform.Components.EditProfileImage.EditProfileImageContainer), a1)
end

local v2 = {}
local v3 = {[Enums.Screens.ProfileMain] = ProfilePlatformViewAdaptor}
local v4 = {}
local EditProfilePage = Enums.Screens.EditProfilePage
local v5 = {screen = EditProfileLanding}

if not FFlagAXEnableProfileTab then
    v1 = u133
else
    local u148 = u134

    function v1(a1) -- Line: 66; upvalues: u148 (val), u133 (val)
        if a1.navigation.getParam("fullBleed") then
            return u148
        end

        return u133
    end
end

v5.navigationOptions = v1
v4[EditProfilePage] = v5
local v6 = {
    [Enums.Screens.EditDisplayNameErrorModal] = {screen = EditDisplayNameErrorModal, navigationOptions = u133},
}
v5 = {
    [Enums.Screens.UsernameInsufficientFundsModal] = {screen = UsernameInsufficientFundsModal, navigationOptions = u133},
}
v1 = {[Enums.Screens.SetAliasModal] = {screen = SetAliasModal, navigationOptions = u133}}
local v7 = {}
local v8 = {
    screen = ProfileContextualMenu,
    navigationOptions = {overlayEnabled = true, overlayTransparency = 1, absorbInput = false},
}
v7[Enums.Screens.ContextualMenu] = v8
v2[1] = v3
v2[2] = v4
v2[3] = v6
v2[4] = v5
v2[5] = v1
v2[6] = v7

if FFlagEnableCommunityVerificationModal then
    v6 = {}
    local CommunityVerificationModal_2 = Enums.Screens.CommunityVerificationModal
    v6[CommunityVerificationModal_2] = {
        screen = if not FFlagEnableGroupHeader then CommunityVerificationModal else CommunityVerificationModalRoute,
        navigationOptions = u133,
    }

    table.insert(v2, v6)
end

if FFlagEditProfileBackgroundEnabled then
    table.insert(
        v2,
        {
            [Enums.Screens.EditProfileBackground] = {
                screen = EditProfileBackgroundContainer,
                navigationOptions = {overlayEnabled = false, absorbInput = true, renderUnderlyingPage = true},
            },
        }
    )
end

v6 = {}
local EditProfileSubScreen = Enums_2.Screens.EditProfileSubScreen
v1 = {screen = EditProfileScreenViewAdapter}

if not FFlagAXEnableProfileTab then
    v7 = {overlayEnabled = true, overlayTransparency = 0.5, absorbInput = false}
else
    local u242 = {overlayEnabled = true, overlayTransparency = 0.5, absorbInput = false}
    local u247 = u134

    function v7(a1) -- Line: 66; upvalues: u247 (val), u242 (val)
        if a1.navigation.getParam("fullBleed") then
            return u247
        end

        return u242
    end
end

v1.navigationOptions = v7
v6[EditProfileSubScreen] = v1

table.insert(v2, v6)

v6 = {
    [Enums_2.Screens.EditProfileToast] = {
        screen = EditProfileToastScreen,
        navigationOptions = {overlayEnabled = true, overlayTransparency = 1, absorbInput = false},
    },
}
table.insert(v2, v6)

if FFlagEditProfileImageV2Enabled then
    local v9
    local u291 = {
        overlayEnabled = true,
        overlayTransparency = 1,
        absorbInput = true,
        tabBarVisible = if not FFlagAXHideBottomNavForEditProfileImage then
            nil
        else
            if not FFlagEnableBottomNavOnMarketplace then nil else false,
    }
    v6 = {overlayEnabled = false, absorbInput = true, renderUnderlyingPage = true, tabBarVisible = v3}
    v7 = {}
    local EditProfileImageProfilePlatform = Enums_2.Screens.EditProfileImageProfilePlatform
    v8 = {
        screen = LazyEditProfileImageContainer,
        params = if not FFlagAXSaveManagerOutsideAX then nil else {runAvatarSaveManager = true},
    }

    if not FFlagAXEnableProfileTab then
        v9 = u291
    else
        local u327 = v6 or u134

        function v9(a1) -- Line: 66; upvalues: u327 (val), u291 (val)
            if a1.navigation.getParam("fullBleed") then
                return u327
            end

            return u291
        end
    end

    v8.navigationOptions = v9
    v7[EditProfileImageProfilePlatform] = v8

    table.insert(v2, v7)
end

if FFlagSocialEnableProfileInspectAndBuy then
    table.insert(
        v2,
        {
            [Enums.Screens.InspectAvatarSheet] = {
                screen = InspectAvatarSheetContainer,
                navigationOptions = {overlayEnabled = true, overlayTransparency = 1, absorbInput = true},
            },
        }
    )

    table.insert(
        v2,
        {
            [Enums.Screens.PurchaseConfirmationModal] = {screen = PurchaseConfirmationModal, navigationOptions = u133},
        }
    )

    table.insert(
        v2,
        {
            [Enums.Screens.InsufficientRobuxDialog] = {screen = InsufficientRobuxDialog, navigationOptions = u133},
        }
    )
end

if FFlagProfilePlatformEnableMoments then
    table.insert(
        v2,
        {
            [Enums.Screens.MomentsAll] = {
                screen = MomentsGridPage,
                navigationOptions = {overlayEnabled = false, absorbInput = true, renderUnderlyingPage = true},
            },
        }
    )

    table.insert(
        v2,
        {
            [Enums.Screens.MomentsFeed] = {
                screen = MomentsFeedPage,
                navigationOptions = {overlayEnabled = false, absorbInput = true},
            },
        }
    )
end

return (RoactNavigation.createRobloxStackNavigator(
    v2,
    {
        defaultNavigationOptions = {
            overlayEnabled = true,
            absorbInput = true,
            overlayTransparency = 1,
            disableBackButton = true,
        },
        mode = RoactNavigation.StackPresentationStyle.Overlay,
    }
))