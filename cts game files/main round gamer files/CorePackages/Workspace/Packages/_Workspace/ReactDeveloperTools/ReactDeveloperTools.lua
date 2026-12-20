-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ReactDeveloperTools.ReactDeveloperTools
-- Decompile time: 1.45 ms

local Parent = script.Parent
local u7 = game:DefineFastFlag("DebugLuaAppEnableReactDevTools", false)
local u13 = game:DefineFastFlag("DebugLuaAppsReactDevToolsProfileOnStart", false)
local u19 = game:DefineFastString("DebugLuaAppReactDevToolsHost", "localhost")
local u25 = game:DefineFastInt("DebugLuaAppReactDevToolsPort", 8097)

return {
    startup = function(a1) -- Line: 9; upvalues: u7 (val), Parent (val), u19 (val), u25 (val), u13 (val); types: a1: boolean?
        if u7 or a1 then
            _G.__PROFILE__ = true
            _G.__DEV__ = true

            ;(require(Parent.Dev.ReactDevtoolsCore)).backend.connectToDevtools({host = u19, port = u25, profileOnStart = u13})
        end
    end,
}