-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.HostMeasurement
-- Decompile time: 23.55 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact08
local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")

require(ViewRecyclerRoblox.Parent.ViewRecycler)

local MeasurementBatcher = require(ViewRecyclerRoblox.RobloxAdapter.MeasurementBatcher)
local Measurer = require(ViewRecyclerRoblox.RobloxAdapter.Measurer)
local axisMap = require(ViewRecyclerRoblox.RobloxAdapter.axisMap)
local RunService = game:GetService("RunService")

return {
    new = function(a1)
        -- Line: 95
        -- upvalues: FFlagViewRecyclerReact084 (val), axisMap (val), RunService (val), FFlagViewRecyclerReact08 (val)
        -- upvalues: MeasurementBatcher (val), Measurer (val)
        -- types: a1: table
        local deliver, disconnect, measureNow, scheduleRead, u26
        local axis = a1.axis
        local u2 = {}
        local u3 = 0
        local u4 = false
        local u5 = true
        local u6 = nil
        local u7 = 0
        local u48 = nil

        if not FFlagViewRecyclerReact084 then
            u26 = nil
            deliver = nil
            measureNow = nil
            scheduleRead = nil
            disconnect = nil
            u48 = nil

            if not FFlagViewRecyclerReact08 then
                u48 = MeasurementBatcher.new(a1.onItemMeasurements)
            else
                u26 = nil

                function deliver() -- Line: 198; upvalues: u26 (ref), u4 (ref), a1 (val)
                    local v1 = u26

                    if not u4 and v1 ~= nil then
                        u26 = nil
                        a1.onItemMeasurements(v1)

                        return v1
                    end

                    return nil
                end

                local function queue_2(a1) -- Line: 208; upvalues: u26 (ref), deliver (ref)
                    local u2 = u26

                    if u2 == nil then
                        u2 = {}
                        u26 = u2

                        task.defer(function() -- Line: 213; upvalues: u26 (upval), u2 (ref), deliver (upval)
                            if u26 == u2 then
                                deliver()
                            end
                        end)
                    end

                    table.insert(u2, a1)
                end

                local function reportedState_2(a1) -- Line: 222; upvalues: u2 (val); types: a1: table
                    if u2[a1.itemView] == a1 and not a1.paused then
                        return a1.state
                    end

                    return nil
                end

                local function publish_2(a1, a2)
                    -- Line: 227
                    -- upvalues: axisMap (upval), axis (ref), queue_2 (ref)
                    -- types: a1: table
                    if a2.assignment ~= a1.renderedAssignment then
                        return false
                    end

                    local host = a1.host

                    if (axisMap.crossOf(host.AbsoluteSize, axis)) <= 0 then
                        return true
                    end

                    local v1 = axisMap.mainOf(host.AbsoluteSize, axis)

                    if a1.lastPublishedState ~= a2 or a1.lastPublishedLength ~= v1 then
                        a1.lastPublishedState = a2
                        a1.lastPublishedLength = v1

                        queue_2({itemView = a1.itemView, state = a2, length = v1})
                    end

                    return true
                end

                function measureNow(a1)
                    -- Line: 251
                    -- upvalues: reportedState_2 (ref), publish_2 (ref)
                    -- types: a1: table
                    local v1 = reportedState_2(a1)

                    if v1 ~= nil then
                        publish_2(a1, v1)
                    end
                end

                function scheduleRead(a1)
                    -- Line: 258
                    -- upvalues: reportedState_2 (ref), RunService (upval), publish_2 (ref), scheduleRead (ref)
                    -- types: a1: table
                    local u3 = reportedState_2(a1)

                    if u3 ~= nil and a1.pendingReads[u3] == nil then
                        a1.pendingReads[u3] = (RunService.Heartbeat:Once(function()
                            -- Line: 263
                            -- upvalues: a1 (val), u3 (val), reportedState_2 (upval), publish_2 (upval)
                            -- upvalues: scheduleRead (upval)
                            a1.pendingReads[u3] = nil

                            if (reportedState_2(a1)) == u3 and not publish_2(a1, u3) then
                                scheduleRead(a1)
                            end
                        end))
                    end
                end

                function disconnect(a1) -- Line: 271; types: a1: table
                    a1.sizeConnection:Disconnect()

                    for i, j in a1.pendingReads do
                        j:Disconnect()
                    end

                    table.clear(a1.pendingReads)
                end
            end
        else
            u26 = nil

            function deliver() -- Line: 111; upvalues: u26 (ref), u4 (ref), a1 (val)
                local v1 = u26

                if not u4 and v1 ~= nil then
                    u26 = nil
                    a1.onItemMeasurements(v1)

                    return v1
                end

                return nil
            end

            local function queue(a1) -- Line: 121; upvalues: u26 (ref), deliver (ref)
                local u2 = u26

                if u2 == nil then
                    u2 = {}
                    u26 = u2

                    task.defer(function() -- Line: 126; upvalues: u26 (upval), u2 (ref), deliver (upval)
                        if u26 == u2 then
                            deliver()
                        end
                    end)
                end

                table.insert(u2, a1)
            end

            local function reportedState(a1) -- Line: 135; upvalues: u2 (val); types: a1: table
                if u2[a1.itemView] == a1 and not a1.paused then
                    return a1.state
                end

                return nil
            end

            local function publish(a1, a2)
                -- Line: 140
                -- upvalues: axisMap (upval), axis (ref), queue (ref)
                -- types: a1: table
                if a2.assignment ~= a1.renderedAssignment then
                    return false
                end

                local host = a1.host

                if (axisMap.crossOf(host.AbsoluteSize, axis)) <= 0 then
                    return true
                end

                local v1 = axisMap.mainOf(host.AbsoluteSize, axis)

                if a1.lastPublishedState ~= a2 or a1.lastPublishedLength ~= v1 then
                    a1.lastPublishedState = a2
                    a1.lastPublishedLength = v1

                    queue({itemView = a1.itemView, state = a2, length = v1})
                end

                return true
            end

            function measureNow(a1) -- Line: 164; upvalues: reportedState (ref), publish (ref); types: a1: table
                local v1 = reportedState(a1)

                if v1 ~= nil then
                    publish(a1, v1)
                end
            end

            function scheduleRead(a1)
                -- Line: 171
                -- upvalues: reportedState (ref), RunService (upval), publish (ref), scheduleRead (ref)
                -- types: a1: table
                local u3 = reportedState(a1)

                if u3 ~= nil and a1.pendingReads[u3] == nil then
                    a1.pendingReads[u3] = (RunService.Heartbeat:Once(function()
                        -- Line: 176
                        -- upvalues: a1 (val), u3 (val), reportedState (upval), publish (upval), scheduleRead (upval)
                        a1.pendingReads[u3] = nil

                        if (reportedState(a1)) == u3 and not publish(a1, u3) then
                            scheduleRead(a1)
                        end
                    end))
                end
            end

            function disconnect(a1) -- Line: 184; types: a1: table
                a1.sizeConnection:Disconnect()

                for i, j in a1.pendingReads do
                    j:Disconnect()
                end

                table.clear(a1.pendingReads)
            end
        end

        local function measureRounds()
            -- Line: 283
            -- upvalues: u4 (ref), a1 (val), u5 (ref), u2 (val), u7 (ref), FFlagViewRecyclerReact084 (upval)
            -- upvalues: measureNow (ref), FFlagViewRecyclerReact08 (upval), deliver (ref), u48 (ref)
            local flush, v1

            for i = 1, 4 do
                if u4 then
                    return
                end

                if a1.isUnchanged() and not u5 then
                    return
                end

                u5 = false

                for j, k in u2 do
                    u7 = u7 + 1

                    if FFlagViewRecyclerReact084 then
                        measureNow(k)
                    elseif not FFlagViewRecyclerReact08 then
                        k.measurer.measureNow()
                    else
                        measureNow(k)
                    end
                end

                flush = if not FFlagViewRecyclerReact084 then
                    if not FFlagViewRecyclerReact08 then u48.flush else deliver
                else
                    deliver
                v1 = false

                for n, m in flush() or {} do
                    if m.length ~= m.state.itemLayout.length then
                        v1 = true
                        break
                    end
                end

                if not v1 then
                    return
                end
            end
        end

        local function measureBeforePaint() -- Line: 324; upvalues: measureRounds (val), u4 (ref), u2 (val), u5 (ref)
            local assignment
            measureRounds()

            if u4 then
                return
            end

            for i, j in u2 do
                assignment = j.state.assignment

                if j.renderedAssignment ~= assignment then
                    j.renderedAssignment = assignment
                    u5 = true
                end
            end
        end

        local function syncConnection()
            -- Line: 340
            -- upvalues: u4 (ref), u3 (ref), u6 (ref), u5 (ref), RunService (upval), measureBeforePaint (val)
            local v1 = not u4 and u3 > 0

            if v1 and u6 == nil then
                u5 = true
                u6 = RunService.PreRender:Connect(measureBeforePaint)

                return
            end

            if not v1 and u6 ~= nil then
                u6:Disconnect()

                u6 = nil
            end
        end

        local function stop(a1)
            -- Line: 351
            -- upvalues: u2 (val), u3 (ref), FFlagViewRecyclerReact084 (upval), disconnect (ref)
            -- upvalues: FFlagViewRecyclerReact08 (upval), u4 (ref), u6 (ref), u5 (ref), RunService (upval)
            -- upvalues: measureBeforePaint (val)
            -- types: a1: userdata
            local v1 = u2[a1]

            if v1 ~= nil then
                u2[a1] = nil
                u3 = u3 - 1

                if FFlagViewRecyclerReact084 then
                    disconnect(v1)
                elseif not FFlagViewRecyclerReact08 then
                    v1.measurer.disconnect()
                else
                    disconnect(v1)
                end

                local v2 = not u4 and u3 > 0

                if v2 and u6 == nil then
                    u5 = true
                    u6 = RunService.PreRender:Connect(measureBeforePaint)

                    return
                end

                if not v2 and u6 ~= nil then
                    u6:Disconnect()

                    u6 = nil
                end
            end
        end

        local function setState(a1, a2)
            -- Line: 370
            -- upvalues: FFlagViewRecyclerReact084 (upval), scheduleRead (ref), FFlagViewRecyclerReact08 (upval)
            -- types: a1: table
            a1.state = a2

            if FFlagViewRecyclerReact084 or FFlagViewRecyclerReact08 then
                scheduleRead(a1)
                return
            end

            a1.measurer.scheduleSettle()
        end

        local function measure(a1, a2, a3)
            -- Line: 384
            -- upvalues: u4 (ref), u2 (val), u3 (ref), FFlagViewRecyclerReact084 (upval), disconnect (ref)
            -- upvalues: FFlagViewRecyclerReact08 (upval), u6 (ref), u5 (ref), RunService (upval)
            -- upvalues: measureBeforePaint (val), scheduleRead (ref), Measurer (upval), axis (ref), u48 (ref)
            -- types: a1: userdata, a2: userdata?
            local v1

            if u4 then
                return
            end

            local v2 = u2[a1]

            if v2 ~= nil then
                if a2 == nil or a3 == nil or v2.host ~= a2 then
                    local v3 = u2[a1]

                    if v3 ~= nil then
                        u2[a1] = nil
                        u3 = u3 - 1

                        if FFlagViewRecyclerReact084 then
                            disconnect(v3)
                        elseif not FFlagViewRecyclerReact08 then
                            v3.measurer.disconnect()
                        else
                            disconnect(v3)
                        end

                        v1 = not u4 and u3 > 0

                        if not v1 then
                            if not v1 and u6 ~= nil then
                                u6:Disconnect()

                                u6 = nil
                            end
                        elseif u6 == nil then
                            u5 = true
                            u6 = RunService.PreRender:Connect(measureBeforePaint)
                        elseif not v1 and u6 ~= nil then
                            u6:Disconnect()

                            u6 = nil
                        end
                    end

                    v2 = nil
                end
            end

            if a2 ~= nil and a3 ~= nil then
                if v2 ~= nil then
                    if not v2.paused then
                        if v2.state ~= a3 then
                            v2.state = a3

                            if FFlagViewRecyclerReact084 or FFlagViewRecyclerReact08 then
                                scheduleRead(v2)
                                return
                            end

                            v2.measurer.scheduleSettle()
                        end

                        return
                    end

                    v2.paused = false
                    u5 = true
                    v2.state = a3

                    if FFlagViewRecyclerReact084 or FFlagViewRecyclerReact08 then
                        scheduleRead(v2)
                        return
                    end

                    v2.measurer.scheduleSettle()

                    return
                end

                local u87 = {
                    paused = false,
                    itemView = if not FFlagViewRecyclerReact084 then
                        if not FFlagViewRecyclerReact08 then nil else a1
                    else
                        a1,
                    host = a2,
                    state = a3,
                }
                u87.sizeConnection = if not FFlagViewRecyclerReact084 then
                    if not FFlagViewRecyclerReact08 then nil else nil
                else
                    nil
                u87.pendingReads = if not FFlagViewRecyclerReact084 then
                    if not FFlagViewRecyclerReact08 then nil else {}
                else
                    {}
                u87.lastPublishedState = if not FFlagViewRecyclerReact084 then
                    if not FFlagViewRecyclerReact08 then nil else nil
                else
                    nil
                u87.lastPublishedLength = if not FFlagViewRecyclerReact084 then
                    if not FFlagViewRecyclerReact08 then nil else nil
                else
                    nil
                u87.measurer = if not FFlagViewRecyclerReact084 then nil else nil

                if FFlagViewRecyclerReact084 then
                    u87.sizeConnection = (a2:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                        -- Line: 429
                        -- upvalues: scheduleRead (upval), u87 (val)
                        scheduleRead(u87)
                    end)
                elseif not FFlagViewRecyclerReact08 then
                    u87.measurer = Measurer.attach({
                        instance = a2,
                        axis = axis,
                        getState = function() -- Line: 441; upvalues: u2 (upval), a1 (val), u87 (val)
                            if u2[a1] == u87 and not u87.paused then
                                return u87.state
                            end

                            return nil
                        end,
                        isRendered = function() -- Line: 444; upvalues: u87 (val)
                            return u87.state.assignment == u87.renderedAssignment
                        end,
                        onItemMeasured = function(a1_2, a2) -- Line: 447; upvalues: u48 (upval), a1 (val)
                            u48.add({itemView = a1, state = a1_2, length = a2})
                        end,
                    })
                else
                    u87.sizeConnection = (a2:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                        -- Line: 434
                        -- upvalues: scheduleRead (upval), u87 (val)
                        scheduleRead(u87)
                    end)
                end

                u2[a1] = u87
                u3 = u3 + 1
                u5 = true
                v1 = not u4 and u3 > 0

                if not v1 then
                    if not v1 and u6 ~= nil then
                        u6:Disconnect()

                        u6 = nil
                    end
                elseif u6 == nil then
                    u5 = true
                    u6 = RunService.PreRender:Connect(measureBeforePaint)
                elseif not v1 and u6 ~= nil then
                    u6:Disconnect()

                    u6 = nil
                end

                if FFlagViewRecyclerReact084 or FFlagViewRecyclerReact08 then
                    scheduleRead(u87)
                    return
                end

                u87.measurer.scheduleSettle()
            end
        end

        return {
            measure = measure,
            pause = function(a1, a2) -- Line: 475; upvalues: u2 (val), u4 (ref), measure (val)
                local v1 = u2[a1]

                if not u4 and v1 ~= nil and v1.host == a2 then
                    v1.paused = true
                    return
                end

                measure(a1, a2, nil)
            end,
            setAxis = function(a1)
                -- Line: 483
                -- upvalues: axis (ref), u2 (val), u3 (ref), FFlagViewRecyclerReact084 (upval), disconnect (ref)
                -- upvalues: FFlagViewRecyclerReact08 (upval), u4 (ref), u6 (ref), u5 (ref), RunService (upval)
                -- upvalues: measureBeforePaint (val)
                local v1, v2

                if a1 == axis then
                    return
                end

                axis = a1
                local v3 = {}

                for i in u2 do
                    table.insert(v3, i)
                end

                local v4 = nil
                local v5 = nil

                for j, k in v3, v4, v5 do
                    v1 = u2[k]

                    if v1 ~= nil then
                        u2[k] = nil
                        u3 = u3 - 1

                        if FFlagViewRecyclerReact084 then
                            disconnect(v1)
                        elseif not FFlagViewRecyclerReact08 then
                            v1.measurer.disconnect()
                        else
                            disconnect(v1)
                        end

                        v2 = not u4 and u3 > 0

                        if not v2 then
                            if not v2 and u6 ~= nil then
                                u6:Disconnect()

                                u6 = nil
                            end
                        elseif u6 == nil then
                            u5 = true
                            u6 = RunService.PreRender:Connect(measureBeforePaint)
                        elseif not v2 and u6 ~= nil then
                            u6:Disconnect()

                            u6 = nil
                        end
                    end
                end
            end,
            cancelPending = function()
                -- Line: 496
                -- upvalues: FFlagViewRecyclerReact084 (upval), u26 (ref), FFlagViewRecyclerReact08 (upval), u48 (ref)
                if FFlagViewRecyclerReact084 or FFlagViewRecyclerReact08 then
                    u26 = nil
                    return
                end

                u48.cancelPending()
            end,
            isPassConnected = function() -- Line: 507; upvalues: u6 (ref)
                return u6 ~= nil
            end,
            getPassReadCount = function() -- Line: 510; upvalues: u7 (ref)
                return u7
            end,
            getPendingReadCount = if not FFlagViewRecyclerReact084 then
                if not FFlagViewRecyclerReact08 then
                    nil
                else
                    function() -- Line: 524; upvalues: u2 (val)
                        local v1 = 0
                        local v2 = nil
                        local v3 = nil

                        for i, j in u2, v2, v3 do
                            for k in j.pendingReads do
                                v1 = v1 + 1
                            end
                        end

                        return v1
                    end
            else
                function() -- Line: 514; upvalues: u2 (val)
                    local v1 = 0
                    local v2 = nil
                    local v3 = nil

                    for i, j in u2, v2, v3 do
                        for k in j.pendingReads do
                            v1 = v1 + 1
                        end
                    end

                    return v1
                end,
            destroy = function()
                -- Line: 534
                -- upvalues: u4 (ref), FFlagViewRecyclerReact084 (upval), u26 (ref), FFlagViewRecyclerReact08 (upval)
                -- upvalues: u48 (ref), u2 (val), disconnect (ref), u3 (ref), u6 (ref), u5 (ref), RunService (upval)
                -- upvalues: measureBeforePaint (val)
                if u4 then
                    return
                end

                u4 = true

                if FFlagViewRecyclerReact084 then
                    u26 = nil
                elseif not FFlagViewRecyclerReact08 then
                    u48.destroy()
                else
                    u26 = nil
                end

                for i, j in u2 do
                    if FFlagViewRecyclerReact084 then
                        disconnect(j)
                    elseif not FFlagViewRecyclerReact08 then
                        j.measurer.disconnect()
                    else
                        disconnect(j)
                    end
                end

                table.clear(u2)

                u3 = 0
                local v1 = not u4 and u3 > 0

                if v1 and u6 == nil then
                    u5 = true
                    u6 = RunService.PreRender:Connect(measureBeforePaint)

                    return
                end

                if not v1 and u6 ~= nil then
                    u6:Disconnect()

                    u6 = nil
                end
            end,
        }
    end,
}