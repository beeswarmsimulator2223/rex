-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.ScreenRegion.useRegionEntry
-- Decompile time: 4.32 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)

require(script.Parent.ScreenRegion)
require(script.Parent.ScreenRegionKind)

local ScreenRegionContext = (require(script.Parent.ScreenRegionProvider)).ScreenRegionContext
local u25 = 0
local u26 = {isVisible = false, isDismissed = false}

return function(a1, a2) -- Line: 29; upvalues: React (val), ScreenRegionContext (val), u25 (ref), u26 (val)
    local u5 = React.useContext(ScreenRegionContext)
    local u10 = React.useMemo(
        function() -- Line: 31; upvalues: u25 (upval)
            u25 = u25 + 1
            return u25
        end,
        {}
    )
    local v1, u15 = React.useState(u26)
    local useLayoutEffect = React.useLayoutEffect
    local v2 = {u5, a1, u10, a2.kind}

    useLayoutEffect(
        function() -- Line: 37; upvalues: u5 (val), a1 (val), u10 (val), a2 (val), u15 (val)
            if u5 ~= nil and a1 ~= nil then
                u5.register(a1, u10, a2.kind, u15)
                return function() -- Line: 42; upvalues: u5 (upval), a1 (upval), u10 (upval)
                    u5.unregister(a1, u10)
                end
            end

            return nil
        end,
        v2
    )

    local useLayoutEffect_2 = React.useLayoutEffect
    v2 = {
        u5,
        a1,
        u10,
        a2.kind,
        a2.isOpen,
        a2.isMounted,
        a2.claimKey,
        a2.priority,
    }

    useLayoutEffect_2(
        function() -- Line: 50; upvalues: u5 (val), a1 (val), u10 (val), a2 (val)
            if u5 ~= nil and a1 ~= nil then
                u5.update(
                    a1,
                    u10,
                    {
                        isOpen = a2.isOpen,
                        isMounted = a2.isMounted,
                        claimKey = a2.claimKey,
                        priority = a2.priority,
                    }
                )
            end
        end,
        v2
    )

    if u5 ~= nil and a1 ~= nil then
        return v1
    end

    return {isDismissed = false, isVisible = a2.isOpen}
end