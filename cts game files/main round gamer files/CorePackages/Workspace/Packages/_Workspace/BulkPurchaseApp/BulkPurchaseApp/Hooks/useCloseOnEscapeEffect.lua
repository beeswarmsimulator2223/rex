-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Hooks.useCloseOnEscapeEffect
-- Decompile time: 1.61 ms

local ContextActionService = game:GetService("ContextActionService")
local Parent = (script:FindFirstAncestor("BulkPurchaseApp")).Parent
local React = require(Parent.React)

return function(a1, a2)
    -- Line: 12
    -- upvalues: React (val), ContextActionService (val)
    -- types: a1: string, a2: function
    local u5 = React.useRef(a2)
    local v1 = {a2}

    React.useEffect(
        function() -- Line: 15; upvalues: u5 (val), a2 (val)
            u5.current = a2
        end,
        v1
    )

    v1 = {a1}
    React.useEffect(
        function() -- Line: 19; upvalues: ContextActionService (upval), a1 (val), u5 (val)
            local v1 = ContextActionService
            local v2 = a1
            local Escape = Enum.KeyCode.Escape

            v1:BindCoreAction(
                v2,
                function(a1, a2) -- Line: 20; upvalues: u5 (upval)
                    if a2 == Enum.UserInputState.Begin then
                        u5.current()
                    end

                    return Enum.ContextActionResult.Pass
                end,
                false,
                Escape
            )

            return function() -- Line: 28; upvalues: ContextActionService (upval), a1 (upval)
                ContextActionService:UnbindCoreAction(a1)
            end
        end,
        v1
    )
end