-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.HostPlacement
-- Decompile time: 20.35 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact08
local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")

require(ViewRecyclerRoblox.Parent.ViewRecycler)

local AbsolutePlacement = require(ViewRecyclerRoblox.RobloxAdapter.AbsolutePlacement)
local CanvasItemPlacer = require(ViewRecyclerRoblox.RobloxAdapter.CanvasItemPlacer)
local HostMeasurement = require(ViewRecyclerRoblox.RobloxAdapter.HostMeasurement)
local HostPresentationPhase = require(ViewRecyclerRoblox.RobloxAdapter.HostPresentationPhase)
local ReparentableHost = require(ViewRecyclerRoblox.RobloxAdapter.ReparentableHost)
local StackPlacement = require(ViewRecyclerRoblox.RobloxAdapter.StackPlacement)

require(ViewRecyclerRoblox.RobloxAdapter.VacantHosts)

local v1 = {}

local function zero() -- Line: 75
    return 0
end

function v1.new(a1)
    -- Line: 79
    -- upvalues: zero (val), FFlagViewRecyclerReact084 (val), AbsolutePlacement (val), HostMeasurement (val)
    -- upvalues: CanvasItemPlacer (val), ReparentableHost (val), FFlagViewRecyclerReact08 (val), StackPlacement (val)
    -- upvalues: HostPresentationPhase (val)
    -- types: a1: table
    local u1 = {
        container = a1.container,
        viewportContainer = a1.viewportContainer,
        axis = a1.axis,
        selfSizing = a1.selfSizing,
        stackedSpacing = a1.stackedSpacing,
    }
    local u7 = {}
    local u8 = nil
    local u9 = nil
    local u10 = false
    local u11 = 0
    local u12 = false
    local getCanvasOriginOffset = a1.getCanvasOriginOffset

    if not getCanvasOriginOffset then
        getCanvasOriginOffset = zero
    end

    local vacantHosts = nil

    if FFlagViewRecyclerReact084 then
        vacantHosts = a1.vacantHosts
    end

    local u28 = AbsolutePlacement.new(u1.axis, u1.selfSizing, getCanvasOriginOffset)

    local function commitStack() -- Line: 101; upvalues: u8 (ref), u10 (ref)
        if u8 ~= nil and not u10 then
            u8.commit()
        end
    end

    local u43 = HostMeasurement.new({
        axis = u1.axis,
        isUnchanged = function() -- Line: 109; upvalues: u8 (ref), u7 (val)
            local AbsoluteSize, host
            local v1 = u8
            local v2 = true

            if v1 ~= nil then
                v2 = not v1.takeChanged()
            end

            local v3 = nil
            local v4 = nil

            for i, j in u7, v3, v4 do
                host = j.host

                if j.measuring and host ~= nil then
                    if v1 == nil or not v1.isStacked(host) then
                        AbsoluteSize = host.AbsoluteSize

                        if j.checkedSize ~= AbsoluteSize then
                            j.checkedSize = AbsoluteSize
                            v2 = false
                        end
                    end
                end
            end

            return v2
        end,
        onItemMeasurements = a1.onItemMeasurements,
    })

    local function stopMeasuring(a1, a2) -- Line: 131; upvalues: u43 (val); types: a1: userdata, a2: table
        a2.checkedSize = nil

        if a2.measuring then
            a2.measuring = false
            u43.measure(a1, nil, nil)
        end
    end

    local leaveHost = nil
    local isContainer = nil
    local detachHost = nil

    if not FFlagViewRecyclerReact084 then
        function detachHost(a1, a2)
            -- Line: 161
            -- upvalues: u8 (ref), ReparentableHost (upval), CanvasItemPlacer (upval), u28 (val), u43 (val)
            -- types: a1: userdata, a2: table
            local host = a2.host

            if host ~= nil then
                if u8 ~= nil then
                    u8.remove(host)
                end

                ReparentableHost.clearSelection(host)
                CanvasItemPlacer.detachForTransfer(host, a2.placerState)
                u28.remove(host)

                a2.host = nil
            end

            a2.checkedSize = nil

            if a2.measuring then
                a2.measuring = false
                u43.measure(a1, nil, nil)
            end
        end
    else
        function leaveHost(a1, a2)
            -- Line: 141
            -- upvalues: u8 (ref), CanvasItemPlacer (upval), u28 (val), vacantHosts (ref), u43 (val)
            -- types: a1: userdata, a2: table
            local host = a2.host

            if host ~= nil then
                if u8 ~= nil then
                    u8.remove(host)
                end

                CanvasItemPlacer.release(host, a2.placerState)
                u28.remove(host)
                vacantHosts.leave(host)

                a2.host = nil
            end

            a2.checkedSize = nil

            if a2.measuring then
                a2.measuring = false
                u43.measure(a1, nil, nil)
            end
        end

        function isContainer(a1) -- Line: 155; upvalues: u1 (ref), u8 (ref); types: a1: userdata
            local v1 = true

            if a1 ~= u1.container then
                v1 = true

                if a1 ~= u1.viewportContainer then
                    v1 = false

                    if u8 ~= nil then
                        v1 = u8.isStackFrame(a1)
                    end
                end
            end

            return v1
        end
    end

    local function getEntry(a1)
        -- Line: 176
        -- upvalues: u7 (val), CanvasItemPlacer (upval), u11 (ref)
        -- types: a1: userdata
        local v1 = u7[a1]

        if v1 == nil then
            u7[a1] = {measuring = false, placerState = CanvasItemPlacer.createState()}
            u11 = u11 + 1
        end

        return v1
    end

    local function reportPresentation(a1_2, a2, a3)
        -- Line: 193
        -- upvalues: a1 (val)
        -- types: a1_2: userdata, a2: table
        if a2.presentedAssignment == a3 then
            return
        end

        a2.presentedAssignment = a3
        local onItemViewPresentationChanged = a1.onItemViewPresentationChanged

        if onItemViewPresentationChanged ~= nil then
            onItemViewPresentationChanged(a1_2, a3)
        end
    end

    local function applyPhysical(a1_2, a2)
        -- Line: 204
        -- upvalues: FFlagViewRecyclerReact084 (upval), leaveHost (ref), detachHost (ref), a1 (val)
        -- upvalues: FFlagViewRecyclerReact08 (upval), u1 (ref), vacantHosts (ref), u8 (ref), StackPlacement (upval)
        -- upvalues: u28 (val), ReparentableHost (upval), HostPresentationPhase (upval), u43 (val)
        -- types: a1_2: userdata, a2: table
        local assignment, v1, v2
        local physicalState = a2.physicalState

        if physicalState == nil then
            if not FFlagViewRecyclerReact084 then
                detachHost(a1_2, a2)
            else
                leaveHost(a1_2, a2)
            end

            if a2.presentedAssignment == nil then
                return
            end

            a2.presentedAssignment = nil
            local onItemViewPresentationChanged = a1.onItemViewPresentationChanged

            if onItemViewPresentationChanged ~= nil then
                onItemViewPresentationChanged(a1_2, nil)
            end

            return
        end

        local state = physicalState.state
        local host = physicalState.host

        if a2.host ~= nil and a2.host ~= host then
            if not FFlagViewRecyclerReact084 then
                detachHost(a1_2, a2)
            else
                leaveHost(a1_2, a2)
            end
        end

        if FFlagViewRecyclerReact084 then
            v1 = state.viewportPlacement ~= nil
        elseif not FFlagViewRecyclerReact08 then
            v1 = false

            if state.viewportPlacement ~= nil then
                v1 = u1.viewportContainer ~= nil
            end
        else
            v1 = state.viewportPlacement ~= nil
        end

        local viewportContainer = if not v1 then u1.container else u1.viewportContainer

        if viewportContainer == nil then
            if not FFlagViewRecyclerReact084 then
                detachHost(a1_2, a2)
            else
                leaveHost(a1_2, a2)
            end

            if a2.presentedAssignment == nil then
                return
            end

            a2.presentedAssignment = nil
            local onItemViewPresentationChanged_2 = a1.onItemViewPresentationChanged

            if onItemViewPresentationChanged_2 ~= nil then
                onItemViewPresentationChanged_2(a1_2, nil)
            end

            return
        end

        if FFlagViewRecyclerReact084 then
            vacantHosts.reclaim(host)
        end

        local v3 = u8

        if v3 == nil or v1 or not StackPlacement.isPlacedFromLayoutOffsets(state) then
            if v3 ~= nil then
                v3.remove(host)
            end

            v2 = u28.place(host, a2.placerState, viewportContainer, state, not v1, physicalState.phase)
        else
            v2 = v3.place(host, a2.placerState, state, physicalState.phase)
            u28.remove(host)
        end

        if not v2 then
            ReparentableHost.clearSelection(host)
        end

        a2.host = host
        local v4 = physicalState.phase == HostPresentationPhase.Presented
        local selfSizing = u1.selfSizing or state.pinnedPosition ~= nil
        local v5 = v4 and selfSizing
        a2.measuring = v5

        if not selfSizing or v4 then
            u43.measure(a1_2, host, if not v5 then nil else state)
        else
            u43.pause(a1_2, host)
        end

        if a2.presentedAssignment == (if not v4 then nil else state.assignment) then
            return
        end

        a2.presentedAssignment = assignment
        local onItemViewPresentationChanged_3 = a1.onItemViewPresentationChanged

        if onItemViewPresentationChanged_3 ~= nil then
            onItemViewPresentationChanged_3(a1_2, assignment)
        end
    end

    local function syncStack()
        -- Line: 275
        -- upvalues: u1 (ref), u8 (ref), u7 (val), FFlagViewRecyclerReact084 (upval), leaveHost (ref), detachHost (ref)
        -- upvalues: StackPlacement (upval), u9 (ref), getCanvasOriginOffset (val)
        local container = u1.container
        local stackedSpacing = u1.stackedSpacing
        local v1 = u8
        local v2 = false

        if stackedSpacing ~= nil then
            v2 = container ~= nil
        end

        if v1 ~= nil
            and v2
            and v1.matches(container, u1.axis, stackedSpacing, u1.selfSizing) then
            return
        end

        if v1 ~= nil then
            for i, j in u7 do
                if j.host ~= nil and v1.isStacked(j.host) then
                    if not FFlagViewRecyclerReact084 then
                        detachHost(i, j)
                    else
                        leaveHost(i, j)
                    end
                end
            end

            v1.destroy()

            u8 = nil
        end

        if v2 then
            local v3 = StackPlacement.new(container, u1.axis, stackedSpacing, u1.selfSizing)

            if u9 ~= nil then
                v3.setWindow(u9, getCanvasOriginOffset())
            end

            u8 = v3
        end
    end

    local function releaseEntryIfVacant(a1, a2)
        -- Line: 314
        -- upvalues: u7 (val), u11 (ref)
        -- types: a1: userdata, a2: table
        if a2.physicalState == nil and u7[a1] == a2 then
            u7[a1] = nil
            u11 = u11 - 1
        end
    end

    syncStack()

    return {
        apply = function(a1, a2)
            -- Line: 324
            -- upvalues: u12 (ref), u7 (val), CanvasItemPlacer (upval), u11 (ref), applyPhysical (val), u8 (ref)
            -- upvalues: u10 (ref)
            assert(not u12, "HostPlacement: cannot apply physical state after destroy")

            local v1 = u7[a1]

            if v1 == nil then
                u7[a1] = {measuring = false, placerState = CanvasItemPlacer.createState()}
                u11 = u11 + 1
            end

            v1.physicalState = a2
            applyPhysical(a1, v1)

            if v1.physicalState == nil and u7[a1] == v1 then
                u7[a1] = nil
                u11 = u11 - 1
            end

            if u8 ~= nil and not u10 then
                u8.commit()
            end
        end,
        setConfiguration = function(a1)
            -- Line: 332
            -- upvalues: u12 (ref), FFlagViewRecyclerReact084 (upval), u1 (ref), vacantHosts (ref), isContainer (ref)
            -- upvalues: u43 (val), u28 (val), syncStack (val), u7 (val), applyPhysical (val), u8 (ref), u10 (ref)
            if not u12 then
                if FFlagViewRecyclerReact084 then
                    if a1.container ~= u1.container
                        or a1.viewportContainer ~= u1.viewportContainer then
                        vacantHosts.evacuate(isContainer)
                    end
                end

                u1 = a1
                u43.setAxis(u1.axis)
                u28.setConfiguration(u1.axis, u1.selfSizing)
                syncStack()

                for i, j in u7 do
                    applyPhysical(i, j)
                end

                if u8 ~= nil and not u10 then
                    u8.commit()
                end
            end
        end,
        reposition = function() -- Line: 352; upvalues: u12 (ref), getCanvasOriginOffset (val), u28 (val), u8 (ref)
            if u12 then
                return
            end

            local v1 = getCanvasOriginOffset()
            u28.setOriginOffset(v1)

            if u8 ~= nil then
                u8.setOriginOffset(v1)
            end
        end,
        setMountedWindow = function(a1, a2)
            -- Line: 362
            -- upvalues: u12 (ref), u9 (ref), u8 (ref), getCanvasOriginOffset (val), u10 (ref), u7 (val)
            -- upvalues: applyPhysical (val)
            if u12 then
                a2()
                return
            end

            u9 = a1
            local v1 = u8

            if v1 == nil then
                a2()
                return
            end

            v1.setWindow(a1, getCanvasOriginOffset())

            u10 = true
            local success, err = pcall(a2)
            u10 = false

            if u8 == v1 then
                local v2 = {}

                for i, j in v1.getStaleHosts() do
                    v2[j] = true
                end

                for k, n in u7 do
                    if n.host ~= nil and v2[n.host] then
                        applyPhysical(k, n)
                    end
                end

                v1.commit()
            end

            if not success then
                error(err, 0)
            end
        end,
        cancelPendingMeasurements = function() -- Line: 393; upvalues: u43 (val)
            u43.cancelPending()
        end,
        hasDestroyedHost = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then
                nil
            else
                function() -- Line: 410; upvalues: u7 (val)
                    for i, j in u7 do
                        if j.host ~= nil and j.host.Parent == nil then
                            return true
                        end
                    end

                    return false
                end
        else
            function() -- Line: 398; upvalues: u7 (val)
                for i, j in u7 do
                    if j.host ~= nil and j.host.Parent == nil then
                        return true
                    end
                end

                return false
            end,
        getTrackedItemViewCount = function() -- Line: 423; upvalues: u11 (ref)
            return u11
        end,
        isPrePaintPassConnected = function() -- Line: 426; upvalues: u43 (val)
            return u43.isPassConnected()
        end,
        getPrePaintReadCount = function() -- Line: 429; upvalues: u43 (val)
            return u43.getPassReadCount()
        end,
        destroy = function()
            -- Line: 432
            -- upvalues: u12 (ref), u43 (val), u7 (val), FFlagViewRecyclerReact084 (upval), leaveHost (ref)
            -- upvalues: detachHost (ref), vacantHosts (ref), isContainer (ref), u28 (val), u8 (ref), u11 (ref)
            if u12 then
                return
            end

            u12 = true
            u43.destroy()

            for i, j in u7 do
                if not FFlagViewRecyclerReact084 then
                    detachHost(i, j)
                else
                    leaveHost(i, j)
                end
            end

            if FFlagViewRecyclerReact084 then
                vacantHosts.evacuate(isContainer)
            end

            u28.destroy()

            if u8 ~= nil then
                u8.destroy()

                u8 = nil
            end

            table.clear(u7)

            u11 = 0
        end,
    }
end

return v1