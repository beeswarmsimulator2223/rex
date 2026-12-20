-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.VerticalPager.createPagerStore
-- Decompile time: 6.03 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)
local SignalsExperimental = require(Parent.SignalsExperimental)
local snapMath = require(script.Parent.snapMath)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed

return function()
    -- Line: 64
    -- upvalues: createSignal (val), createComputed (val), snapMath (val), Cryo (val), SignalsExperimental (val)
    local u2, u3 = createSignal({})
    local u6, u7 = createSignal(1)

    return {
        getItems = u2,
        getCount = createComputed(function(a1) -- Line: 68; upvalues: u2 (val)
            return #u2(a1)
        end),
        getCurrentIndex = u6,
        getCurrentItem = createComputed(function(a1) -- Line: 72; upvalues: u2 (val), u6 (val)
            return u2(a1)[u6(a1)]
        end),
        addItems = function(a1) -- Line: 91; upvalues: u3 (val), Cryo (upval), u2 (val); types: a1: table
            if #a1 == 0 then
                return
            end

            u3((Cryo.List.join(u2(false), a1)))
        end,
        addItemAt = function(a1, a2)
            -- Line: 100
            -- upvalues: u2 (val), SignalsExperimental (upval), u3 (val), u6 (val), u7 (val), snapMath (upval)
            -- types: a1: number, a2: userdata
            local v1 = u2(false)
            local u5 = #v1
            local u10 = math.clamp(a1, 1, u5 + 1)
            local u13 = table.clone(v1)

            table.insert(u13, u10, a2)

            SignalsExperimental.batch(function()
                -- Line: 110
                -- upvalues: u3 (upval), u13 (val), u5 (val), u6 (upval), u10 (val), u7 (upval), snapMath (upval)
                u3(u13)

                if u5 > 0 then
                    local v1 = u6(false)

                    if u10 <= v1 then
                        u7(snapMath.clampIndex(v1 + 1, #u13))
                    end
                end
            end)
        end,
        removeItem = function(a1)
            -- Line: 123
            -- upvalues: u2 (val), SignalsExperimental (upval), u3 (val), u7 (val), snapMath (upval), u6 (val)
            -- types: a1: number
            local v1 = u2(false)

            if not (a1 < 1) and not (#v1 < a1) then
                local u8 = table.clone(v1)
                table.remove(u8, a1)

                SignalsExperimental.batch(function()
                    -- Line: 135
                    -- upvalues: u3 (upval), u8 (val), u7 (upval), snapMath (upval), u6 (upval), a1 (val)
                    u3(u8)
                    u7(snapMath.reindexAfterRemoval(u6(false), a1, #u8))
                end)
            end
        end,
        setItems = function(a1)
            -- Line: 143
            -- upvalues: SignalsExperimental (upval), u3 (val), u7 (val), snapMath (upval), u6 (val)
            -- types: a1: table
            SignalsExperimental.batch(function()
                -- Line: 144
                -- upvalues: u3 (upval), a1 (val), u7 (upval), snapMath (upval), u6 (upval)
                u3(table.clone(a1))
                u7(snapMath.clampIndex(u6(false), #a1))
            end)
        end,
        reset = function() -- Line: 151; upvalues: SignalsExperimental (upval), u3 (val), u7 (val)
            SignalsExperimental.batch(function() -- Line: 152; upvalues: u3 (upval), u7 (upval)
                u3({})
                u7(1)
            end)
        end,
        nextItem = function() -- Line: 81; upvalues: u6 (val), u7 (val), snapMath (upval), u2 (val)
            local v1 = u6(false) + 1
            u7(snapMath.clampIndex(v1, #u2(false)))
        end,
        previousItem = function() -- Line: 85; upvalues: u6 (val), u7 (val), snapMath (upval), u2 (val)
            local v1 = u6(false) - 1
            u7(snapMath.clampIndex(v1, #u2(false)))
        end,
        goToItem = function(a1) -- Line: 77; upvalues: u7 (val), snapMath (upval), u2 (val); types: a1: number
            u7(snapMath.clampIndex(a1, #u2(false)))
        end,
        dispose = function() -- Line: 158
        end,
    }
end