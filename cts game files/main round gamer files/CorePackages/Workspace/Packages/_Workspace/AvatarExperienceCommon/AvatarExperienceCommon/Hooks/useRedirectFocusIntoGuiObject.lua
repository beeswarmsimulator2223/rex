-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Hooks.useRedirectFocusIntoGuiObject
-- Decompile time: 2.87 ms

local GuiService = game:GetService("GuiService")
local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local React = require(Parent.React)

local function getSelectionIsOutsideGuiObject(a1) -- Line: 7; upvalues: GuiService (val); types: a1: userdata
    return GuiService.SelectedCoreObject
        and not GuiService.SelectedCoreObject:IsDescendantOf(a1)
            and not (GuiService.SelectedCoreObject == a1)
end

return function(a1) -- Line: 30; upvalues: React (val), GuiService (val); types: a1: table
    React.useEffect(
        function() -- Line: 31; upvalues: a1 (val), GuiService (upval)
            local current = a1.current

            if current then
                local SelectedCoreObject = GuiService.SelectedCoreObject
                    and not GuiService.SelectedCoreObject:IsDescendantOf(current)
                        and not (GuiService.SelectedCoreObject == current)

                if not SelectedCoreObject then
                    current.Selectable = false
                else
                    current.Selectable = true
                end
            end

            local u27 = GuiService.Changed:Connect(function(a1_2)
                -- Line: 45
                -- upvalues: a1 (upval), GuiService (upval)
                if a1_2 == "SelectedCoreObject" then
                    local current = a1.current

                    if current then
                        local SelectedCoreObject = GuiService.SelectedCoreObject
                            and not GuiService.SelectedCoreObject:IsDescendantOf(current)
                                and not (GuiService.SelectedCoreObject == current)

                        if SelectedCoreObject then
                            current.Selectable = true
                            return
                        end

                        if GuiService.SelectedCoreObject == current then
                            current.Selectable = false
                            GuiService:Select(current)

                            return
                        end

                        if GuiService.SelectedCoreObject
                            and GuiService.SelectedCoreObject:IsDescendantOf(current) then
                            current.Selectable = false
                        end
                    end
                end
            end)

            return function() -- Line: 68; upvalues: u27 (val)
                return u27:Disconnect()
            end
        end,
        {}
    )
end