-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursor.VirtualCursor.isSelectableGuiObject
-- Decompile time: 1.63 ms

local Parent = script.Parent.Parent
local FFlagLuaAppGamepadSelectionRespectsInteractable = require(Parent.SharedFlags).FFlagLuaAppGamepadSelectionRespectsInteractable

return function(a1) -- Line: 8; upvalues: FFlagLuaAppGamepadSelectionRespectsInteractable (val); types: a1: userdata
    if not a1:IsA("GuiButton") and not a1:IsA("TextBox") then
        return false
    end

    if a1.Active and a1.Selectable then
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