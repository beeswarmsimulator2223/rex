-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.isCharacterNameHandlerEnabled
-- Decompile time: 5.48 ms

local Parent = (script:FindFirstAncestor("SharedFlags")).Parent
local rolloutByApplicationId = (require(Parent.AppCommonLib)).rolloutByApplicationId

game:DefineFastInt("CharacterNameHandlerUserProfileApiRollout", 0)
game:DefineFastFlag("CharacterNameHandlerUserProfileApiEnabledForAll", false)

local function v1() -- Line: 12
    return game:GetFastFlag("CharacterNameHandlerUserProfileApiEnabledForAll")
end

local u26 = rolloutByApplicationId(function() -- Line: 8
    return game:GetFastInt("CharacterNameHandlerUserProfileApiRollout")
end)

return function() -- Line: 18; upvalues: u26 (val)
    return game:GetFastFlag("CharacterNameHandlerUserProfileApiEnabledForAll") or u26()
end