-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Utils.showEditProfileImageToast
-- Decompile time: 1.07 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local ToastRodux = require(Parent.ToastRodux)
local TextKeys = require(AvatarExperienceProfilePictureEditor.Common.TextKeys)
local ToastType = ToastRodux.Enums.ToastType
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage
local u17 = {
    toastMessage = "Feature.Profile.Heading.ProfilePictureSaved",
    isLocalized = false,
    toastType = ToastType.SuccessConfirmation,
}
local u19 = {
    isLocalized = false,
    toastMessage = TextKeys.SaveFailed,
    toastType = ToastType.NetworkingError,
}

return {
    showSaveSuccessToast = function(a1) -- Line: 22; upvalues: SetCurrentToastMessage (val), u17 (val); types: a1: function
        a1(SetCurrentToastMessage(u17))
    end,
    showSaveFailureToast = function(a1) -- Line: 26; upvalues: SetCurrentToastMessage (val), u19 (val); types: a1: function
        a1(SetCurrentToastMessage(u19))
    end,
}