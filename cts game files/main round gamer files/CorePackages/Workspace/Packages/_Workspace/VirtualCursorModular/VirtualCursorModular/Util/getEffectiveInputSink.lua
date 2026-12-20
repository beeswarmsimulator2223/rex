-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.Util.getEffectiveInputSink
-- Decompile time: 1.08 ms

local Parent = (script:FindFirstAncestor("VirtualCursorModular")).Parent
local FFlagVirtualCursorInputSink = require(Parent.SharedFlags).FFlagVirtualCursorInputSink

return function(a1) -- Line: 10; upvalues: FFlagVirtualCursorInputSink (val); types: a1: userdata
    assert(FFlagVirtualCursorInputSink, "getEffectiveInputSink should only be called when VirtualCursorInputSink is enabled")

    local InputSink = a1.InputSink

    if not a1:IsA("GuiButton") and not a1:IsA("TextBox") then
        if InputSink == Enum.InputSink.None and a1.Active == true then
            return Enum.InputSink.Activate
        end

        return InputSink
    end

    if InputSink == Enum.InputSink.Activate and a1.Active == false then
        return Enum.InputSink.None
    end

    return InputSink
end