-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Utils.computeProfileFramesGating
-- Decompile time: 0.63 ms

local function shouldShowProfileFrames(a1, a2, a3) -- Line: 18; types: a1: boolean, a2: boolean, a3: boolean
    if not a1 then
        return false
    end

    if not a2 then
        return true
    end

    return a3
end

return function(a1, a2, a3, a4, a5)
    -- Line: 34
    -- types: a1: boolean, a2: boolean, a3: boolean, a4: boolean, a5: boolean
    local v1
    return {
        shouldShowFrames = if a1 then if a2 then a3 else true else false,
        shouldShowUpsell = v1 and a4 and not a5,
        canEquipFrame = v1 and a3 and not a5,
        ampAccessError = a5,
    }
end