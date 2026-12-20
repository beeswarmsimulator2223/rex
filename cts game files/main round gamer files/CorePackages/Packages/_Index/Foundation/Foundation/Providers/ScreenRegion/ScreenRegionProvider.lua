-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.ScreenRegion.ScreenRegionProvider
-- Decompile time: 4.69 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)

require(script.Parent.ScreenRegion)
require(script.Parent.ScreenRegionKind)

local regionPolicies = require(script.Parent.regionPolicies)
local resolveRegion = require(script.Parent.resolveRegion)
local u31 = React.createContext(nil)

local function createManager(a1) -- Line: 53; upvalues: resolveRegion (val); types: a1: table
    local u1 = {}
    local u2 = 0

    local function recompute(a1_2) -- Line: 57; upvalues: u1 (val), a1 (val), resolveRegion (upval)
        local v1 = u1[a1_2]
        local v2 = a1[a1_2]

        if v1 ~= nil and v2 ~= nil then
            local v3
            local v4 = {}

            for i, j in v1 do
                table.insert(v4, j)
            end

            local v5 = resolveRegion(v4, v2)

            for k in v5.dismissed do
                v1[k].isDismissed = true
            end

            local v6 = nil
            local v7 = nil

            for n, m in v1, v6, v7 do
                v3 = {isVisible = v5.visible[n] == true, isDismissed = m.isDismissed}

                if v3.isVisible ~= m.state.isVisible
                    or v3.isDismissed ~= m.state.isDismissed then
                    m.state = v3
                    m.onChange(v3)
                end
            end
        end
    end

    return {
        register = function(a1, a2, a3, a4) -- Line: 85; upvalues: u1 (val); types: a2: number, a4: function
            local v1 = u1[a1] or {}
            u1[a1] = v1
            v1[a2] = {
                isOpen = false,
                isMounted = false,
                isDismissed = false,
                id = a2,
                kind = a3,
                onChange = a4,
                state = {isVisible = false, isDismissed = false},
            }
        end,
        update = function(a1, a2, a3)
            -- Line: 104
            -- upvalues: u1 (val), u2 (ref), recompute (val)
            -- types: a2: number, a3: table
            local v1
            local v2 = u1[a1]

            if (if not v2 then nil else v2[a2]) == nil then
                return
            end

            if not a3.isOpen then
                v1.claimedAt = nil
                v1.isDismissed = false
            elseif not v1.isOpen or v1.claimKey ~= a3.claimKey then
                u2 = u2 + 1
                v1.claimedAt = u2
            end

            v1.isOpen = a3.isOpen
            v1.isMounted = a3.isMounted
            v1.claimKey = a3.claimKey
            v1.priority = a3.priority

            recompute(a1)
        end,
        unregister = function(a1, a2) -- Line: 127; upvalues: u1 (val), recompute (val); types: a2: number
            local v1 = u1[a1]

            if v1 and v1[a2] then
                v1[a2] = nil
                recompute(a1)
            end
        end,
    }
end

return {
    ScreenRegionProvider = function(a1)
        -- Line: 142
        -- upvalues: React (val), createManager (val), regionPolicies (val), u31 (val)
        -- types: a1: table
        return React.createElement(
            u31.Provider,
            {
                value = React.useMemo(
                    function() -- Line: 143; upvalues: createManager (upval), regionPolicies (upval)
                        return (createManager(regionPolicies))
                    end,
                    {}
                ),
            },
            a1.children
        )
    end,
    ScreenRegionContext = u31,
    createManager = createManager,
}