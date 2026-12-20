-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagBuildChatAttachmentsInComposer
-- Decompile time: 0.54 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

return game:DefineFastFlag("BuildChatAttachmentsInComposer", false)
    and require(BuildExperience.Flags.FFlagBuildExperienceUseCommonTextArea)
        and require(Parent.SharedFlags).FFlagComposerHeader