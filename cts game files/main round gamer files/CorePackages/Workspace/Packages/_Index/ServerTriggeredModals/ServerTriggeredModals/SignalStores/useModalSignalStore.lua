-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SignalStores.useModalSignalStore
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("ServerTriggeredModals")).Parent
local React = require(Parent.React)
local getModalSignalStore = require(script.Parent.getModalSignalStore)

return function() -- Line: 8; upvalues: React (val), getModalSignalStore (val)
    return React.useMemo(
        function() -- Line: 9; upvalues: getModalSignalStore (upval)
            return getModalSignalStore(false)
        end,
        {}
    )
end