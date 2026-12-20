-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXBackgroundsPersistence
-- Decompile time: 1.48 ms

local FFlagAXBackgroundsRoot = require(script.Parent.FFlagAXBackgroundsRoot)
local FFlagAXBackgroundsCustomizeHydration = require(script.Parent.FFlagAXBackgroundsCustomizeHydration)
local v1 = game:DefineFastFlag("AXBackgroundsPersistence", false)
local success = pcall(function() -- Line: 7
    local AvatarBackground = Enum.AvatarAssetType.AvatarBackground
    local PromptApplyProfileConfigurationCompleted = game:GetService("AvatarEditorService").PromptApplyProfileConfigurationCompleted

    assert(typeof((game:GetService("Players")).GetProfileConfigurationFromUserIdAsync) == "function", "GetProfileConfigurationFromUserIdAsync is unavailable")
end)

return FFlagAXBackgroundsRoot and FFlagAXBackgroundsCustomizeHydration and v1 and success