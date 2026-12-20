-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Utils.leaveEditProfileImage
-- Decompile time: 1.07 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Enums = require(AvatarExperienceProfilePictureEditor.Common.Enums)
local closeProfilePictureEditor = require(script.Parent.closeProfilePictureEditor)
local entrySurface = require(script.Parent.entrySurface)

local function readCallback(a1) -- Line: 14; types: a1: table
    if a1.getParam == nil then
        return nil
    end

    local callback = a1.getParam("callback")

    if typeof(callback) == "string" and callback ~= "" then
        return callback
    end

    return nil
end

return function(a1, a2)
    -- Line: 25
    -- upvalues: closeProfilePictureEditor (val), Enums (val), entrySurface (val)
    -- types: a1: table, a2: function?
    local v1

    if a1.getParam ~= nil then
        local callback = a1.getParam("callback")
        v1 = if typeof(callback) ~= "string" then nil else if callback ~= "" then callback else nil
    else
        v1 = nil
    end

    if a2 ~= nil and v1 ~= nil then
        if a1.setParams ~= nil then
            a1.setParams({callback = "", mode = Enums.EditProfileImageMode.Default})
        end

        entrySurface.park(a1, (entrySurface.resolve(a1)))

        if not a2(v1) then
            closeProfilePictureEditor(a1)
        end

        return
    end

    closeProfilePictureEditor(a1)
end