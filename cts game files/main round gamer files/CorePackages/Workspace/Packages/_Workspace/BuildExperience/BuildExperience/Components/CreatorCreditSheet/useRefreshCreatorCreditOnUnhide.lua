-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.CreatorCreditSheet.useRefreshCreatorCreditOnUnhide
-- Decompile time: 1.79 ms

local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)

return function(a1, a2)
    -- Line: 12
    -- upvalues: React (val), AppLifecycleObserverService (val)
    -- types: a1: function?, a2: table?
    local v1 = {a2, a1}
    React.useEffect(
        function() -- Line: 16; upvalues: a1 (val), a2 (val), AppLifecycleObserverService (upval)
            if a1 == nil then
                return function() -- Line: 18
                end
            end

            local u9 = (a2 or AppLifecycleObserverService).OnUnhide:Connect(a1)

            return function() -- Line: 22; upvalues: u9 (val)
                u9:Disconnect()
            end
        end,
        v1
    )
end