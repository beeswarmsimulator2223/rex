-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Hooks.useProfileFramesGating
-- Decompile time: 1.48 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local computeProfileFramesGating = require(AvatarExperienceProfilePictureEditor.Utils.computeProfileFramesGating)
local getProfileFrameAmpAccess = require(AvatarExperienceProfilePictureEditor.Utils.getProfileFrameAmpAccess)
local FFlagEditProfileFramesEnabled = SharedFlags.FFlagEditProfileFramesEnabled

return function()
    -- Line: 23
    -- upvalues: FFlagEditProfileFramesEnabled (val), useAppPolicy (val), React (val), getProfileFrameAmpAccess (val)
    -- upvalues: computeProfileFramesGating (val)
    local u0 = FFlagEditProfileFramesEnabled
    local v1 = useAppPolicy(function(a1) -- Line: 25
        return a1.getDisableBlackbirdEntrypoints()
    end)
    local v2, u8 = React.useState(nil)
    local v3, u13 = React.useState(false)
    local v4 = {u0}
    local u19 = React.useCallback(
        function() -- Line: 32; upvalues: u0 (val), u8 (val), u13 (val), getProfileFrameAmpAccess (upval)
            if not u0 then
                u8(nil)
                u13(false)

                return
            end

            u13(true)
            u8(getProfileFrameAmpAccess())
            u13(false)
        end,
        v4
    )
    local v5 = {u19}

    React.useEffect(
        function() -- Line: 44; upvalues: u19 (val)
            u19()
        end,
        v5
    )

    local access = if not v2 then nil else v2.access
    local hasError = if not v2 then false else v2.hasError
    local v6 = computeProfileFramesGating(u0, v1, if not access then false else access.granted, if not access then false else access.canUpsell, hasError)

    return {
        shouldShowFrames = v6.shouldShowFrames,
        shouldShowUpsell = v6.shouldShowUpsell,
        canEquipFrame = v6.canEquipFrame,
        ampAccessError = v6.ampAccessError,
        plusPurchasingBlocked = v1,
        ampAccess = access,
        isAmpLoading = v3,
        refetchAmpAccess = u19,
    }
end