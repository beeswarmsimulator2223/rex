-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Elevation.useElevation
-- Decompile time: 1.96 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Enums.ElevationLayer)

local ElevationProvider = require(script.Parent.ElevationProvider)
require(script.Parent.elevation)

local useElevationManager = ElevationProvider.useElevationManager
local useOwnerToken = ElevationProvider.useOwnerToken

return function(a1, a2)
    -- Line: 20
    -- upvalues: useElevationManager (val), useOwnerToken (val), React (val)
    -- types: a2: table
    local u3 = useElevationManager()
    local u5 = useOwnerToken()
    local useMemo = React.useMemo
    local v1 = {a1, u5, u3, a2.stackAboveOwner}
    local u14 = useMemo(
        function() -- Line: 25; upvalues: u5 (val), a1 (val), a2 (val), u3 (val)
            local v1 = false

            if u5 ~= nil then
                v1 = u5.layer == a1
            end

            if not a2.stackAboveOwner then
                return u3.acquire(
                    a1,
                    {reserve = v1}
                )
            end

            if not u5 then
                return u3.acquire(
                    a1,
                    {reserve = false}
                )
            end

            if v1 then
                return u3.acquire(
                    a1,
                    {reserve = true, owner = u5}
                )
            end

            return {index = -1, layer = a1, zIndex = u5.zIndex + 1}
        end,
        v1
    )
    local useEffect = React.useEffect
    local v2 = {a1, u14.index}

    useEffect(
        function() -- Line: 57; upvalues: u14 (val), u3 (val), a1 (val)
            return function() -- Line: 58; upvalues: u14 (upval), u3 (upval), a1 (upval)
                if u14.index ~= nil and 0 <= u14.index then
                    u3.releaseIfTop(a1, u14.index)
                end
            end
        end,
        v2
    )

    return u14
end