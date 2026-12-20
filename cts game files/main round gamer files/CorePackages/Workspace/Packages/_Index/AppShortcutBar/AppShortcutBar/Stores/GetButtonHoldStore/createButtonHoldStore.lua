-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBar.AppShortcutBar.Stores.GetButtonHoldStore.createButtonHoldStore
-- Decompile time: 1.90 ms

local Parent = script:FindFirstAncestor("AppShortcutBar").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.FocusNavigationUtils)

return function() -- Line: 21; upvalues: Signals (val), React (val), SignalsReact (val)
    local u3, u4 = Signals.createSignal({})

    local function updateButtonHoldState(a1, a2) -- Line: 24; upvalues: u4 (val)
        u4(function(a1_2) -- Line: 25; upvalues: a1 (val), a2 (val)
            if a1_2[a1] == a2 then
                return a1_2
            end

            local v1 = table.clone(a1_2)
            v1[a1] = a2

            return v1
        end)
    end

    return {
        getButtonHoldState = u3,
        setButtonHoldState = u4,
        useDispatchButtonHoldStarted = function() -- Line: 35; upvalues: React (upval), u4 (val), updateButtonHoldState (val)
            return (React.useCallback(
                function(a1, a2) -- Line: 37; upvalues: u4 (upval)
                    u4(function(a1_2) -- Line: 25; upvalues: a1 (val), a2 (val)
                        if a1_2[a1] == a2 then
                            return a1_2
                        end

                        local v1 = table.clone(a1_2)
                        v1[a1] = a2

                        return v1
                    end)
                end,
                {updateButtonHoldState}
            ))
        end,
        useDispatchButtonHoldEnded = function() -- Line: 45; upvalues: React (upval), u4 (val), updateButtonHoldState (val)
            return (React.useCallback(
                function(a1) -- Line: 46; upvalues: u4 (upval)
                    local v1 = u4
                    local u2 = nil

                    v1(function(a1_2) -- Line: 25; upvalues: a1 (val), u2 (val)
                        if a1_2[a1] == u2 then
                            return a1_2
                        end

                        local v1 = table.clone(a1_2)
                        v1[a1] = u2

                        return v1
                    end)
                end,
                {updateButtonHoldState}
            ))
        end,
        useHeldProgressByEvent = function() -- Line: 52; upvalues: SignalsReact (upval), u3 (val)
            return SignalsReact.useSignalState(u3)
        end,
    }
end