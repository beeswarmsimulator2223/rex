-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Elevation.ElevationProvider
-- Decompile time: 4.71 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local elevation = require(script.Parent.elevation)
local ElevationLayer = require(Foundation.Enums.ElevationLayer)
local u20 = React.createContext(nil)
local u23 = React.createContext(nil)

return {
    ElevationProvider = function(a1)
        -- Line: 24
        -- upvalues: React (val), ElevationLayer (val), elevation (val), u20 (val)
        -- types: a1: table
        local u22 = React.useRef({
            [ElevationLayer.Popover] = 0,
            [ElevationLayer.Floating] = 0,
            [ElevationLayer.Drawer] = 0,
            [ElevationLayer.Sheet] = 0,
            [ElevationLayer.Dialog] = 0,
            [ElevationLayer.Notification] = 0,
        })
        return React.createElement(
            u20.Provider,
            {
                value = React.useMemo(
                    function() -- Line: 34; upvalues: elevation (upval), u22 (val)
                        return {
                            acquire = function(a1, a2) -- Line: 36; upvalues: elevation (upval), u22 (upval); types: a2: table
                                local start
                                local v1 = elevation.ELEVATION_LAYERS[a1]
                                local v2 = -1
                                local v3 = true

                                if a2.owner then
                                    start = a2.owner.zIndex + 1
                                    v3 = a2.owner.zIndex <= v1.finish
                                elseif not a2.reserve then
                                    start = v1.start
                                else
                                    local v4 = u22.current[a1] or 0
                                    start = v1.start + (v4 + 1) * v1.step
                                    u22.current[a1] = v4 + 1
                                    v2 = v4
                                end

                                if v3 and v1.finish < start then
                                    warn(string.format("Layer '%s' capacity exceeded (%d/%d). Capping zIndex at %d.", tostring(a1), start, v1.finish, v1.finish))

                                    start = v1.finish
                                end

                                return {layer = a1, index = v2, zIndex = start}
                            end,
                            peek = function(a1) -- Line: 69; upvalues: u22 (upval)
                                return u22.current[a1] or 0
                            end,
                            releaseIfTop = function(a1, a2) -- Line: 72; upvalues: u22 (upval); types: a2: number
                                local v1 = u22.current[a1] or 0

                                if a2 ~= nil and a2 >= 0 and a2 == v1 - 1 then
                                    u22.current[a1] = v1 - 1
                                end
                            end,
                        }
                    end,
                    {}
                ),
            },
            a1.children
        )
    end,
    ElevationOwnerScope = function(a1) -- Line: 87; upvalues: React (val), u23 (val)
        return React.createElement(
            u23.Provider,
            {value = a1.owner},
            a1.children
        )
    end,
    useElevationManager = function() -- Line: 91; upvalues: React (val), u20 (val)
        local v1 = React.useContext(u20)

        if not v1 then
            error("useElevationManager must be used under <ElevationProvider>")
        end

        return v1
    end,
    useOwnerToken = function() -- Line: 101; upvalues: React (val), u23 (val)
        return (React.useContext(u23))
    end,
}