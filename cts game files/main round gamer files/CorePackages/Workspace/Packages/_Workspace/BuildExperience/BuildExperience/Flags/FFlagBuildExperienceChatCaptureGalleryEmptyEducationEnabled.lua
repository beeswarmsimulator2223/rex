-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagBuildExperienceChatCaptureGalleryEmptyEducationEnabled
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local SharedFlags = require(Parent.SharedFlags)

return require(script.Parent.FFlagBuildExperienceChatCaptureGalleryEmptyEducation)
    and SharedFlags.FFlagBuildExperienceInGameShell
        and SharedFlags.FFlagBuildExperienceInGameCaptureToChat