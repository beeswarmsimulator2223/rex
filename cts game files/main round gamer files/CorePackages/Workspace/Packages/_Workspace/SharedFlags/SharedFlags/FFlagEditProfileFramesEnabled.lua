-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagEditProfileFramesEnabled
-- Decompile time: 0.66 ms

local FFlagEditProfileImageV2Enabled = require(script.Parent.FFlagEditProfileImageV2Enabled)
return game:DefineFastFlag("EditProfileFramesEnabled2", false)
    and FFlagEditProfileImageV2Enabled and game:GetEngineFeature("FrameAssetInProfileConfigurationEnabled")