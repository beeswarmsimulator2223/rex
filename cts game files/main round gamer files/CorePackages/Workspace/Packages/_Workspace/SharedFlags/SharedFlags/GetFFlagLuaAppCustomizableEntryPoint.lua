-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagLuaAppCustomizableEntryPoint
-- Decompile time: 0.63 ms

game:DefineFastFlag("LuaAppCustomizableEntryPoint2", false)
return function() -- Line: 3
    return game:GetEngineFeature("CustomAppEntryPointAutoJoin")
        and game:GetFastFlag("LuaAppCustomizableEntryPoint2")
end