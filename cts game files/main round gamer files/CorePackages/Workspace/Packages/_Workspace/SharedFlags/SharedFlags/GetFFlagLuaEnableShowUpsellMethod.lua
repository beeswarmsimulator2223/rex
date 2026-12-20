-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagLuaEnableShowUpsellMethod
-- Decompile time: 1.44 ms

local GetFFlagLuaAppEnableAndroidPushUpsell = require(script.Parent.GetFFlagLuaAppEnableAndroidPushUpsell)
game:DefineFastFlag("LuaEnableShowUpsellMethod2", false)

return function() -- Line: 5; upvalues: GetFFlagLuaAppEnableAndroidPushUpsell (val)
    if GetFFlagLuaAppEnableAndroidPushUpsell() then
        return game:GetFastFlag("LuaEnableShowUpsellMethod2")
    end

    return game:GetFastFlag("LuaEnableShowUpsellMethod2")
        and game:GetEngineFeature("PermissionsProtocolShouldShowUpsellIOSEnabled")
end