-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppStartup.AppStartup.AppStartupSequence
-- Decompile time: 1.97 ms

local ScriptContext = game:GetService("ScriptContext")
local EngineFeature = game:GetEngineFeature("LuaAppCompression")
local Parent = (script:FindFirstAncestor("AppStartup")).Parent
local Signal = (require(Parent.AppCommonLib)).Signal
local u20 = {}
u20.__index = u20

function u20.new() -- Line: 22; upvalues: Signal (val), u20 (val)
    local v1 = {isInteractive = false, changed = Signal.new()}
    setmetatable(v1, u20)

    return v1
end

function u20.setInteractive(a1) -- Line: 31; upvalues: EngineFeature (val), ScriptContext (val)
    if a1.isInteractive then
        return
    end

    a1.isInteractive = true

    if EngineFeature then
        ScriptContext:CompressLuaApp()
    end

    a1.changed:fire()
end

u20.default = u20.new()

return u20