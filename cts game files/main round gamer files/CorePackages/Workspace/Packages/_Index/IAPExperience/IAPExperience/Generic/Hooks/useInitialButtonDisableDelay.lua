-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.Hooks.useInitialButtonDisableDelay
-- Decompile time: 1.38 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens

return function(a1, a2) -- Line: 7; upvalues: useTokens (val), React (val); types: a1: boolean?, a2: number?
    local v1 = useTokens()
    local Time_300 = a2

    if not Time_300 then
        Time_300 = v1.Time.Time_300
    end

    local v2, u11 = React.useState(true)
    local v3 = {Time_300}

    React.useEffect(
        function() -- Line: 13; upvalues: Time_300 (val), u11 (val)
            local u0 = false
            task.delay(
                Time_300,
                function() -- Line: 16; upvalues: u0 (ref), u11 (upval)
                    if not u0 then
                        u11(false)
                    end
                end
            )

            return function() -- Line: 22; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v3
    )

    return a1 or v2
end