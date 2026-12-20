-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler["ReactFiberThrow.new"]
-- Decompile time: 18.04 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local Object = (require(Parent.LuauPolyfill)).Object
local console = require(Parent.Shared).console

require(script.Parent.ReactInternalTypes)

local ReactFiberLane = require(script.Parent.ReactFiberLane)
require(script.Parent.ReactCapturedValue)

local v1 = require(script.Parent["ReactUpdateQueue.new"])
require(Parent.Shared)

local v2 = require(script.Parent["ReactFiberSuspenseContext.new"])
local getComponentName = require(Parent.Shared).getComponentName
local ReactWorkTags = require(script.Parent.ReactWorkTags)
local ClassComponent = ReactWorkTags.ClassComponent
local HostRoot = ReactWorkTags.HostRoot
local SuspenseComponent = ReactWorkTags.SuspenseComponent
local IncompleteClassComponent = ReactWorkTags.IncompleteClassComponent
local ReactFiberFlags = require(script.Parent.ReactFiberFlags)
local DidCapture = ReactFiberFlags.DidCapture
local Incomplete = ReactFiberFlags.Incomplete
local NoFlags = ReactFiberFlags.NoFlags
local ShouldCapture = ReactFiberFlags.ShouldCapture
local LifecycleEffectMask = ReactFiberFlags.LifecycleEffectMask
local ForceUpdateForLegacySuspense = ReactFiberFlags.ForceUpdateForLegacySuspense
local shouldCaptureSuspense = require(script.Parent["ReactFiberSuspenseComponent.new"]).shouldCaptureSuspense
local ReactTypeOfMode = require(script.Parent.ReactTypeOfMode)
local NoMode = ReactTypeOfMode.NoMode
local BlockingMode = ReactTypeOfMode.BlockingMode
local DebugTracingMode = ReactTypeOfMode.DebugTracingMode
local ReactFeatureFlags = require(Parent.Shared).ReactFeatureFlags
local enableDebugTracing = ReactFeatureFlags.enableDebugTracing
local enableSchedulingProfiler = ReactFeatureFlags.enableSchedulingProfiler
local createCapturedValue = require(script.Parent.ReactCapturedValue).createCapturedValue
local enqueueCapturedUpdate = v1.enqueueCapturedUpdate
local createUpdate = v1.createUpdate
local CaptureUpdate = v1.CaptureUpdate
local ForceUpdate = v1.ForceUpdate
local enqueueUpdate = v1.enqueueUpdate
local markFailedErrorBoundaryForHotReloading = require(script.Parent["ReactFiberHotReloading.new"]).markFailedErrorBoundaryForHotReloading
local hasSuspenseContext = v2.hasSuspenseContext
local InvisibleParentSuspenseContext = v2.InvisibleParentSuspenseContext
local suspenseStackCursor = v2.suspenseStackCursor
local u106 = nil
local u107 = nil
local u108 = nil
local u109 = nil

local function u110(...) -- Line: 89; upvalues: u107 (ref), u106 (ref)
    if not u107 then
        u106 = require(script.Parent["ReactFiberWorkLoop.new"])
        u107 = u106.markLegacyErrorBoundaryAsFailed
    end

    return u107(...)
end

local function u111(...) -- Line: 104; upvalues: u106 (ref), u109 (ref)
    if u106 == nil then
        u106 = require(script.Parent["ReactFiberWorkLoop.new"])
    end

    u109 = u106.pingSuspendedRoot

    return u109(...)
end

local function u112(...) -- Line: 111; upvalues: u106 (ref), u108 (ref)
    if u106 == nil then
        u106 = require(script.Parent["ReactFiberWorkLoop.new"])
    end

    u108 = u106.isAlreadyFailedLegacyErrorBoundary

    return u108(...)
end

local logCapturedError = require(script.Parent.ReactFiberErrorLogger).logCapturedError
local logComponentSuspended = require(script.Parent.DebugTracing).logComponentSuspended
local markComponentSuspended = (require(script.Parent.SchedulingProfiler)).markComponentSuspended
local SyncLane = ReactFiberLane.SyncLane
local NoTimestamp = ReactFiberLane.NoTimestamp
local includesSomeLane = ReactFiberLane.includesSomeLane
local mergeLanes = ReactFiberLane.mergeLanes
local pickArbitraryLane = ReactFiberLane.pickArbitraryLane

function createRootErrorUpdate(a1, a2, a3, a4)
    -- Line: 133
    -- upvalues: createUpdate (val), NoTimestamp (val), CaptureUpdate (val), Object (val), logCapturedError (val)
    local v1 = createUpdate(NoTimestamp, a3)
    v1.tag = CaptureUpdate
    v1.payload = {element = Object.None}
    local value = a2.value

    function v1.callback() -- Line: 147; upvalues: a4 (val), value (val), logCapturedError (upval), a1 (val), a2 (val)
        if a4 ~= nil then
            a4(value)
        end

        logCapturedError(a1, a2)
    end

    return v1
end

function createClassErrorUpdate(a1, a2, a3)
    -- Line: 156
    -- upvalues: createUpdate (val), NoTimestamp (val), CaptureUpdate (val), logCapturedError (val), ReactGlobals (val)
    -- upvalues: markFailedErrorBoundaryForHotReloading (val), u110 (val), includesSomeLane (val), SyncLane (val)
    -- upvalues: console (val), getComponentName (val)
    local v1 = createUpdate(NoTimestamp, a3)
    v1.tag = CaptureUpdate
    local getDerivedStateFromError = a1.type.getDerivedStateFromError

    if typeof(getDerivedStateFromError) == "function" then
        local value = a2.value

        function v1.payload()
            -- Line: 166
            -- upvalues: logCapturedError (upval), a1 (val), a2 (val), getDerivedStateFromError (val), value (val)
            logCapturedError(a1, a2)
            return getDerivedStateFromError(value)
        end
    end

    local stateNode = a1.stateNode

    if stateNode ~= nil and typeof(stateNode.componentDidCatch) == "function" then
        function v1.callback()
            -- Line: 174
            -- upvalues: ReactGlobals (upval), markFailedErrorBoundaryForHotReloading (upval), a1 (val)
            -- upvalues: getDerivedStateFromError (val), u110 (upval), stateNode (val), logCapturedError (upval)
            -- upvalues: a2 (val), includesSomeLane (upval), SyncLane (upval), console (upval), getComponentName (upval)
            if ReactGlobals.__DEV__ then
                markFailedErrorBoundaryForHotReloading(a1)
            end

            if typeof(getDerivedStateFromError) ~= "function" then
                u110(stateNode)
                logCapturedError(a1, a2)
            end

            stateNode:componentDidCatch(
                a2.value,
                {componentStack = a2.stack or ""}
            )

            if ReactGlobals.__DEV__
                and typeof(getDerivedStateFromError) ~= "function"
                and not includesSomeLane(a1.lanes, SyncLane) then
                console.error("%s: Error boundaries should implement getDerivedStateFromError(). In that method, return a state update to display an error message or fallback UI.", getComponentName(a1.type) or "Unknown")
            end
        end

        return v1
    end

    if ReactGlobals.__DEV__ then
        function v1.callback() -- Line: 212; upvalues: markFailedErrorBoundaryForHotReloading (upval), a1 (val)
            markFailedErrorBoundaryForHotReloading(a1)
        end
    end

    return v1
end

local function attachPingListener(a1, a2, a3) -- Line: 219; upvalues: u111 (val)
    local v1
    local pingCache = a1.pingCache

    if pingCache ~= nil then
        v1 = pingCache[a2]

        if v1 == nil then
            pingCache[a2] = {}
        end
    else
        a1.pingCache = {[a2] = {}}
        local pingCache_2 = a1.pingCache
    end

    if not v1[a3] then
        v1[a3] = true

        local function v2() -- Line: 247; upvalues: u111 (upval), a1 (val), a2 (val), a3 (val)
            return u111(a1, a2, a3)
        end

        a2:andThen(v2, v2)
    end
end

function throwException(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 254
    -- upvalues: Incomplete (val), ReactGlobals (val), enableDebugTracing (val), DebugTracingMode (val)
    -- upvalues: getComponentName (val), logComponentSuspended (val), enableSchedulingProfiler (val)
    -- upvalues: markComponentSuspended (val), BlockingMode (val), NoMode (val), hasSuspenseContext (val)
    -- upvalues: suspenseStackCursor (val), InvisibleParentSuspenseContext (val), SuspenseComponent (val)
    -- upvalues: shouldCaptureSuspense (val), DidCapture (val), ForceUpdateForLegacySuspense (val)
    -- upvalues: LifecycleEffectMask (val), ClassComponent (val), IncompleteClassComponent (val), createUpdate (val)
    -- upvalues: NoTimestamp (val), SyncLane (val), ForceUpdate (val), enqueueUpdate (val), mergeLanes (val)
    -- upvalues: attachPingListener (val), ShouldCapture (val), createCapturedValue (val), HostRoot (val)
    -- upvalues: pickArbitraryLane (val), enqueueCapturedUpdate (val), NoFlags (val), u112 (val)
    local return__2, stateNode, type, v1, v2, v3
    a3.flags = bit32.bor(a3.flags, Incomplete)

    if a4 ~= nil and typeof(a4) == "table" and typeof(a4.andThen) == "function" then
        local updateQueue, v4
        local v5 = a4

        if ReactGlobals.__DEV__
            and enableDebugTracing
            and bit32.band(a3.mode, DebugTracingMode) ~= 0 then
            logComponentSuspended(getComponentName(a3.type) or "Unknown", v5)
        end

        if enableSchedulingProfiler then
            markComponentSuspended(a3, v5)
        end

        if (bit32.band(a3.mode, BlockingMode)) == NoMode then
            local alternate = a3.alternate

            if not alternate then
                a3.updateQueue = nil
                a3.memoizedState = nil
            else
                a3.updateQueue = alternate.updateQueue
                a3.memoizedState = alternate.memoizedState
                a3.lanes = alternate.lanes
            end
        end

        local v6 = hasSuspenseContext(suspenseStackCursor.current, InvisibleParentSuspenseContext)
        local return_ = a2

        while true do
            if return_.tag == SuspenseComponent then
                if shouldCaptureSuspense(return_, v6) then
                    updateQueue = return_.updateQueue

                    if updateQueue ~= nil then
                        updateQueue[v5] = true
                    else
                        return_.updateQueue = {[v5] = true}
                    end

                    if (bit32.band(return_.mode, BlockingMode)) ~= NoMode then
                        attachPingListener(v7, v5, a5)

                        return_.flags = bit32.bor(return_.flags, ShouldCapture)
                        return_.lanes = a5

                        return
                    end

                    return_.flags = bit32.bor(return_.flags, DidCapture)
                    a3.flags = bit32.bor(a3.flags, ForceUpdateForLegacySuspense)
                    a3.flags = bit32.band(a3.flags, (bit32.bnot((bit32.bor(LifecycleEffectMask, Incomplete)))))

                    if a3.tag == ClassComponent then
                        if a3.alternate ~= nil then
                            v4 = createUpdate(NoTimestamp, SyncLane)
                            v4.tag = ForceUpdate

                            enqueueUpdate(a3, v4)
                        else
                            a3.tag = IncompleteClassComponent
                        end
                    end

                    a3.lanes = mergeLanes(a3.lanes, SyncLane)

                    return
                end
            end

            return_ = return_.return_

            if return_ == nil then
                a7()

                v2 = createCapturedValue((getComponentName(a3.type) or "A React component") .. " suspended while rendering, but no fallback UI was specified.\n\nAdd a <Suspense fallback=...> component higher in the tree to provide a loading indicator or placeholder to display.", a3)
                return__2 = a2

                while return__2.tag ~= HostRoot do
                    if return__2.tag == ClassComponent then
                        type = return__2.type
                        stateNode = return__2.stateNode
                        v1 = bit32.band(return__2.flags, DidCapture)

                        if v1 == NoFlags then
                            if typeof(type.getDerivedStateFromError) == "function" then
                                return__2.flags = bit32.bor(return__2.flags, ShouldCapture)
                                v1 = pickArbitraryLane(a5)
                                return__2.lanes = mergeLanes(return__2.lanes, v1)

                                enqueueCapturedUpdate(return__2, (createClassErrorUpdate(return__2, v2, v1)))

                                return
                            end

                            if stateNode ~= nil
                                and typeof(stateNode.componentDidCatch) == "function"
                                and not u112(stateNode) then
                                return__2.flags = bit32.bor(return__2.flags, ShouldCapture)
                                v1 = pickArbitraryLane(a5)
                                return__2.lanes = mergeLanes(return__2.lanes, v1)

                                enqueueCapturedUpdate(return__2, (createClassErrorUpdate(return__2, v2, v1)))

                                return
                            end

                            return__2 = return__2.return_

                            if return__2 ~= nil then
                                continue
                            end

                            return
                        end
                    end

                    return__2 = return__2.return_

                    if return__2 == nil then
                        return
                    end
                end

                return__2.flags = bit32.bor(return__2.flags, ShouldCapture)
                v3 = pickArbitraryLane(a5)
                return__2.lanes = mergeLanes(return__2.lanes, v3)

                enqueueCapturedUpdate(return__2, (createRootErrorUpdate(return__2, v2, v3, a6)))

                return
            end
        end
    end

    a7()

    v2 = createCapturedValue(a4, a3)
    return__2 = a2

    while return__2.tag ~= HostRoot do
        if return__2.tag == ClassComponent then
            type = return__2.type
            stateNode = return__2.stateNode
            v1 = bit32.band(return__2.flags, DidCapture)

            if v1 == NoFlags then
                if typeof(type.getDerivedStateFromError) == "function" then
                    return__2.flags = bit32.bor(return__2.flags, ShouldCapture)
                    v1 = pickArbitraryLane(a5)
                    return__2.lanes = mergeLanes(return__2.lanes, v1)

                    enqueueCapturedUpdate(return__2, (createClassErrorUpdate(return__2, v2, v1)))

                    return
                end

                if stateNode ~= nil
                    and typeof(stateNode.componentDidCatch) == "function"
                    and not u112(stateNode) then
                    return__2.flags = bit32.bor(return__2.flags, ShouldCapture)
                    v1 = pickArbitraryLane(a5)
                    return__2.lanes = mergeLanes(return__2.lanes, v1)

                    enqueueCapturedUpdate(return__2, (createClassErrorUpdate(return__2, v2, v1)))

                    return
                end

                return__2 = return__2.return_

                if return__2 ~= nil then
                    continue
                end

                return
            end
        end

        return__2 = return__2.return_

        if return__2 == nil then
            return
        end
    end

    return__2.flags = bit32.bor(return__2.flags, ShouldCapture)
    v3 = pickArbitraryLane(a5)
    return__2.lanes = mergeLanes(return__2.lanes, v3)

    enqueueCapturedUpdate(return__2, (createRootErrorUpdate(return__2, v2, v3, a6)))
end

return {
    throwException = throwException,
    createRootErrorUpdate = createRootErrorUpdate,
    createClassErrorUpdate = createClassErrorUpdate,
}