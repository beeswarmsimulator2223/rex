-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagLuaAppEnableOpenTypeSupport
-- Decompile time: 0.72 ms

game:DefineFastFlag("LuaAppEnableOpenTypeSupport4", false)
return function() -- Line: 3
    return game:GetEngineFeature("SupportOpenTypeFeatures")
        and game:GetFastFlag("LuaAppEnableOpenTypeSupport4")
end