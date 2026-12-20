-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useDescendantHasFocus
-- Decompile time: 3.95 ms

local GuiService = game:GetService("GuiService")
local Parent = (script:FindFirstAncestor("FocusNavigationUtils")).Parent
local React = require(Parent.React)
local isFocusInContainer = require(script.Parent.isFocusInContainer)

return function(a1)
    -- Line: 7
    -- upvalues: isFocusInContainer (val), React (val), GuiService (val)
    -- types: a1: userdata?
    local v1, u8 = React.useState((isFocusInContainer(a1)))
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 11; upvalues: a1 (val), u8 (val), isFocusInContainer (upval), GuiService (upval)
            local u0 = nil
            local u1 = nil

            if not a1 then
                u8(false)
            else
                u8(isFocusInContainer(a1))

                u0 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
                    -- Line: 17
                    -- upvalues: u1 (ref), isFocusInContainer (upval), a1 (upval), GuiService (upval), u8 (upval)
                    if u1 then
                        u1:Disconnect()
                    end

                    local v1 = isFocusInContainer(a1)
                    local SelectedCoreObject = GuiService.SelectedCoreObject

                    if v1 and SelectedCoreObject then
                        u1 = SelectedCoreObject.AncestryChanged:Connect(function()
                            -- Line: 25
                            -- upvalues: SelectedCoreObject (val), u1 (upval), u8 (upval), isFocusInContainer (upval)
                            -- upvalues: a1 (upval)
                            if SelectedCoreObject:FindFirstAncestorOfClass("CoreGui") == nil then
                                u1:Disconnect()
                                u8(isFocusInContainer(a1))
                            end
                        end)
                    end

                    u8(v1)
                end)
            end

            return function() -- Line: 39; upvalues: u0 (ref), u1 (ref)
                if u0 then
                    u0:Disconnect()
                end

                if u1 then
                    u1:Disconnect()
                end
            end
        end,
        v2
    )

    return v1
end