-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.Util.isSelectableGuiObject
-- Decompile time: 4.04 ms

local Parent = (script:FindFirstAncestor("VirtualCursorModular")).Parent
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppGamepadSelectionRespectsInteractable = SharedFlags.FFlagLuaAppGamepadSelectionRespectsInteractable
local FFlagVirtualCursorInputSink = SharedFlags.FFlagVirtualCursorInputSink

return function(a1, a2)
    -- Line: 8
    -- upvalues: FFlagVirtualCursorInputSink (val), FFlagLuaAppGamepadSelectionRespectsInteractable (val)
    -- types: a1: userdata, a2: boolean?
    if not a1:IsA("GuiButton") and not a1:IsA("TextBox") then
        return false
    end

    local Interactable = if not FFlagVirtualCursorInputSink then
        a1.Active
    else
        if not a2 then a1.Active else a1.Interactable

    if a1.Visible and Interactable and a1.Selectable then
        if a1.AbsoluteSize.Magnitude == 0 then
            return false
        end

        if FFlagLuaAppGamepadSelectionRespectsInteractable then
            local Parent = a1

            while Parent do
                if not Parent:IsA("GuiObject") then
                    if not Parent:IsA("Folder") then
                        break
                    end
                elseif not Parent.Interactable then
                    return false
                end

                Parent = Parent.Parent
            end
        end

        return true
    end

    return false
end