-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.EditProfileImage.EditProfileImageScreen
-- Decompile time: 2.03 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local RoactUtils = require(Parent.RoactUtils)
local EditProfileImage = require(script.Parent.EditProfileImage)
local Enums = require(AvatarExperienceProfilePictureEditor.Common.Enums)
local FFlagNavigationCallbackParam = require(Parent.SharedFlags).FFlagNavigationCallbackParam
local closeProfilePictureEditor = require(AvatarExperienceProfilePictureEditor.Utils.closeProfilePictureEditor)
local leaveEditProfileImage = require(AvatarExperienceProfilePictureEditor.Utils.leaveEditProfileImage)
local showEditProfileImageToast = require(AvatarExperienceProfilePictureEditor.Utils.showEditProfileImageToast)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch

return RoactNavigation.withNavigationFocus(function(a1)
    -- Line: 32
    -- upvalues: useDispatch (val), React (val), FFlagNavigationCallbackParam (val), leaveEditProfileImage (val)
    -- upvalues: closeProfilePictureEditor (val), showEditProfileImageToast (val), Enums (val), EditProfileImage (val)
    -- types: a1: table
    local u2 = useDispatch()
    return React.createElement(
        EditProfileImage,
        {
            mode = if not a1.navigation.getParam then
                Enums.EditProfileImageMode.Default
            else
                a1.navigation.getParam("mode", Enums.EditProfileImageMode.Default),
            initialFrameAssetId = a1.initialFrameAssetId,
            initialFrameSelectionRequestId = a1.initialFrameSelectionRequestId,
            showCloseButton = a1.isFocused ~= false,
            onClose = React.useCallback(
                function()
                    -- Line: 35
                    -- upvalues: FFlagNavigationCallbackParam (upval), leaveEditProfileImage (upval), a1 (val)
                    -- upvalues: closeProfilePictureEditor (upval)
                    if FFlagNavigationCallbackParam then
                        leaveEditProfileImage(a1.navigation, a1.onReturn)
                        return
                    end

                    closeProfilePictureEditor(a1.navigation)
                end,
                {a1.navigation, a1.onReturn}
            ),
            onSaveSuccess = React.useCallback(
                function()
                    -- Line: 43
                    -- upvalues: showEditProfileImageToast (upval), u2 (val), FFlagNavigationCallbackParam (upval)
                    -- upvalues: leaveEditProfileImage (upval), a1 (val), closeProfilePictureEditor (upval)
                    showEditProfileImageToast.showSaveSuccessToast(u2)

                    if FFlagNavigationCallbackParam then
                        leaveEditProfileImage(a1.navigation, a1.onReturn)
                        return
                    end

                    closeProfilePictureEditor(a1.navigation)
                end,
                {u2, a1.navigation, a1.onReturn}
            ),
            onOpenEmoteDetails = a1.onOpenEmoteDetails,
            onPrepareRecommendedEmotePurchase = a1.onPrepareRecommendedEmotePurchase,
            onShopForMoreEmotes = a1.onShopForMoreEmotes,
            onPromptR15Upgrade = a1.onPromptR15Upgrade,
            accountRigType = a1.accountRigType,
            renderRecommendedEmotePurchaseFooter = a1.renderRecommendedEmotePurchaseFooter,
        }
    )
end)