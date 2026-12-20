-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Utils.entrySurface
-- Decompile time: 1.28 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")).Parent
local AvatarScreen = require(Parent.AvatarExperienceNavigation).Enums.AvatarScreen

return {
    resolve = function(a1) -- Line: 22; types: a1: table
        if not a1.getParam then
            return nil, nil
        end

        local entryOrigin = a1.getParam("entryOrigin")

        if entryOrigin and entryOrigin.screenName then
            return entryOrigin.screenName, entryOrigin.screenParams
        end

        return (a1.getParam("prevNavPage")), nil
    end,
    park = function(a1, a2) -- Line: 39; upvalues: AvatarScreen (val); types: a1: table, a2: string?
        if a1.navigate == nil then
            return
        end

        a1.navigate(if a2 ~= AvatarScreen.AvatarExperienceLandingPage then AvatarScreen.Catalog else AvatarScreen.AvatarExperienceLandingPage)
    end,
}