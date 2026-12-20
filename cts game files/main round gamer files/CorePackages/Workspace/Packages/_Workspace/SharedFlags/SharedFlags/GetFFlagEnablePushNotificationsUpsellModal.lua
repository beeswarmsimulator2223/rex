-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnablePushNotificationsUpsellModal
-- Decompile time: 11.24 ms

local GetFFlagLuaEnableShowUpsellMethod = require(script.Parent.GetFFlagLuaEnableShowUpsellMethod)
local GetFFlagLuaAppPushSystemUpsellDevOverride = require(script.Parent.GetFFlagLuaAppPushSystemUpsellDevOverride)

game:DefineFastFlag("EnablePushNotificationsUpsellModal6", false)

return function()
    -- Line: 5
    -- upvalues: GetFFlagLuaEnableShowUpsellMethod (val), GetFFlagLuaAppPushSystemUpsellDevOverride (val)
    return GetFFlagLuaEnableShowUpsellMethod() and game:GetFastFlag("EnablePushNotificationsUpsellModal6")
        or GetFFlagLuaAppPushSystemUpsellDevOverride()
end