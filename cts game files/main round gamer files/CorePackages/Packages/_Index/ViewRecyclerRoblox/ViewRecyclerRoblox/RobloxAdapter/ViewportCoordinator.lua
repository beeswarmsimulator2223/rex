-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.ViewportCoordinator
-- Decompile time: 11.66 ms

local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
require(ViewRecyclerRoblox.Parent.ViewRecycler)

local SignalsExperimental = require(ViewRecyclerRoblox.Parent.SignalsExperimental)
local axisMap = require(ViewRecyclerRoblox.RobloxAdapter.axisMap)
local RunService = game:GetService("RunService")
local v1 = {}

local function disconnectAll(a1) -- Line: 34; types: a1: table
    for i, j in a1 do
        j:Disconnect()
    end

    table.clear(a1)
end

function v1.new(a1)
    -- Line: 41
    -- upvalues: axisMap (val), SignalsExperimental (val), RunService (val)
    -- types: a1: table
    local u37
    local axis = a1.axis
    local u3 = a1.activationMargin or 0
    local u5 = a1.retentionMargin or u3

    assert(u3 >= 0, "activationMargin must be non-negative")
    assert(u3 <= u5, "retentionMargin must be at least activationMargin")

    local u21 = nil
    local u22 = {}
    local u23 = {}
    local u24 = {}
    local u25 = nil
    local u26 = false

    local function updateTargetGeometry(a1)
        -- Line: 55
        -- upvalues: u21 (ref), axisMap (upval), axis (val)
        -- types: a1: table
        local v1 = u21

        if v1 ~= nil and a1.target:IsDescendantOf(v1) then
            local v2 = axisMap.mainOf(v1.CanvasPosition, axis)
            local v3 = axisMap.mainOf(v1.AbsolutePosition, axis)
            local v4 = v2 + axisMap.mainOf(a1.target.AbsolutePosition, axis) - v3
            a1.contentStart = v4
            a1.contentEnd = v4 + axisMap.mainOf(a1.target.AbsoluteSize, axis)

            return
        end

        a1.contentStart = nil
        a1.contentEnd = nil
    end

    local function dispatch(a1, a2)
        -- Line: 71
        -- upvalues: SignalsExperimental (upval)
        -- types: a1: table?, a2: table?
        if a1 == nil and a2 == nil then
            return
        end

        SignalsExperimental.batch(function() -- Line: 75; upvalues: a1 (val), a2 (val)
            if a1 ~= nil then
                for i, j in a1 do
                    j.setActive(false)
                end
            end

            if a2 ~= nil then
                for k, n in a2 do
                    n.setActive(true)
                end
            end
        end)
    end

    local function deactivateAll() -- Line: 89; upvalues: u23 (val), SignalsExperimental (upval)
        u22 = nil
        local v1 = nil
        local v2 = nil

        for i, j in u23, v1, v2 do
            if j.active then
                j.active = false
                local u22 = u22 or {}

                table.insert(u22, j)
            end
        end

        if u22 == nil then
            return
        end

        local batch = SignalsExperimental.batch
        local u14 = nil

        batch(function() -- Line: 75; upvalues: u22 (val), u14 (val)
            if u22 ~= nil then
                for i, j in u22 do
                    j.setActive(false)
                end
            end

            if u14 ~= nil then
                for k, n in u14 do
                    n.setActive(true)
                end
            end
        end)
    end

    local function evaluate()
        -- Line: 101
        -- upvalues: u26 (ref), u21 (ref), deactivateAll (val), axisMap (upval), axis (val), u23 (val), u5 (val)
        -- upvalues: u3 (val), SignalsExperimental (upval)
        local contentEnd, contentStart, v1, v2, v3

        if u26 then
            return
        end

        local v4 = u21

        if v4 == nil then
            deactivateAll()
            return
        end

        local v5 = axisMap.mainOf(v4.CanvasPosition, axis)
        local v6 = v5 + axisMap.mainOf(v4.AbsoluteWindowSize, axis)
        u74 = nil
        u62 = nil
        local v7 = nil
        local v8 = nil

        for i, j in u23, v7, v8 do
            v1 = false
            contentStart = j.contentStart
            contentEnd = j.contentEnd

            if contentStart ~= nil and contentEnd ~= nil then
                v2 = if not j.active then u3 else u5
                v3 = false

                if v5 - v2 < contentEnd then
                    v3 = contentStart < v6 + v2
                end

                v1 = v3
            end

            if v1 ~= j.active then
                j.active = v1

                if not v1 then
                    local u74 = u74 or {}
                    table.insert(u74, j)
                else
                    local u62 = u62 or {}
                    table.insert(u62, j)
                end
            end
        end

        if u74 == nil and u62 == nil then
            return
        end

        SignalsExperimental.batch(function() -- Line: 75; upvalues: u74 (val), u62 (val)
            if u74 ~= nil then
                for i, j in u74 do
                    j.setActive(false)
                end
            end

            if u62 ~= nil then
                for k, n in u62 do
                    n.setActive(true)
                end
            end
        end)
    end

    local function scheduleSettledEvaluation(a1)
        -- Line: 141
        -- upvalues: u26 (ref), u24 (val), u25 (ref), RunService (upval), u23 (val), updateTargetGeometry (val)
        -- upvalues: evaluate (val)
        -- types: a1: table?
        if u26 then
            return
        end

        if a1 ~= nil then
            u24[a1] = true
        end

        if u25 ~= nil then
            return
        end

        u25 = RunService.Heartbeat:Connect(function()
            -- Line: 151
            -- upvalues: u25 (upval), u26 (upval), u24 (upval), u23 (upval), updateTargetGeometry (upval)
            -- upvalues: evaluate (upval)
            local v1 = u25
            u25 = nil

            if v1 ~= nil then
                v1:Disconnect()
            end

            if u26 then
                return
            end

            for i in u24 do
                u24[i] = nil

                if u23[i.target] == i then
                    updateTargetGeometry(i)
                end
            end

            evaluate()
        end)
    end

    function u37(a1)
        -- Line: 171
        -- upvalues: u26 (ref), u21 (ref), u22 (val), deactivateAll (val), evaluate (val)
        -- upvalues: scheduleSettledEvaluation (val), u37 (ref), u23 (val), updateTargetGeometry (val)
        if not u26 and a1 ~= u21 then
            local v1 = u22

            for i, j in v1 do
                j:Disconnect()
            end

            table.clear(v1)
            deactivateAll()

            u21 = a1

            if a1 == nil then
                return
            end

            table.insert(u22, ((a1:GetPropertyChangedSignal("CanvasPosition")):Connect(evaluate)))
            table.insert(u22, ((a1:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(scheduleSettledEvaluation)))

            table.insert(
                u22,
                (a1.Destroying:Connect(function() -- Line: 190; upvalues: u37 (upval)
                    u37(nil)
                end))
            )

            for k, n in u23 do
                updateTargetGeometry(n)
            end

            evaluate()
        end
    end

    return {
        setViewport = u37,
        register = function(a1, a2)
            -- Line: 200
            -- upvalues: u26 (ref), u23 (val), SignalsExperimental (upval), u24 (val), u25 (ref), RunService (upval)
            -- upvalues: updateTargetGeometry (val), evaluate (val)
            -- types: a1: userdata, a2: function
            if u26 then
                return function() -- Line: 202
                end
            end

            assert(u23[a1] == nil, "target is already registered")

            local u12 = {active = false, target = a1, setActive = a2}
            u12.connections = {}
            u23[a1] = u12
            local u17 = false

            local function unregister()
                -- Line: 217
                -- upvalues: u17 (ref), u23 (upval), a1 (val), u12 (val), SignalsExperimental (upval)
                if u17 then
                    return
                end

                u17 = true

                if u23[a1] ~= u12 then
                    return
                end

                u23[a1] = nil
                local connections = u12.connections

                for i, j in connections do
                    j:Disconnect()
                end

                table.clear(connections)

                if u12.active then
                    u12.active = false
                    local u29 = {u12}

                    if u29 == nil then
                        return
                    end

                    local batch = SignalsExperimental.batch
                    local u33 = nil

                    batch(function() -- Line: 75; upvalues: u29 (val), u33 (val)
                        if u29 ~= nil then
                            for i, j in u29 do
                                j.setActive(false)
                            end
                        end

                        if u33 ~= nil then
                            for k, n in u33 do
                                n.setActive(true)
                            end
                        end
                    end)
                end
            end

            local function updateGeometry()
                -- Line: 233
                -- upvalues: u12 (val), u26 (upval), u24 (upval), u25 (upval), RunService (upval), u23 (upval)
                -- upvalues: updateTargetGeometry (upval), evaluate (upval)
                if u26 then
                    return
                end

                if u12 ~= nil then
                    u24[u12] = true
                end

                if u25 ~= nil then
                    return
                end

                u25 = RunService.Heartbeat:Connect(function()
                    -- Line: 151
                    -- upvalues: u25 (upval), u26 (upval), u24 (upval), u23 (upval), updateTargetGeometry (upval)
                    -- upvalues: evaluate (upval)
                    local v1 = u25
                    u25 = nil

                    if v1 ~= nil then
                        v1:Disconnect()
                    end

                    if u26 then
                        return
                    end

                    for i in u24 do
                        u24[i] = nil

                        if u23[i.target] == i then
                            updateTargetGeometry(i)
                        end
                    end

                    evaluate()
                end)
            end

            table.insert(u12.connections, ((a1:GetPropertyChangedSignal("AbsolutePosition")):Connect(updateGeometry)))
            table.insert(u12.connections, ((a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(updateGeometry)))
            table.insert(u12.connections, (a1.Destroying:Connect(unregister)))
            updateTargetGeometry(u12)
            evaluate()

            return unregister
        end,
        destroy = function()
            -- Line: 244
            -- upvalues: u26 (ref), u25 (ref), u24 (val), u22 (val), u23 (val), u21 (ref), SignalsExperimental (upval)
            local connections

            if u26 then
                return
            end

            u26 = true

            if u25 ~= nil then
                u25:Disconnect()

                u25 = nil
            end

            table.clear(u24)

            local v1 = u22

            for i, j in v1 do
                j:Disconnect()
            end

            table.clear(v1)

            u68 = nil
            local v2 = nil
            local v3 = nil

            for k, n in u23, v2, v3 do
                u23[k] = nil
                connections = n.connections

                for m, i5 in connections do
                    i5:Disconnect()
                end

                table.clear(connections)

                if n.active then
                    n.active = false
                    local u68 = u68 or {}

                    table.insert(u68, n)
                end
            end

            u21 = nil

            if u68 == nil then
                return
            end

            local batch = SignalsExperimental.batch
            local u41 = nil

            batch(function() -- Line: 75; upvalues: u68 (val), u41 (val)
                if u68 ~= nil then
                    for i, j in u68 do
                        j.setActive(false)
                    end
                end

                if u41 ~= nil then
                    for k, n in u41 do
                        n.setActive(true)
                    end
                end
            end)
        end,
    }
end

return v1