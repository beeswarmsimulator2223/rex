-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Hooks.useSelectorSignal
-- Decompile time: 4.55 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore

local function u18(a1, a2) -- Line: 16
    return a1 == a2
end

return function(a1, a2)
    -- Line: 20
    -- upvalues: useStore (val), React (val), Signals (val), u18 (val)
    -- types: a1: function, a2: function?
    local u3 = useStore()
    local u6 = u3:getState()
    local u11, u12 = React.useMemo(
        function() -- Line: 24; upvalues: Signals (upval), u6 (val)
            return Signals.createSignal(u6)
        end,
        {}
    )
    local v1 = {u3}

    React.useEffect(
        function() -- Line: 28; upvalues: u3 (val), u12 (val)
            u12((u3:getState()))

            local u12_2 = u3.changed:connect(u12)

            return function() -- Line: 32; upvalues: u12_2 (val)
                u12_2:disconnect()
            end
        end,
        v1
    )

    return React.useMemo(
        function() -- Line: 37; upvalues: Signals (upval), a1 (val), u11 (val), a2 (val), u18 (upval)
            return Signals.createComputed(
                function(a1_2) -- Line: 38; upvalues: a1 (upval), u11 (upval)
                    return a1(u11(a1_2))
                end,
                a2 or u18
            )
        end,
        {u11, a1, a2}
    )
end