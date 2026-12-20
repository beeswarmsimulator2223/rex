-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagLuaAppExtendPlayWithRewardPeekView
-- Decompile time: 9.98 ms

local FFlagEnablePlayWithRewardComponent = require(script.Parent.FFlagEnablePlayWithRewardComponent)
local FFlagLuaAppEdpUseHidePlayWithRewardVisibilityVariable = require(script.Parent.FFlagLuaAppEdpUseHidePlayWithRewardVisibilityVariable)

return FFlagEnablePlayWithRewardComponent
    and FFlagLuaAppEdpUseHidePlayWithRewardVisibilityVariable
        and game:DefineFastFlag("LuaAppExtendPlayWithRewardPeekView", false)