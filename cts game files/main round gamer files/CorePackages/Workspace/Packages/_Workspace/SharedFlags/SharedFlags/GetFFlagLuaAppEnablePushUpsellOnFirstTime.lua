-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagLuaAppEnablePushUpsellOnFirstTime
-- Decompile time: 1.45 ms

local GetFFlagLuaEnableShowUpsellMethod = require(script.Parent.GetFFlagLuaEnableShowUpsellMethod)
local GetFFlagLuaAppPushSystemUpsellDevOverride = require(script.Parent.GetFFlagLuaAppPushSystemUpsellDevOverride)

game:DefineFastFlag("LuaAppEnablePushUpsellOnFirstTime", false)

return function()
    -- Line: 5
    -- upvalues: GetFFlagLuaEnableShowUpsellMethod (val), GetFFlagLuaAppPushSystemUpsellDevOverride (val)
    return GetFFlagLuaEnableShowUpsellMethod() and game:GetFastFlag("LuaAppEnablePushUpsellOnFirstTime")
        or GetFFlagLuaAppPushSystemUpsellDevOverride()
end