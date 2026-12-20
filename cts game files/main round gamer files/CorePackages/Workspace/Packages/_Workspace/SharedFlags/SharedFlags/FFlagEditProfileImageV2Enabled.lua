-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagEditProfileImageV2Enabled
-- Decompile time: 1.40 ms

local FFlagEditProfileImageR15UpgradePrompt = require(script.Parent.FFlagEditProfileImageR15UpgradePrompt)
local FFlagEditProfileImageV2ConsoleEnabled = require(script.Parent.FFlagEditProfileImageV2ConsoleEnabled)
local v1 = game:DefineFastFlag("EditProfileImageV2Enabled7", false)
local EngineFeature = game:GetEngineFeature("AvatarEditorServiceApplyProfileConfigurationEnabled")
    and game:GetEngineFeature("ThumbnailCustomizationsInProfileConfigurationEnabled")

return (v1 or FFlagEditProfileImageV2ConsoleEnabled)
    and EngineFeature and FFlagEditProfileImageR15UpgradePrompt