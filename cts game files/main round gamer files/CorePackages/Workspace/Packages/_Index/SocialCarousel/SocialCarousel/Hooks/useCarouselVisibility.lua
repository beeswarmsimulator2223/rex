-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Hooks.useCarouselVisibility
-- Decompile time: 1.88 ms

local Parent = script:FindFirstAncestor("SocialCarousel").Parent
local React = require(Parent.React)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local useNavigationFocus = require(Parent.Navigation).useNavigationFocus
local FFlagEnableOnScreenAPIIntegration = require(Parent.SharedFlags).FFlagEnableOnScreenAPIIntegration
local useIsRouteOnScreen = if not FFlagEnableOnScreenAPIIntegration then
    nil
else
    require(Parent.RobloxAppNavigation).useIsRouteOnScreen
local useScreenSize = RobloxAppHooks.useScreenSize

return function(a1, a2)
    -- Line: 17
    -- upvalues: FFlagEnableOnScreenAPIIntegration (val), useIsRouteOnScreen (val), useNavigationFocus (val)
    -- upvalues: useScreenSize (val), React (val)
    -- types: a1: boolean, a2: table?
    local u6 = if not FFlagEnableOnScreenAPIIntegration then useNavigationFocus() else useIsRouteOnScreen()
    local u8 = useScreenSize()

    return React.useCallback(
        function() -- Line: 21; upvalues: a1 (val), u6 (val), a2 (val), u8 (val)
            if a1 and u6 then
                local current

                if not (if not a2 then nil else a2.current) then
                    return false
                end

                local Y = current.AbsolutePosition.Y
                local v1 = Y + current.AbsoluteSize.Y
                local v2 = false

                if v1 > 0 then
                    v2 = Y < u8.Y
                end

                return v2
            end

            return false
        end,
        {a2, a1, u6, u8}
    )
end