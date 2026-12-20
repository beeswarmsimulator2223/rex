-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagProfileInspectAvatarSlideIn
-- Decompile time: 1.54 ms

local FFlagSocialEnableProfileInspectAndBuy = require(script.Parent.FFlagSocialEnableProfileInspectAndBuy)
local FFlagProfileInspectAvatarSpin = require(script.Parent.FFlagProfileInspectAvatarSpin)

return game:DefineFastFlag("ProfileInspectAvatarSlideIn", false)
    and FFlagProfileInspectAvatarSpin and FFlagSocialEnableProfileInspectAndBuy