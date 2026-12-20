-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.Util.isSinkingGuiObject
-- Decompile time: 2.27 ms

local getEffectiveInputSink = require(script.Parent.getEffectiveInputSink)
local Parent = (script:FindFirstAncestor("VirtualCursorModular")).Parent
local FFlagVirtualCursorInputSink = require(Parent.SharedFlags).FFlagVirtualCursorInputSink

return function(a1, a2)
    -- Line: 9
    -- upvalues: FFlagVirtualCursorInputSink (val), getEffectiveInputSink (val)
    -- types: a1: userdata, a2: boolean?
    if FFlagVirtualCursorInputSink and a2 then
        local v1 = getEffectiveInputSink(a1)
        local Visible = a1.Visible

        if Visible then
            Visible = true

            if v1 ~= Enum.InputSink.All then
                Visible = v1 == Enum.InputSink.Activate
            end
        end

        return Visible
    end

    return a1.Visible and a1.Active and a1.Interactable
end