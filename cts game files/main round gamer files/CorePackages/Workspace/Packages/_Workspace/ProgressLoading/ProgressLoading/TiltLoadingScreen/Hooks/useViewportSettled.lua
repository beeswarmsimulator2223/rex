-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.TiltLoadingScreen.Hooks.useViewportSettled
-- Decompile time: 1.11 ms

local Parent_2 = (script:FindFirstAncestor("TiltLoadingScreen")).Parent.Parent
local React = require(Parent_2.React)

return function(a1) -- Line: 9; upvalues: React (val); types: a1: userdata
    local v1, u5 = React.useState(false)
    local useEffect = React.useEffect
    local v2 = {a1.X, a1.Y}

    useEffect(
        function() -- Line: 12; upvalues: u5 (val)
            u5(false)

            local u6 = task.delay(
                0.1,
                function() -- Line: 14; upvalues: u5 (upval)
                    u5(true)
                end
            )

            return function() -- Line: 17; upvalues: u6 (val)
                pcall(task.cancel, u6)
            end
        end,
        v2
    )

    return v1
end