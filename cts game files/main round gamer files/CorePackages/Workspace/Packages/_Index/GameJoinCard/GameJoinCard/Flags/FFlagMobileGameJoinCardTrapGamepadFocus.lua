-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Flags.FFlagMobileGameJoinCardTrapGamepadFocus
-- Decompile time: 0.75 ms

local Parent = (script:FindFirstAncestor("GameJoinCard")).Parent
local FFlagMobileGameJoinCardGamepadSupport = (require(Parent.SharedFlags)).FFlagMobileGameJoinCardGamepadSupport

return game:DefineFastFlag("MobileGameJoinCardTrapGamepadFocus", false)
    and FFlagMobileGameJoinCardGamepadSupport