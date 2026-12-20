-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Hooks.useEditProfileImageSave
-- Decompile time: 4.28 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local FFlagEditProfileFramesEnabled = require(Parent.SharedFlags).FFlagEditProfileFramesEnabled
local editProfileImageHelpers = require(AvatarExperienceProfilePictureEditor.Utils.editProfileImageHelpers)
local saveEditProfileImage = require(AvatarExperienceProfilePictureEditor.Utils.saveEditProfileImage)
local showEditProfileImageToast = require(AvatarExperienceProfilePictureEditor.Utils.showEditProfileImageToast)
local EditProfileImageAnalytics = require(AvatarExperienceProfilePictureEditor.Analytics.EditProfileImageAnalytics)

require(AvatarExperienceProfilePictureEditor.Common.Enums)

return function(a1)
    -- Line: 41
    -- upvalues: React (val), editProfileImageHelpers (val), saveEditProfileImage (val), EditProfileImageAnalytics (val)
    -- upvalues: showEditProfileImageToast (val), FFlagEditProfileFramesEnabled (val)
    -- types: a1: table
    local u4, u5 = React.useState(false)
    local v1 = React.useCallback(
        function() -- Line: 44; upvalues: u5 (val)
            u5(false)
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v2 = {
        u4,
        a1.mode,
        a1.activeView,
        a1.titleBackAvailable,
        a1.selectedEmoteId,
        a1.savedEmoteAssetId,
        a1.selectedFrameId,
        a1.showFrames,
        a1.distanceScale,
        a1.yRotDeg,
        a1.cutoutFieldOfViewDeg,
        a1.localUserId,
        a1.isPlusSubscriber,
        a1.dispatch,
        a1.onReturnToCombined,
        a1.onClose,
        a1.onSaveSuccess,
    }

    return {
        isSaving = u4,
        onSave = useCallback_2(
            function()
                -- Line: 49
                -- upvalues: u4 (val), u5 (val), editProfileImageHelpers (upval), a1 (val), saveEditProfileImage (upval)
                -- upvalues: EditProfileImageAnalytics (upval), showEditProfileImageToast (upval)
                -- upvalues: FFlagEditProfileFramesEnabled (upval)
                if u4 then
                    return
                end

                u5(true)

                local u24 = editProfileImageHelpers.buildSavePayloadForActiveView(
                    a1.activeView,
                    {
                        selectedEmoteId = a1.selectedEmoteId,
                        savedEmoteAssetId = a1.savedEmoteAssetId,
                        selectedFrameId = if not a1.showFrames then nil else a1.selectedFrameId,
                        showFrames = a1.showFrames,
                    }
                )
                local u25 = {
                    emoteAssetId = u24.emoteAssetId,
                    profileFrameAssetId = u24.profileFrameAssetId,
                }
                u25.cameraDistanceScale = a1.distanceScale
                u25.cameraYRotDeg = a1.yRotDeg
                u25.fieldOfViewDeg = a1.cutoutFieldOfViewDeg
                u25.localUserId = a1.localUserId
                local onClose = a1.onClose
                local onSaveSuccess = a1.onSaveSuccess
                local titleBackAvailable = a1.titleBackAvailable

                task.spawn(function()
                    -- Line: 73
                    -- upvalues: saveEditProfileImage (upval), u25 (val), u5 (upval), EditProfileImageAnalytics (upval)
                    -- upvalues: a1 (upval), u24 (val), showEditProfileImageToast (upval)
                    -- upvalues: editProfileImageHelpers (upval), FFlagEditProfileFramesEnabled (upval)
                    -- upvalues: titleBackAvailable (val), onSaveSuccess (val), onClose (val)
                    local v1 = saveEditProfileImage(u25)
                    u5(false)

                    if not v1 then
                        EditProfileImageAnalytics.logSave({
                            result = "failure",
                            mode = a1.mode,
                            emoteAssetId = u24.emoteAssetId,
                            frameAssetId = u24.profileFrameAssetId,
                            isPlusSubscriber = a1.isPlusSubscriber,
                        })

                        showEditProfileImageToast.showSaveFailureToast(a1.dispatch)

                        return
                    end

                    EditProfileImageAnalytics.logSave({
                        result = "success",
                        mode = a1.mode,
                        emoteAssetId = u24.emoteAssetId,
                        frameAssetId = u24.profileFrameAssetId,
                        isPlusSubscriber = a1.isPlusSubscriber,
                    })

                    local v2 = editProfileImageHelpers.resolvePostSaveAction({
                        framesFeatureEnabled = FFlagEditProfileFramesEnabled,
                        hasOnTitleBack = titleBackAvailable,
                        hasOnSaveSuccess = onSaveSuccess ~= nil,
                    })

                    if v2 == "returnToCombined" then
                        a1.onReturnToCombined()
                        return
                    end

                    if v2 == "exitWithSuccessCallback" and onSaveSuccess then
                        onSaveSuccess()
                        return
                    end

                    onClose()
                end)
            end,
            v2
        ),
        resetTransientState = v1,
    }
end