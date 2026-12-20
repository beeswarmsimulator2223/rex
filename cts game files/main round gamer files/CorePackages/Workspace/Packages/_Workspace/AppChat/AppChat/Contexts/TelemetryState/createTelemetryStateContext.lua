-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Contexts.TelemetryState.createTelemetryStateContext
-- Decompile time: 3.23 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)

return function(a1) -- Line: 18; upvalues: React (val), Cryo (val)
    local u6 = React.createContext({
        get = function() -- Line: 20; upvalues: Cryo (upval), a1 (val)
            return Cryo.Dictionary.union(
                {},
                a1
            )
        end,
        set = function() -- Line: 23
        end,
    })
    return {
        Provider = u6.Provider,
        useClearState = function() -- Line: 28; upvalues: React (upval), u6 (val), a1 (val)
            local set = React.useContext(u6).set
            return React.useCallback(
                function() -- Line: 30; upvalues: set (val), a1 (upval)
                    set(a1)
                end,
                {set}
            )
        end,
        useGetState = function() -- Line: 34; upvalues: React (upval), u6 (val)
            return React.useContext(u6).get
        end,
        useMergeState = function() -- Line: 37; upvalues: React (upval), u6 (val), Cryo (upval)
            local set = React.useContext(u6).set
            return React.useCallback(
                function(a1) -- Line: 39; upvalues: set (val), Cryo (upval); types: a1: userdata
                    set(function(a1_2) -- Line: 40; upvalues: Cryo (upval), a1 (val)
                        return Cryo.Dictionary.join(a1_2, a1)
                    end)
                end,
                {set}
            )
        end,
        useSetState = function() -- Line: 45; upvalues: React (upval), u6 (val)
            return React.useContext(u6).set
        end,
    }
end