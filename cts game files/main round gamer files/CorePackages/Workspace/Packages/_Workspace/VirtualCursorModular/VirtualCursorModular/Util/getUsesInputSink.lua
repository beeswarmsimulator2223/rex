-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.Util.getUsesInputSink
-- Decompile time: 2.50 ms

local Workspace = game:GetService("Workspace")
local Parent = (script:FindFirstAncestor("VirtualCursorModular")).Parent
local FFlagVirtualCursorInputSink = (require(Parent.SharedFlags)).FFlagVirtualCursorInputSink
local isInputSinkRolloutEnabled = require(script.Parent.isInputSinkRolloutEnabled)

return function(a1, a2)
    -- Line: 15
    -- upvalues: FFlagVirtualCursorInputSink (val), isInputSinkRolloutEnabled (val), Workspace (val)
    -- types: a1: userdata, a2: boolean
    assert(FFlagVirtualCursorInputSink, "getUsesInputSink should only be called when VirtualCursorInputSink is enabled")

    if not a2 then
        return isInputSinkRolloutEnabled(Workspace.InputSinkEnabled)
    end

    local v1 = a1:FindFirstAncestorWhichIsA("LayerCollector")
    local Enabled = false

    if v1 ~= nil then
        Enabled = v1.Enabled and isInputSinkRolloutEnabled(v1.InputSinkEnabled)
    end

    return Enabled
end