-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler["ReactFiberNewContext.new"]
-- Decompile time: 12.48 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Number = LuauPolyfill.Number
local Error = LuauPolyfill.Error
local console = require(Parent.Shared).console
local enableAllocationTrims = require(Parent.Shared).ReactFeatureFlags.enableAllocationTrims

require(Parent.Shared)
require(script.Parent.ReactInternalTypes)

local v1 = require(script.Parent["ReactFiberStack.new"])
local ReactFiberLane = require(script.Parent.ReactFiberLane)
local v2 = require(script.Parent["ReactUpdateQueue.new"])
local isPrimaryRenderer = require(script.Parent.ReactFiberHostConfig).isPrimaryRenderer
local createCursor = v1.createCursor
local push = v1.push
local pop = v1.pop
local MAX_SIGNED_31_BIT_INT = require(script.Parent.MaxInts).MAX_SIGNED_31_BIT_INT
local ReactWorkTags = require(script.Parent.ReactWorkTags)
local ContextProvider = ReactWorkTags.ContextProvider
local ClassComponent = ReactWorkTags.ClassComponent
local NoLanes = ReactFiberLane.NoLanes
local NoTimestamp = ReactFiberLane.NoTimestamp
local isSubsetOfLanes = ReactFiberLane.isSubsetOfLanes
local includesSomeLane = ReactFiberLane.includesSomeLane
local mergeLanes = ReactFiberLane.mergeLanes
local pickArbitraryLane = ReactFiberLane.pickArbitraryLane
local objectIs = require(Parent.Shared).objectIs
local createUpdate = v2.createUpdate
local ForceUpdate = v2.ForceUpdate
local u77 = {}
local u80 = createCursor(nil)
local u83 = nil

if ReactGlobals.__DEV__ then
    u83 = {}
end

local u84 = nil
local u85 = nil
local u86 = nil
local u87 = false

function u77.resetContextDependencies()
    -- Line: 76
    -- upvalues: u84 (ref), u85 (ref), u86 (ref), ReactGlobals (val), u87 (ref)
    u84 = nil
    u85 = nil
    u86 = nil

    if ReactGlobals.__DEV__ then
        u87 = false
    end
end

function u77.enterDisallowedContextReadInDEV() -- Line: 87; upvalues: ReactGlobals (val), u87 (ref)
    if ReactGlobals.__DEV__ then
        u87 = true
    end
end

function u77.exitDisallowedContextReadInDEV() -- Line: 93; upvalues: ReactGlobals (val), u87 (ref)
    if ReactGlobals.__DEV__ then
        u87 = false
    end
end

function u77.pushProvider(a1, a2)
    -- Line: 99
    -- upvalues: isPrimaryRenderer (val), push (val), u80 (val), ReactGlobals (val), u83 (ref), console (val)
    local _context = a1.type._context

    if not isPrimaryRenderer then
        push(u80, _context._currentValue2, a1)

        _context._currentValue2 = a2

        if ReactGlobals.__DEV__ then
            if _context._currentRenderer2 ~= nil and _context._currentRenderer2 ~= u83 then
                console.error("Detected multiple renderers concurrently rendering the same context provider. This is currently unsupported.")
            end

            _context._currentRenderer2 = u83
        end

        return
    end

    push(u80, _context._currentValue, a1)

    _context._currentValue = a2

    if not ReactGlobals.__DEV__ then
        return
    end

    if _context._currentRenderer ~= nil and _context._currentRenderer ~= u83 then
        console.error("Detected multiple renderers concurrently rendering the same context provider. This is currently unsupported.")
    end

    _context._currentRenderer = u83
end

function u77.popProvider(a1) -- Line: 137; upvalues: u80 (val), pop (val), isPrimaryRenderer (val)
    local current = u80.current
    pop(u80, a1)

    local _context = a1.type._context

    if isPrimaryRenderer then
        _context._currentValue = current
        return
    end

    _context._currentValue2 = current
end

function u77.calculateChangedBits(a1, a2, a3) -- Line: 150; upvalues: objectIs (val), MAX_SIGNED_31_BIT_INT (val)
    if objectIs(a3, a2) then
        return 0
    end

    local v1 = MAX_SIGNED_31_BIT_INT

    if typeof(a1._calculateChangedBits) == "function" then
        v1 = a1._calculateChangedBits(a3, a2)
    end

    return (math.floor(v1))
end

function u77.scheduleWorkOnParentPath(a1, a2) -- Line: 181; upvalues: isSubsetOfLanes (val), mergeLanes (val)
    local alternate
    local return_ = a1
    local v1 = a2

    while return_ ~= nil do
        alternate = return_.alternate

        if isSubsetOfLanes(return_.childLanes, v1) then
            if alternate == nil or isSubsetOfLanes(alternate.childLanes, v1) then
                break
            end

            alternate.childLanes = mergeLanes(alternate.childLanes, v1)
        else
            return_.childLanes = mergeLanes(return_.childLanes, v1)

            if alternate ~= nil then
                alternate.childLanes = mergeLanes(alternate.childLanes, v1)
            end
        end

        return_ = return_.return_
    end
end

function u77.propagateContextChange(a1, a2, a3, a4)
    -- Line: 204
    -- upvalues: ClassComponent (val), createUpdate (val), NoTimestamp (val), pickArbitraryLane (val), ForceUpdate (val)
    -- upvalues: u77 (val), ContextProvider (val)
    -- types: a3: number
    local alternate, child_2, dependencies, firstContext, pending, shared, sibling, updateQueue, v1
    local child = a1.child

    if child ~= nil then
        child.return_ = a1
    end

    local v2, v3, v4, v5 = a2, a3, a4, a1

    while child ~= nil do
        dependencies = child.dependencies

        if dependencies == nil then
            child_2 = if child.tag ~= ContextProvider then
                child.child
            else
                if child.type ~= v5.type then child.child else nil
        else
            child_2 = child.child
            firstContext = dependencies.firstContext

            while firstContext ~= nil do
                if firstContext.context == v2
                    and bit32.band(firstContext.observedBits, v3) ~= 0 then
                    if child.tag == ClassComponent then
                        v1 = createUpdate(NoTimestamp, pickArbitraryLane(v4))
                        v1.tag = ForceUpdate
                        updateQueue = child.updateQueue

                        if updateQueue ~= nil then
                            shared = updateQueue.shared
                            pending = shared.pending

                            if pending ~= nil then
                                v1.next = pending.next
                                pending.next = v1
                            else
                                v1.next = v1
                            end

                            shared.pending = v1
                        end
                    end

                    child.lanes = bit32.bor(child.lanes, v4)
                    alternate = child.alternate

                    if alternate ~= nil then
                        alternate.lanes = bit32.bor(alternate.lanes, v4)
                    end

                    u77.scheduleWorkOnParentPath(child.return_, v4)

                    dependencies.lanes = bit32.bor(dependencies.lanes, v4)
                    break
                end

                firstContext = firstContext.next
            end
        end

        if child_2 == nil then
            child_2 = child

            while child_2 ~= nil do
                if child_2 == v5 then
                    child_2 = nil
                    break
                end

                sibling = child_2.sibling

                if sibling ~= nil then
                    sibling.return_ = child_2.return_
                    child_2 = sibling
                    break
                end

                child_2 = child_2.return_
            end
        else
            child_2.return_ = child
        end

        child = child_2
    end
end

function u77.prepareToReadContext(a1, a2, a3)
    -- Line: 343
    -- upvalues: u84 (ref), u85 (ref), u86 (ref), includesSomeLane (val)
    -- types: a3: function
    u84 = a1
    u85 = nil
    u86 = nil
    local dependencies = a1.dependencies

    if dependencies ~= nil and dependencies.firstContext ~= nil then
        if includesSomeLane(dependencies.lanes, a2) then
            a3()
        end

        dependencies.firstContext = nil
    end
end

function u77.readContext(a1, a2)
    -- Line: 366
    -- upvalues: ReactGlobals (val), u87 (ref), console (val), u86 (ref), Number (val), enableAllocationTrims (val)
    -- upvalues: u85 (ref), u84 (ref), Error (val), NoLanes (val), isPrimaryRenderer (val)
    if ReactGlobals.__DEV__ and u87 then
        console.error("Context can only be read while React is rendering. In classes, you can read it in the render method or getDerivedStateFromProps. In function components, you can read it directly in the function body, but not inside Hooks like useReducer() or useMemo().")
    end

    if u86 ~= a1 and a2 ~= false and a2 ~= 0 then
        local MAX_SAFE_INTEGER

        if typeof(a2) ~= "number" then
            u86 = a1
            MAX_SAFE_INTEGER = Number.MAX_SAFE_INTEGER
        elseif a2 ~= Number.MAX_SAFE_INTEGER then
            MAX_SAFE_INTEGER = a2
        else
            u86 = a1
            MAX_SAFE_INTEGER = Number.MAX_SAFE_INTEGER
        end

        if not enableAllocationTrims then end

        local v1 = {context = a1, observedBits = MAX_SAFE_INTEGER}

        if u85 ~= nil then
            u85.next = v1
            u85 = v1
        else
            if u84 == nil then
                error(Error.new("Context can only be read while React is rendering. In classes, you can read it in the render method or getDerivedStateFromProps. In function components, you can read it directly in the function body, but not inside Hooks like useReducer() or useMemo()."))
            end

            u85 = v1

            if not enableAllocationTrims then
                u84.dependencies = {lanes = NoLanes, firstContext = v1}
            else
                local dependencies = u84.dependencies

                if dependencies == nil then
                    u84.dependencies = {lanes = NoLanes, firstContext = v1}
                else
                    dependencies.lanes = NoLanes
                    dependencies.firstContext = v1
                end
            end
        end
    end

    if isPrimaryRenderer then
        return a1._currentValue
    end

    return a1._currentValue2
end

return u77