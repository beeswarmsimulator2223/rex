-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Hooks.useSinkCoreShortcuts
-- Decompile time: 1.95 ms

local Parent = (script:FindFirstAncestor("InterventionShared")).Parent
local ContextActionService = game:GetService("ContextActionService")
local React = require(Parent.React)
local u16 = Enum.ContextActionPriority.High.Value + 1

return function(a1, a2)
    -- Line: 24
    -- upvalues: ContextActionService (val), React (val), u16 (val)
    -- types: a1: boolean, a2: userdata?
    local u3 = a2

    if not u3 then
        u3 = ContextActionService
    end

    local v1 = {a1, u3}
    React.useEffect(
        function() -- Line: 27; upvalues: a1 (val), u3 (val), u16 (upval)
            if not a1 then
                return nil
            end

            local v1 = u3
            local v2 = u16
            local Escape = Enum.KeyCode.Escape
            local Tab = Enum.KeyCode.Tab
            local ButtonStart = Enum.KeyCode.ButtonStart

            v1:BindCoreActionAtPriority(
                "InterventionDialogSinkCoreShortcuts",
                function() -- Line: 32
                    return Enum.ContextActionResult.Sink
                end,
                false,
                v2,
                Escape,
                Tab,
                ButtonStart
            )

            return function() -- Line: 36; upvalues: u3 (upval)
                u3:UnbindCoreAction("InterventionDialogSinkCoreShortcuts")
            end
        end,
        v1
    )
end