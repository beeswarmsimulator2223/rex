-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Hooks.useGroupHeaderBackAction
-- Decompile time: 2.39 ms

local Parent = script:FindFirstAncestor("Groups").Parent
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local u24 = Enum.ContextActionPriority.High.Value + 1

return function(a1, a2, a3, a4)
    -- Line: 17
    -- upvalues: React (val), ContextActionService (val), GuiService (val), u24 (val), ReactUtils (val)
    -- types: a1: string, a2: boolean, a3: function
    local u7 = React.useRef(nil)
    local v1 = {a1, a2, a3}

    React.useEffect(
        function()
            -- Line: 24
            -- upvalues: a2 (val), ContextActionService (upval), a1 (val), GuiService (upval), u7 (val), a3 (val)
            -- upvalues: u24 (upval)
            if not a2 then
                return nil
            end

            local v1 = ContextActionService
            local v2 = a1
            local v3 = u24
            local ButtonB = Enum.KeyCode.ButtonB
            local Escape = Enum.KeyCode.Escape

            v1:BindCoreActionAtPriority(
                v2,
                function(a1, a2) -- Line: 28; upvalues: GuiService (upval), u7 (upval), a3 (upval)
                    if a2 == Enum.UserInputState.End then
                        local SelectedCoreObject = GuiService.SelectedCoreObject
                        local current = u7.current

                        if SelectedCoreObject == nil then
                            a3()
                        elseif current ~= nil then
                            if SelectedCoreObject == current or SelectedCoreObject:IsDescendantOf(current) then
                                a3()
                            end
                        end
                    end

                    return Enum.ContextActionResult.Sink
                end,
                false,
                v3,
                ButtonB,
                Escape
            )

            return function() -- Line: 38; upvalues: ContextActionService (upval), a1 (upval)
                ContextActionService:UnbindCoreAction(a1)
            end
        end,
        v1
    )

    return ReactUtils.useComposedRef(u7, a4)
end