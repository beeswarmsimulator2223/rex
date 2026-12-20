-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.FocusNavigation.useSduiFocusActivation
-- Decompile time: 1.51 ms

local Parent = (script:FindFirstAncestor("SduiSharedUtilities")).Parent
local React = require(Parent.React)
local getSduiFocusActivationStore = require(script.Parent.getSduiFocusActivationStore)

return function(a1, a2)
    -- Line: 10
    -- upvalues: React (val), getSduiFocusActivationStore (val)
    -- types: a1: string?, a2: function?
    local v1 = {a1, a2}
    React.useEffect(
        function() -- Line: 11; upvalues: a1 (val), a2 (val), getSduiFocusActivationStore (upval)
            if a1 ~= nil and a2 ~= nil then
                return getSduiFocusActivationStore().register(a1, a2)
            end
        end,
        v1
    )
end