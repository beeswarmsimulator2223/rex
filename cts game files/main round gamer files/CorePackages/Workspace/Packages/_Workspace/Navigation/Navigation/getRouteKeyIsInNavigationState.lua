-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.getRouteKeyIsInNavigationState
-- Decompile time: 0.83 ms

local getRouteKeyIsInNavigationState
require(script.Parent.types)

function getRouteKeyIsInNavigationState(a1, a2)
    -- Line: 6
    -- upvalues: getRouteKeyIsInNavigationState (val)
    -- types: a1: string
    if a2.key == a1 then
        return true
    end

    if a2.routes then
        for k, v in pairs(a2.routes) do
            if getRouteKeyIsInNavigationState(a1, v) then
                return true
            end
        end
    end

    return false
end

return getRouteKeyIsInNavigationState