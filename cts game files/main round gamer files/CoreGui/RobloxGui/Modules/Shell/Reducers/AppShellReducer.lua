-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.Reducers.AppShellReducer
-- Decompile time: 0.63 ms

game:GetService("CorePackages")

local ScreenList = require(script.Parent.ScreenList)

return function(a1, a2) -- Line: 8; upvalues: ScreenList (val)
    return {
        ScreenList = ScreenList(
            (a1 or {}).ScreenList,
            a2
        ),
    }
end