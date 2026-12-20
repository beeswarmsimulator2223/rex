-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.ExperienceDetails.Hooks.useOptimisticUpdateStatus
-- Decompile time: 4.30 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

return function(a1, a2) -- Line: 11; upvalues: React (val), Signals (val); types: a1: function, a2: function
    local u5 = React.useRef(nil)
    React.useEffect(
        function() -- Line: 18; upvalues: u5 (val)
            return function() -- Line: 19; upvalues: u5 (upval)
                if u5.current then
                    u5.current()
                end
            end
        end,
        {}
    )

    return React.useCallback(
        function(...) -- Line: 27; upvalues: u5 (val), a1 (val), Signals (upval), a2 (val)
            if u5.current then
                u5.current()

                u5.current = nil
            end

            local u9 = a1(...)

            if u9 then
                u5.current = Signals.createEffect(function(a1) -- Line: 39; upvalues: u9 (val), a2 (upval)
                    local v1 = u9(a1)

                    if v1 ~= nil then
                        a2(v1)
                    end
                end)
            end
        end,
        {a1, a2}
    )
end