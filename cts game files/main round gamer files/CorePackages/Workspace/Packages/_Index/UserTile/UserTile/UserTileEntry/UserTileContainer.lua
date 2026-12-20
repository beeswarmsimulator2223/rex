-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserTile.UserTile.UserTileEntry.UserTileContainer
-- Decompile time: 2.34 ms

local UserTile_2 = script:FindFirstAncestor("UserTile")
local Parent = UserTile_2.Parent
local React = require(Parent.React)

require(Parent.Foundation)

local Cryo = require(Parent.Cryo)
local DataHydration = require(Parent.DataHydration)
local useSignalState = require(Parent.SignalsReact).useSignalState
local Signals = require(Parent.Signals)
local UserTile = require(UserTile_2.Components.UserTile)

require(script.Parent.Parent.Enums.LayoutMode)

local u39 = DataHydration.TrustedConnections.TrustedConnectionsStore.get()

return function(a1)
    -- Line: 44
    -- upvalues: React (val), Signals (val), u39 (val), useSignalState (val), Cryo (val), UserTile (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.userId}
    local u11 = useSignalState(
        (useMemo(
            function() -- Line: 46; upvalues: Signals (upval), a1 (val), u39 (upval)
                return Signals.createComputed(function(a1_2) -- Line: 47; upvalues: a1 (upval), u39 (upval)
                    if a1.userId and a1.userId ~= "" then
                        return (u39.getIsTrustedConnection(a1.userId).data(a1_2))
                    end

                    return nil
                end)
            end,
            v1
        ))
    )

    return (React.createElement(
        UserTile,
        (React.useMemo(
            function() -- Line: 57; upvalues: Cryo (upval), a1 (val), u11 (ref)
                return Cryo.Dictionary.join(
                    a1 or {},
                    {isTrustedConnection = u11}
                )
            end,
            {a1, u11}
        ))
    ))
end