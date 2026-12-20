-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Hooks.useAppLifecycleCallbacks
-- Decompile time: 1.28 ms

local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local Parent = (script:FindFirstAncestor("GameJoinCard")).Parent
local React = require(Parent.React)

return function(a1, a2, a3)
    -- Line: 13
    -- upvalues: AppLifecycleObserverService (val), React (val)
    -- types: a1: function?, a2: function?, a3: table?
    local u4 = a3

    if not u4 then
        u4 = AppLifecycleObserverService
    end

    local v1 = {a1, u4}
    React.useEffect(
        function() -- Line: 20; upvalues: a1 (val), u4 (val)
            if a1 == nil then
                return nil
            end

            local u7 = u4.OnHide:Connect(a1)

            return function() -- Line: 25; upvalues: u7 (val)
                u7:Disconnect()
            end
        end,
        v1
    )

    v1 = {a2, u4}
    React.useEffect(
        function() -- Line: 30; upvalues: a2 (val), u4 (val)
            if a2 == nil then
                return nil
            end

            local u7 = u4.OnUnhide:Connect(a2)

            return function() -- Line: 35; upvalues: u7 (val)
                u7:Disconnect()
            end
        end,
        v1
    )
end