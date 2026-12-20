-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Hooks.useAutoFocusTextBoxOnMount
-- Decompile time: 1.52 ms

local Parent = (script:FindFirstAncestor("CurrencyTransfers")).Parent
local React = require(Parent.React)

return function(a1, a2) -- Line: 7; upvalues: React (val); types: a1: function?, a2: number?
    local u5 = React.useRef(false)
    return React.useCallback(
        function(a1_2) -- Line: 10; upvalues: a1 (val), u5 (val), a2 (val); types: a1_2: userdata?
            if a1 then
                a1(a1_2)
            end

            if a1_2 and not u5.current then
                u5.current = true
                task.spawn(function() -- Line: 17; upvalues: a2 (upval), a1_2 (val)
                    task.wait(a2 or 0.05)

                    if a1_2 and a1_2.Parent then
                        a1_2:CaptureFocus()
                    end
                end)
            end
        end,
        {a1, a2}
    )
end