-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Hooks.useFocusOnMountEffect
-- Decompile time: 3.02 ms

local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local useFocusGuiObject = (require(Parent.ReactFocusNavigation)).useFocusGuiObject
local u28 = Responsive.GetInputModeStore(false)
local FFlagLuaSupportMicroGamepadPreferredInput = (require(Parent.SharedFlags)).FFlagLuaSupportMicroGamepadPreferredInput

return function(a1, a2)
    -- Line: 22
    -- upvalues: useFocusGuiObject (val), Responsive (val), React (val), u28 (val), UserInputService (val)
    -- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (val), GuiService (val)
    -- types: a2: number?
    local u3 = useFocusGuiObject()
    local u6 = Responsive.useIsSpatial()

    React.useEffect(
        function()
            -- Line: 26
            -- upvalues: a2 (val), u28 (upval), Responsive (upval), UserInputService (upval)
            -- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (upval), a1 (val), u3 (val), u6 (val)
            -- upvalues: GuiService (upval)
            local u7 = task.delay(
                if not a2 then 0 else a2,
                function()
                    -- Line: 28
                    -- upvalues: u28 (upval), Responsive (upval), UserInputService (upval)
                    -- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (upval), a1 (upval), u3 (upval), u6 (upval)
                    -- upvalues: GuiService (upval)
                    local v1 = (u28.getLastInputType(false)) == Responsive.Input.Directional
                    local v2 = true

                    if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
                        v2 = FFlagLuaSupportMicroGamepadPreferredInput
                            and UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad
                    end

                    if a1.current and (v2 or v1) and u3 and not u6 then
                        local SelectedCoreObject = GuiService.SelectedCoreObject
                        local v3 = true

                        if SelectedCoreObject ~= a1.current then
                            v3 = SelectedCoreObject and SelectedCoreObject:IsDescendantOf(a1.current)
                        end

                        if not v3 and a1.current:IsDescendantOf(game) then
                            u3(a1.current)
                        end
                    end
                end
            )
            return function() -- Line: 48; upvalues: u7 (val)
                task.cancel(u7)
            end
        end,
        {}
    )
end