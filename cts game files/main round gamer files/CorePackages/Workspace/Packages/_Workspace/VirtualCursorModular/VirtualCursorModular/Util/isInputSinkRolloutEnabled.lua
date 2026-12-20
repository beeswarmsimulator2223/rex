-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.Util.isInputSinkRolloutEnabled
-- Decompile time: 1.59 ms

local Parent = (script:FindFirstAncestor("VirtualCursorModular")).Parent
local FFlagVirtualCursorInputSink = (require(Parent.SharedFlags)).FFlagVirtualCursorInputSink
local EngineFeature = game:GetEngineFeature("InputSinkDefault")

return function(a1) -- Line: 9; upvalues: FFlagVirtualCursorInputSink (val), EngineFeature (val)
    assert(FFlagVirtualCursorInputSink, "isInputSinkRolloutEnabled should only be called when VirtualCursorInputSink is enabled")

    local v1 = true

    if a1 ~= Enum.RolloutState.Enabled then
        v1 = EngineFeature and a1 == Enum.RolloutState.Default
    end

    return v1
end