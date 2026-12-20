-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.useHasRobloxSubscription
-- Decompile time: 0.64 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck

return function() -- Line: 9; upvalues: FFlagEnableBlackbirdCheck (val), useSelector (val)
    if not FFlagEnableBlackbirdCheck then
        return false
    end

    return useSelector(function(a1) -- Line: 13
        local v1
        local v2 = a1.Users[a1.LocalUserId]

        if not v2 then
            v1 = false
        else
            v1 = true

            if v2.hasRobloxSubscription ~= true then
                v1 = false
            end
        end

        return v1
    end)
end