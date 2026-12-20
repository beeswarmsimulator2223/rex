-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Hooks.useEscapeDismiss
-- Decompile time: 2.11 ms

local Parent = (script:FindFirstAncestor("CoreScriptsPlayerFeedback")).Parent
local React = require(Parent.React)
local ContextActionService = game:GetService("ContextActionService")

return function(a1, a2)
    -- Line: 9
    -- upvalues: React (val), ContextActionService (val)
    -- types: a1: string, a2: function
    local v1 = {a2, a1}
    React.useEffect(
        function() -- Line: 10; upvalues: ContextActionService (upval), a1 (val), a2 (val)
            pcall(function() -- Line: 11; upvalues: ContextActionService (upval), a1 (upval), a2 (upval)
                local v1 = ContextActionService
                local v2 = a1
                local Escape = Enum.KeyCode.Escape
                local ButtonB = Enum.KeyCode.ButtonB

                v1:BindCoreActionAtPriority(
                    v2,
                    function(a1, a2_2) -- Line: 12; upvalues: a2 (upval)
                        if a2_2 ~= Enum.UserInputState.Begin then
                            return Enum.ContextActionResult.Pass
                        end

                        a2()

                        return Enum.ContextActionResult.Sink
                    end,
                    false,
                    100000,
                    Escape,
                    ButtonB
                )
            end)
            return function() -- Line: 21; upvalues: ContextActionService (upval), a1 (upval)
                pcall(function() -- Line: 22; upvalues: ContextActionService (upval), a1 (upval)
                    ContextActionService:UnbindCoreAction(a1)
                end)
            end
        end,
        v1
    )
end