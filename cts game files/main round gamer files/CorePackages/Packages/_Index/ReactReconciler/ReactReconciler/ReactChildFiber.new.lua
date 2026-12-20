-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler["ReactChildFiber.new"]
-- Decompile time: 88.48 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error
local console = require(Parent.Shared).console
local describeError = require(Parent.Shared).describeError
local __DEV__ = ReactGlobals.__DEV__

require(Parent.Shared)
require(Parent.React)
require(script.Parent.ReactInternalTypes)
require(script.Parent.ReactFiberLane)

local getComponentName = require(Parent.Shared).getComponentName
local ReactFiberFlags = require(script.Parent.ReactFiberFlags)
local Placement = ReactFiberFlags.Placement
local Deletion = ReactFiberFlags.Deletion
local ReactSymbols = require(Parent.Shared).ReactSymbols
local getIteratorFn = ReactSymbols.getIteratorFn
local REACT_ELEMENT_TYPE = ReactSymbols.REACT_ELEMENT_TYPE
local REACT_FRAGMENT_TYPE = ReactSymbols.REACT_FRAGMENT_TYPE
local REACT_PORTAL_TYPE = ReactSymbols.REACT_PORTAL_TYPE
local REACT_LAZY_TYPE = ReactSymbols.REACT_LAZY_TYPE
local REACT_BLOCK_TYPE = ReactSymbols.REACT_BLOCK_TYPE
local ReactWorkTags = require(script.Parent.ReactWorkTags)
local FunctionComponent = ReactWorkTags.FunctionComponent
local ClassComponent = ReactWorkTags.ClassComponent
local HostText = ReactWorkTags.HostText
local HostPortal = ReactWorkTags.HostPortal
local ForwardRef = ReactWorkTags.ForwardRef
local Fragment = ReactWorkTags.Fragment
local SimpleMemoComponent = ReactWorkTags.SimpleMemoComponent
local Block = ReactWorkTags.Block
local invariant = require(Parent.Shared).invariant
local ReactFeatureFlags = require(Parent.Shared).ReactFeatureFlags
local enableLazyElements = ReactFeatureFlags.enableLazyElements
local enableBlocksAPI = ReactFeatureFlags.enableBlocksAPI
local v1 = require(script.Parent["ReactFiber.new"])
local createWorkInProgress = v1.createWorkInProgress
local resetWorkInProgress = v1.resetWorkInProgress
local createFiberFromElement = v1.createFiberFromElement
local createFiberFromFragment = v1.createFiberFromFragment
local createFiberFromText = v1.createFiberFromText
local createFiberFromPortal = v1.createFiberFromPortal
local isCompatibleFamilyForHotReloading = require(script.Parent["ReactFiberHotReloading.new"]).isCompatibleFamilyForHotReloading
local v2 = {}
local u102 = nil
local u104 = nil

local function u105(a1, a2) -- Line: 93
end

if __DEV__ then
    u102 = false
    local u103 = {}
    u104 = {}

    function u105(a1, a2) -- Line: 115; upvalues: invariant (val), getComponentName (val), u103 (ref), console (val)
        if a1 ~= nil and type(a1) == "table" then
            if a1._store and not a1._store.validated and a1.key == nil then
                local v1 = false

                if a1._store ~= nil then
                    v1 = type(a1._store) == "table"
                end

                invariant(v1, "React Component in warnForMissingKey should have a _store. This error is likely caused by a bug in React. Please file an issue.")

                a1._store.validated = true
                local v2 = getComponentName(a2.type) or "Component"

                if u103[v2] then
                    return
                end

                u103[v2] = true
                console.error("Each child in a list should have a unique \"key\" prop. See https://reactjs.org/link/warning-keys for more information.")
            end
        end
    end
end

local isArray = Array.isArray

function coerceRef(a1, a2, a3) -- Line: 146; upvalues: __DEV__ (val), getComponentName (val), Error (val)
    local ref = a3.ref

    if ref ~= nil and type(ref) == "string" then
        if not a3._owner or not a3._self or a3._owner.stateNode == a3._self then
            error(Error.new(string.format("Component \"%s\" contains the string ref \"%s\". Support for string refs has been removed. We recommend using useRef() or createRef() instead. Learn more about using refs safely here: https://reactjs.org/link/strict-mode-string-ref", if not __DEV__ then "<enable __DEV__ mode for component names>" else getComponentName(a1.type) or "Component", (tostring(ref)))))
        end

        if not a3._owner then
            error("Expected ref to be a function or an object returned by React.createRef(), or nil.")
        end
    end

    return ref
end

local function warnOnFunctionType(a1)
    -- Line: 319
    -- upvalues: __DEV__ (val), getComponentName (val), u104 (ref), console (val)
    if __DEV__ then
        local v1 = getComponentName(a1.type) or "Component"

        if u104[v1] then
            return
        end

        u104[v1] = true
        console.error("Functions are not valid as a React child. This may happen if you return a Component instead of <Component /> from render. Or maybe you meant to call this function rather than return it.")
    end
end

function resolveLazyType(a1) -- Line: 338; upvalues: describeError (val)
    local success, result = xpcall(a1._init, describeError, a1._payload)

    if not success then
        return a1
    end

    return result
end

local function ChildReconciler(a1)
    -- Line: 356
    -- upvalues: Deletion (val), createWorkInProgress (val), ReactFeatureFlags (val), Placement (val), HostText (val)
    -- upvalues: createFiberFromText (val), __DEV__ (val), isCompatibleFamilyForHotReloading (val)
    -- upvalues: enableBlocksAPI (val), Block (val), REACT_LAZY_TYPE (val), REACT_BLOCK_TYPE (val)
    -- upvalues: createFiberFromElement (val), HostPortal (val), createFiberFromPortal (val), Fragment (val)
    -- upvalues: createFiberFromFragment (val), REACT_ELEMENT_TYPE (val), REACT_PORTAL_TYPE (val)
    -- upvalues: enableLazyElements (val), getComponentName (val), u104 (ref), console (val), REACT_FRAGMENT_TYPE (val)
    -- upvalues: u105 (ref), u102 (ref), isArray (val), getIteratorFn (val)
    local createChild, reconcileChildFibers, updateFromMap, updateSlot, warnOnInvalidKey

    local function deleteChild(a1_2, a2) -- Line: 357; upvalues: a1 (val), Deletion (upval)
        if not a1 then
            return
        end

        local deletions = a1_2.deletions

        if deletions ~= nil then
            table.insert(deletions, a2)
            return
        end

        a1_2.deletions = {a2}
        a1_2.flags = bit32.bor(a1_2.flags, Deletion)
    end

    local function deleteRemainingChildren(a1_2, a2) -- Line: 371; upvalues: a1 (val), Deletion (upval)
        local deletions

        if not a1 then
            return nil
        end

        local sibling = a2
        local v1 = a1_2

        while sibling ~= nil do
            if a1 then
                deletions = v1.deletions

                if deletions ~= nil then
                    table.insert(deletions, sibling)
                else
                    v1.deletions = {sibling}
                    v1.flags = bit32.bor(v1.flags, Deletion)
                end
            end

            sibling = sibling.sibling
        end

        return nil
    end

    local function mapRemainingChildren(a1, a2) -- Line: 390
        local v1 = {}
        local sibling = a2

        while sibling ~= nil do
            if sibling.key == nil then
                v1[sibling.index] = sibling
            else
                v1[sibling.key] = sibling
            end

            sibling = sibling.sibling
        end

        return v1
    end

    local function useFiber(a1, a2) -- Line: 412; upvalues: createWorkInProgress (upval), ReactFeatureFlags (upval)
        local v1 = createWorkInProgress(a1, a2)
        v1.index = 1

        if not ReactFeatureFlags.enableWorkLoopTrims then
            v1.sibling = nil
            return v1
        end

        if v1.sibling == nil then
            return v1
        end

        v1.sibling = nil

        return v1
    end

    local function placeChild(a1_2, a2, a3)
        -- Line: 430
        -- upvalues: a1 (val), Placement (upval)
        -- types: a2: number, a3: number
        a1_2.index = a3

        if not a1 then
            return a2
        end

        local alternate = a1_2.alternate

        if alternate == nil then
            a1_2.flags = bit32.bor(a1_2.flags, Placement)
            return a2
        end

        local index = alternate.index

        if not (index < a2) then
            return index
        end

        a1_2.flags = bit32.bor(a1_2.flags, Placement)

        return a2
    end

    local function placeSingleChild(a1_2) -- Line: 458; upvalues: a1 (val), Placement (upval)
        if a1 and a1_2.alternate == nil then
            a1_2.flags = bit32.bor(a1_2.flags, Placement)
        end

        return a1_2
    end

    local function updateTextNode(a1, a2, a3, a4)
        -- Line: 467
        -- upvalues: HostText (upval), createFiberFromText (upval), createWorkInProgress (upval)
        -- upvalues: ReactFeatureFlags (upval)
        -- types: a3: string
        local v1

        if a2 ~= nil and a2.tag == HostText then
            v1 = createWorkInProgress(a2, a3)
            v1.index = 1

            if not ReactFeatureFlags.enableWorkLoopTrims or v1.sibling ~= nil then
                v1.sibling = nil
            end

            v1.return_ = a1

            return v1
        end

        v1 = createFiberFromText(a3, a1.mode, a4)
        v1.return_ = a1

        return v1
    end

    local function updateElement(a1, a2, a3, a4, a5)
        -- Line: 487
        -- upvalues: __DEV__ (upval), isCompatibleFamilyForHotReloading (upval), createWorkInProgress (upval)
        -- upvalues: ReactFeatureFlags (upval), enableBlocksAPI (upval), Block (upval), REACT_LAZY_TYPE (upval)
        -- upvalues: REACT_BLOCK_TYPE (upval), createFiberFromElement (upval)
        local props_2, v1, v2

        if a2 == nil then
            v1 = createFiberFromElement(a3, a1.mode, a4, a5)
            v1.ref = coerceRef(a1, a2, a3)
            v1.return_ = a1

            return v1
        end

        if a2.elementType == a3.type then
            props_2 = a3.props
            v1 = createWorkInProgress(a2, props_2)
            v1.index = 1

            if not ReactFeatureFlags.enableWorkLoopTrims or v1.sibling ~= nil then
                v1.sibling = nil
            end

            if not ReactFeatureFlags.enableWorkLoopTrims then
                v1.ref = coerceRef(a1, a2, a3)
            else
                v2 = coerceRef(a1, a2, a3)

                if v2 ~= nil or v1.ref ~= nil then
                    v1.ref = v2
                end
            end

            v1.return_ = a1

            if __DEV__ then
                v1._debugSource = a3._source
                v1._debugOwner = a3._owner
            end

            return v1
        end

        if __DEV__ and isCompatibleFamilyForHotReloading(a2, a3) then
            props_2 = a3.props
            v1 = createWorkInProgress(a2, props_2)
            v1.index = 1

            if not ReactFeatureFlags.enableWorkLoopTrims or v1.sibling ~= nil then
                v1.sibling = nil
            end

            if not ReactFeatureFlags.enableWorkLoopTrims then
                v1.ref = coerceRef(a1, a2, a3)
            else
                v2 = coerceRef(a1, a2, a3)

                if v2 ~= nil or v1.ref ~= nil then
                    v1.ref = v2
                end
            end

            v1.return_ = a1

            if __DEV__ then
                v1._debugSource = a3._source
                v1._debugOwner = a3._owner
            end

            return v1
        end

        if enableBlocksAPI and a2.tag == Block then
            local type_2 = a3.type

            if type(type_2) == "table" and type_2["$$typeof"] == REACT_LAZY_TYPE then
                type_2 = resolveLazyType(type_2)
            end

            if type_2["$$typeof"] == REACT_BLOCK_TYPE and type_2._render == a2.type._render then
                local props = a3.props
                v2 = createWorkInProgress(a2, props)
                v2.index = 1

                if not ReactFeatureFlags.enableWorkLoopTrims or v2.sibling ~= nil then
                    v2.sibling = nil
                end

                v2.return_ = a1
                v2.type = type_2

                if __DEV__ then
                    v2._debugSource = a3._source
                    v2._debugOwner = a3._owner
                end

                return v2
            end
        end

        v1 = createFiberFromElement(a3, a1.mode, a4, a5)
        v1.ref = coerceRef(a1, a2, a3)
        v1.return_ = a1

        return v1
    end

    local function updatePortal(a1, a2, a3, a4, a5)
        -- Line: 549
        -- upvalues: HostPortal (upval), createFiberFromPortal (upval), createWorkInProgress (upval)
        -- upvalues: ReactFeatureFlags (upval)
        local v1

        if a2 ~= nil
            and a2.tag == HostPortal
            and a2.stateNode.containerInfo == a3.containerInfo
            and a2.stateNode.implementation == a3.implementation then
            local children = a3.children or {}
            v1 = createWorkInProgress(a2, children)
            v1.index = 1

            if not ReactFeatureFlags.enableWorkLoopTrims or v1.sibling ~= nil then
                v1.sibling = nil
            end

            v1.return_ = a1

            return v1
        end

        v1 = createFiberFromPortal(a3, a1.mode, a4, a5)
        v1.return_ = a1

        return v1
    end

    local function updateFragment(a1, a2, a3, a4, a5)
        -- Line: 577
        -- upvalues: Fragment (upval), createFiberFromFragment (upval), createWorkInProgress (upval)
        -- upvalues: ReactFeatureFlags (upval)
        -- types: a5: string?
        local v1

        if a2 ~= nil and a2.tag == Fragment then
            v1 = createWorkInProgress(a2, a3)
            v1.index = 1

            if not ReactFeatureFlags.enableWorkLoopTrims or v1.sibling ~= nil then
                v1.sibling = nil
            end

            v1.return_ = a1

            return v1
        end

        v1 = createFiberFromFragment(a3, a1.mode, a4, a5)
        v1.return_ = a1

        return v1
    end

    local function assignStableKey(a1, a2) -- Line: 604; types: a2: table
        if a2.key ~= nil then
            return
        end

        local v1 = type(a1)

        if v1 ~= "string" and v1 ~= "number" then
            if v1 == "table" then
                a2.key = tostring(a1)
            end

            return
        end

        a2.key = a1
    end

    local function resolveStableKey(a1, a2) -- Line: 623; types: a2: table
        local key = a2.key

        if key ~= nil then
            return key
        end

        local v1 = type(a1)

        if v1 ~= "string" and v1 ~= "number" then
            if v1 == "table" then
                return (tostring(a1))
            end

            return nil
        end

        return a1
    end

    function createChild(a1, a2, a3, a4)
        -- Line: 637
        -- upvalues: ReactFeatureFlags (upval), REACT_ELEMENT_TYPE (upval), createFiberFromElement (upval)
        -- upvalues: REACT_PORTAL_TYPE (upval), createFiberFromPortal (upval), REACT_LAZY_TYPE (upval)
        -- upvalues: enableLazyElements (upval), createChild (val), createFiberFromFragment (upval)
        -- upvalues: createFiberFromText (upval), __DEV__ (upval), getComponentName (upval), u104 (upval)
        -- upvalues: console (upval)
        local v1, v2, v3, v4

        if a2 == nil then
            return nil
        end

        local v5 = type(a2)

        if v5 ~= "table" then
            if v5 ~= "string" and v5 ~= "number" then
                if __DEV__ and v5 == "function" and __DEV__ then
                    v1 = getComponentName(a1.type) or "Component"

                    if not u104[v1] then
                        u104[v1] = true
                        console.error("Functions are not valid as a React child. This may happen if you return a Component instead of <Component /> from render. Or maybe you meant to call this function rather than return it.")
                    end
                end

                return nil
            end

            v1 = createFiberFromText(tostring(a2), a1.mode, a3)
            v1.return_ = a1

            return v1
        end

        v1 = a2["$$typeof"]

        if not ReactFeatureFlags.fixStableKeyMutation then
            if a2.key == nil then
                v2 = type(a4)

                if v2 == "string" or v2 == "number" then
                    a2.key = a4
                elseif v2 == "table" then
                    a2.key = tostring(a4)
                end
            end

            if v1 == REACT_ELEMENT_TYPE then
                v2 = createFiberFromElement(a2, a1.mode, a3)
                v2.ref = coerceRef(a1, nil, a2)
                v2.return_ = a1

                return v2
            end

            if v1 == REACT_PORTAL_TYPE then
                v2 = createFiberFromPortal(a2, a1.mode, a3)
                v2.return_ = a1

                return v2
            end

            if v1 == REACT_LAZY_TYPE and enableLazyElements then
                return createChild(a1, a2._init(a2._payload), a3)
            end

            v2 = createFiberFromFragment(a2, a1.mode, a3, nil)
            v2.return_ = a1

            return v2
        end

        if v1 == REACT_ELEMENT_TYPE then
            local key = a2.key

            if key == nil then
                v4 = type(a4)
                v2 = if v4 == "string" then
                    a4
                else
                    if v4 ~= "number" then if v4 ~= "table" then nil else tostring(a4) else a4
            else
                v2 = key
            end

            v3 = createFiberFromElement(a2, a1.mode, a3, v2)
            v3.ref = coerceRef(a1, nil, a2)
            v3.return_ = a1

            return v3
        end

        if v1 == REACT_PORTAL_TYPE then
            local key_2 = a2.key

            if key_2 == nil then
                v4 = type(a4)
                v2 = if v4 == "string" then
                    a4
                else
                    if v4 ~= "number" then if v4 ~= "table" then nil else tostring(a4) else a4
            else
                v2 = key_2
            end

            v3 = createFiberFromPortal(a2, a1.mode, a3, v2)
            v3.return_ = a1

            return v3
        end

        if v1 == REACT_LAZY_TYPE and enableLazyElements then
            local _payload = a2._payload
            local _init = a2._init
            local key_3 = a2.key

            if key_3 == nil then
                local v6 = type(a4)
                v4 = if v6 == "string" then
                    a4
                else
                    if v6 ~= "number" then if v6 ~= "table" then nil else tostring(a4) else a4
            else
                v4 = key_3
            end

            return createChild(a1, _init(_payload), a3, v4)
        end

        v2 = createFiberFromFragment(a2, a1.mode, a3, nil)
        v2.return_ = a1

        return v2
    end

    function updateSlot(a1, a2, a3, a4, a5)
        -- Line: 742
        -- upvalues: ReactFeatureFlags (upval), REACT_ELEMENT_TYPE (upval), REACT_FRAGMENT_TYPE (upval)
        -- upvalues: Fragment (upval), createFiberFromFragment (upval), createWorkInProgress (upval)
        -- upvalues: updateElement (val), REACT_PORTAL_TYPE (upval), updatePortal (val), REACT_LAZY_TYPE (upval)
        -- upvalues: enableLazyElements (upval), updateSlot (val), HostText (upval), createFiberFromText (upval)
        -- upvalues: __DEV__ (upval), getComponentName (upval), u104 (upval), console (upval)
        local v1, v2, v3, v4, v5, v6, v7, v8

        if a3 == nil then
            return nil
        end

        local key = if a2 == nil then nil else a2.key
        local v9 = type(a3)

        if v9 ~= "table" then
            if v9 ~= "string" and v9 ~= "number" then
                if __DEV__ and v9 == "function" and __DEV__ then
                    v6 = getComponentName(a1.type) or "Component"

                    if not u104[v6] then
                        u104[v6] = true
                        console.error("Functions are not valid as a React child. This may happen if you return a Component instead of <Component /> from render. Or maybe you meant to call this function rather than return it.")
                    end
                end

                return nil
            end

            if key ~= nil then
                return nil
            end

            v7 = tostring(a3)

            if a2 ~= nil and a2.tag == HostText then
                v8 = createWorkInProgress(a2, v7)
                v8.index = 1

                if not ReactFeatureFlags.enableWorkLoopTrims or v8.sibling ~= nil then
                    v8.sibling = nil
                end

                v8.return_ = a1

                return v8
            end

            v8 = createFiberFromText(v7, a1.mode, a4)
            v8.return_ = a1

            return v8
        end

        v6 = a3["$$typeof"]

        if not ReactFeatureFlags.fixStableKeyMutation then
            if a3.key == nil then
                v7 = type(a5)

                if v7 == "string" or v7 == "number" then
                    a3.key = a5
                elseif v7 == "table" then
                    a3.key = tostring(a5)
                end
            end

            if v6 == REACT_ELEMENT_TYPE then
                if a3.key ~= key then
                    return nil
                end

                if a3.type ~= REACT_FRAGMENT_TYPE then
                    return (updateElement(a1, a2, a3, a4))
                end

                local children_2 = a3.props.children

                if a2 ~= nil and a2.tag == Fragment then
                    v3 = createWorkInProgress(a2, children_2)
                    v3.index = 1

                    if not ReactFeatureFlags.enableWorkLoopTrims or v3.sibling ~= nil then
                        v3.sibling = nil
                    end

                    v3.return_ = a1

                    return v3
                end

                v3 = createFiberFromFragment(children_2, a1.mode, a4, key)
                v3.return_ = a1

                return v3
            end

            if v6 == REACT_PORTAL_TYPE then
                if a3.key == key then
                    return (updatePortal(a1, a2, a3, a4))
                end

                return nil
            end

            if v6 == REACT_LAZY_TYPE then
                if enableLazyElements then
                    return updateSlot(a1, a2, a3._init(a3._payload), a4)
                end
            end

            v2, v4, v1, v5 = a2, a3, a1, a4

            if key ~= nil then
                return nil
            end

            if v2 ~= nil and v2.tag == Fragment then
                v8 = createWorkInProgress(v2, v4)
                v8.index = 1

                if not ReactFeatureFlags.enableWorkLoopTrims or v8.sibling ~= nil then
                    v8.sibling = nil
                end

                v8.return_ = v1

                return v8
            end

            v8 = createFiberFromFragment(v4, v1.mode, v5, nil)
            v8.return_ = v1

            return v8
        end

        if v6 == REACT_ELEMENT_TYPE then
            local v10
            local key_2 = a3.key

            if key_2 == nil then
                v3 = type(a5)
                v7 = if v3 == "string" then
                    a5
                else
                    if v3 ~= "number" then if v3 ~= "table" then nil else tostring(a5) else a5
            else
                v7 = key_2
            end

            if v7 ~= key then
                return nil
            end

            if a3.type ~= REACT_FRAGMENT_TYPE then
                return (updateElement(a1, a2, a3, a4, v7))
            end

            local children = a3.props.children

            if a2 ~= nil and a2.tag == Fragment then
                v10 = createWorkInProgress(a2, children)
                v10.index = 1

                if not ReactFeatureFlags.enableWorkLoopTrims or v10.sibling ~= nil then
                    v10.sibling = nil
                end

                v10.return_ = a1

                return v10
            end

            v10 = createFiberFromFragment(children, a1.mode, a4, key)
            v10.return_ = a1

            return v10
        end

        if v6 == REACT_PORTAL_TYPE then
            local key_3 = a3.key

            if key_3 == nil then
                v3 = type(a5)
                v7 = if v3 == "string" then
                    a5
                else
                    if v3 ~= "number" then if v3 ~= "table" then nil else tostring(a5) else a5
            else
                v7 = key_3
            end

            if v7 == key then
                return (updatePortal(a1, a2, a3, a4, v7))
            end

            return nil
        end

        if v6 == REACT_LAZY_TYPE then
            if enableLazyElements then
                local _payload = a3._payload
                local _init = a3._init
                local key_4 = a3.key

                if key_4 == nil then
                    local v11 = type(a5)
                    v3 = if v11 == "string" then
                        a5
                    else
                        if v11 ~= "number" then if v11 ~= "table" then nil else tostring(a5) else a5
                else
                    v3 = key_4
                end

                return updateSlot(a1, a2, _init(_payload), a4, v3)
            end
        end

        v2, v4, v1, v5 = a2, a3, a1, a4

        if key ~= nil then
            return nil
        end

        if v2 ~= nil and v2.tag == Fragment then
            v8 = createWorkInProgress(v2, v4)
            v8.index = 1

            if not ReactFeatureFlags.enableWorkLoopTrims or v8.sibling ~= nil then
                v8.sibling = nil
            end

            v8.return_ = v1

            return v8
        end

        v8 = createFiberFromFragment(v4, v1.mode, v5, nil)
        v8.return_ = v1

        return v8
    end

    function updateFromMap(a1, a2, a3, a4, a5, a6)
        -- Line: 882
        -- upvalues: ReactFeatureFlags (upval), REACT_ELEMENT_TYPE (upval), REACT_FRAGMENT_TYPE (upval)
        -- upvalues: Fragment (upval), createFiberFromFragment (upval), createWorkInProgress (upval)
        -- upvalues: updateElement (val), REACT_PORTAL_TYPE (upval), updatePortal (val), REACT_LAZY_TYPE (upval)
        -- upvalues: enableLazyElements (upval), updateFromMap (val), HostText (upval), createFiberFromText (upval)
        -- upvalues: __DEV__ (upval), getComponentName (upval), u104 (upval), console (upval)
        -- types: a1: table, a3: number
        local v1, v2, v3, v4

        if a4 == nil then
            return nil
        end

        local v5 = type(a4)

        if v5 ~= "table" then
            local v6

            if v5 ~= "string" and v5 ~= "number" then
                if __DEV__ and v5 == "function" and __DEV__ then
                    v6 = getComponentName(a2.type) or "Component"

                    if not u104[v6] then
                        u104[v6] = true
                        console.error("Functions are not valid as a React child. This may happen if you return a Component instead of <Component /> from render. Or maybe you meant to call this function rather than return it.")
                    end
                end

                return nil
            end

            v6 = a1[a3] or nil
            v4 = tostring(a4)

            if v6 ~= nil and v6.tag == HostText then
                v1 = createWorkInProgress(v6, v4)
                v1.index = 1

                if not ReactFeatureFlags.enableWorkLoopTrims or v1.sibling ~= nil then
                    v1.sibling = nil
                end

                v1.return_ = a2

                return v1
            end

            v1 = createFiberFromText(v4, a2.mode, a5)
            v1.return_ = a2

            return v1
        end

        local v7 = a4["$$typeof"]

        if not ReactFeatureFlags.fixStableKeyMutation then
            if a4.key == nil then
                v4 = type(a6)

                if v4 == "string" or v4 == "number" then
                    a4.key = a6
                elseif v4 == "table" then
                    a4.key = tostring(a6)
                end
            end

            if v7 == REACT_ELEMENT_TYPE then
                v4 = a1[if a4.key ~= nil then a4.key else a3]

                if a4.type ~= REACT_FRAGMENT_TYPE then
                    return (updateElement(a2, v4, a4, a5))
                end

                local children_2 = a4.props.children
                local key_5 = a4.key

                if v4 ~= nil and v4.tag == Fragment then
                    v3 = createWorkInProgress(v4, children_2)
                    v3.index = 1

                    if not ReactFeatureFlags.enableWorkLoopTrims or v3.sibling ~= nil then
                        v3.sibling = nil
                    end

                    v3.return_ = a2

                    return v3
                end

                v3 = createFiberFromFragment(children_2, a2.mode, a5, key_5)
                v3.return_ = a2

                return v3
            end

            if v7 == REACT_PORTAL_TYPE then
                return (updatePortal(a2, a1[if a4.key ~= nil then a4.key else a3], a4, a5))
            end

            if v7 == REACT_LAZY_TYPE and enableLazyElements then
                return updateFromMap(a1, a2, a3, a4._init(a4._payload), a5)
            end

            v4 = a1[a3]

            if v4 ~= nil and v4.tag == Fragment then
                v2 = createWorkInProgress(v4, a4)
                v2.index = 1

                if not ReactFeatureFlags.enableWorkLoopTrims or v2.sibling ~= nil then
                    v2.sibling = nil
                end

                v2.return_ = a2

                return v2
            end

            v2 = createFiberFromFragment(a4, a2.mode, a5, nil)
            v2.return_ = a2

            return v2
        end

        if v7 == REACT_ELEMENT_TYPE then
            local key = a4.key

            if key == nil then
                v2 = type(a6)
                v4 = if v2 == "string" then
                    a6
                else
                    if v2 ~= "number" then if v2 ~= "table" then nil else tostring(a6) else a6
            else
                v4 = key
            end

            v1 = a1[if v4 ~= nil then v4 else a3]

            if a4.type ~= REACT_FRAGMENT_TYPE then
                return (updateElement(a2, v1, a4, a5, v4))
            end

            local children = a4.props.children

            if v1 ~= nil and v1.tag == Fragment then
                v3 = createWorkInProgress(v1, children)
                v3.index = 1

                if not ReactFeatureFlags.enableWorkLoopTrims or v3.sibling ~= nil then
                    v3.sibling = nil
                end

                v3.return_ = a2

                return v3
            end

            v3 = createFiberFromFragment(children, a2.mode, a5, v4)
            v3.return_ = a2

            return v3
        end

        if v7 == REACT_PORTAL_TYPE then
            local key_2 = a4.key

            if key_2 == nil then
                v2 = type(a6)
                v4 = if v2 == "string" then
                    a6
                else
                    if v2 ~= "number" then if v2 ~= "table" then nil else tostring(a6) else a6
            else
                v4 = key_2
            end

            return (updatePortal(a2, a1[if v4 ~= nil then v4 else a3], a4, a5, v4))
        end

        if v7 == REACT_LAZY_TYPE and enableLazyElements then
            local _payload = a4._payload
            local _init = a4._init
            local key_3 = a4.key

            if key_3 == nil then
                v3 = type(a6)
                v2 = if v3 == "string" then
                    a6
                else
                    if v3 ~= "number" then if v3 ~= "table" then nil else tostring(a6) else a6
            else
                v2 = key_3
            end

            return updateFromMap(a1, a2, a3, _init(_payload), a5, v2)
        end

        v4 = a1[a3]

        if v4 ~= nil and v4.tag == Fragment then
            v2 = createWorkInProgress(v4, a4)
            v2.index = 1

            if not ReactFeatureFlags.enableWorkLoopTrims or v2.sibling ~= nil then
                v2.sibling = nil
            end

            v2.return_ = a2

            return v2
        end

        v2 = createFiberFromFragment(a4, a2.mode, a5, nil)
        v2.return_ = a2

        return v2
    end

    function warnOnInvalidKey(a1, a2, a3)
        -- Line: 1033
        -- upvalues: __DEV__ (upval), REACT_ELEMENT_TYPE (upval), REACT_PORTAL_TYPE (upval), u105 (upval)
        -- upvalues: console (upval), REACT_LAZY_TYPE (upval), enableLazyElements (upval), warnOnInvalidKey (val)
        -- types: a2: table?
        if not __DEV__ then
            return a2
        end

        if a1 ~= nil and type(a1) == "table" then
            local v1 = a1["$$typeof"]

            if v1 ~= REACT_ELEMENT_TYPE and v1 ~= REACT_PORTAL_TYPE then
                if v1 == REACT_LAZY_TYPE and enableLazyElements then
                    warnOnInvalidKey(a1._init(a1._payload), a2, a3)
                end

                return a2
            end

            u105(a1, a3)

            local key = a1.key

            if type(key) ~= "string" then
                return a2
            end

            if a2 == nil then
                return {[key] = true}
            end

            if not a2[key] then
                a2[key] = true
                return a2
            end

            console.error("Encountered two children with the same key, `%s`. Keys should be unique so that components maintain their identity across updates. Non-unique keys may cause children to be duplicated and/or omitted — the behavior is unsupported and could change in a future version.", key)

            return a2
        end

        return a2
    end

    local function reconcileChildrenArray(a1_2, a2, a3, a4)
        -- Line: 1075
        -- upvalues: __DEV__ (upval), warnOnInvalidKey (val), updateSlot (val), a1 (val), Deletion (upval)
        -- upvalues: Placement (upval), createChild (val), mapRemainingChildren (val), updateFromMap (val)
        -- types: a3: table
        local alternate, alternate_3, deletions, index, index_3, sibling, v1, v2, v3, v4, v5, v6

        if __DEV__ then
            v6 = nil

            for i, j in a3 do
                v6 = warnOnInvalidKey(j, v6, a1_2)
            end
        end

        v6 = nil
        local v7 = nil
        local v8 = a2
        local v9 = 1
        local v10 = 1
        local v11 = #a3

        while v8 ~= nil do
            if not (v10 <= v11) then
                break
            end

            if not (v10 < v8.index) then
                sibling = v8.sibling
            else
                sibling = v8
                v8 = nil
            end

            v2 = a3[v10]

            if (if v2 == nil then
                updateSlot(a1_2, v8, v2, a4)
            else
                if type(v2) ~= "table" then
                    updateSlot(a1_2, v8, v2, a4)
                else
                    if v2["$$typeof"] == nil then
                        updateSlot(a1_2, v8, v2, a4)
                    else
                        updateSlot(a1_2, v8, v2, a4, v10))
                == nil then
                if v8 ~= nil then
                    break
                end

                v8 = sibling
                break
            end

            if a1 and v8 and v1.alternate == nil and a1 then
                deletions = a1_2.deletions

                if deletions ~= nil then
                    table.insert(deletions, v8)
                else
                    a1_2.deletions = {v8}
                    a1_2.flags = bit32.bor(a1_2.flags, Deletion)
                end
            end

            v4 = v9
            v1.index = v10

            if a1 then
                alternate = v1.alternate

                if alternate == nil then
                    v1.flags = bit32.bor(v1.flags, Placement)
                    v9 = v4
                else
                    index = alternate.index

                    if not (index < v4) then
                        v9 = index
                    else
                        v1.flags = bit32.bor(v1.flags, Placement)
                        v9 = v4
                    end
                end
            else
                v9 = v4
            end

            if v7 ~= nil then
                v7.sibling = v1
            else
                v6 = v1
            end

            v7 = v1
            v8 = sibling
            v10 = v10 + 1
        end

        if v11 < v10 then
            local deletions_2

            if not a1 then
                return v6
            end

            local sibling_2 = v8

            while sibling_2 ~= nil do
                if a1 then
                    deletions_2 = a1_2.deletions

                    if deletions_2 ~= nil then
                        table.insert(deletions_2, sibling_2)
                    else
                        a1_2.deletions = {sibling_2}
                        a1_2.flags = bit32.bor(a1_2.flags, Deletion)
                    end
                end

                sibling_2 = sibling_2.sibling
            end

            return v6
        end

        if v8 == nil then
            local alternate_2, index_2

            while v10 <= v11 do
                v2 = a3[v10]
                v1 = if v2 == nil then
                    createChild(a1_2, v2, a4)
                else
                    if type(v2) ~= "table" then
                        createChild(a1_2, v2, a4)
                    else
                        if v2["$$typeof"] == nil then
                            createChild(a1_2, v2, a4)
                        else
                            createChild(a1_2, v2, a4, v10)

                if v1 ~= nil then
                    v4 = v9
                    v1.index = v10

                    if a1 then
                        alternate_2 = v1.alternate

                        if alternate_2 == nil then
                            v1.flags = bit32.bor(v1.flags, Placement)
                            v9 = v4
                        else
                            index_2 = alternate_2.index

                            if not (index_2 < v4) then
                                v9 = index_2
                            else
                                v1.flags = bit32.bor(v1.flags, Placement)
                                v9 = v4
                            end
                        end
                    else
                        v9 = v4
                    end

                    if v7 ~= nil then
                        v7.sibling = v1
                    else
                        v6 = v1
                    end

                    v7 = v1
                end

                v10 = v10 + 1
            end

            return v6
        end

        v1 = mapRemainingChildren(a1_2, v8)

        while v10 <= v11 do
            v3 = a3[v10]
            v2 = if v3 == nil then
                updateFromMap(v1, a1_2, v10, v3, a4)
            else
                if type(v3) ~= "table" then
                    updateFromMap(v1, a1_2, v10, v3, a4)
                else
                    if v3["$$typeof"] == nil then
                        updateFromMap(v1, a1_2, v10, v3, a4)
                    else
                        updateFromMap(v1, a1_2, v10, v3, a4, v10)

            if v2 ~= nil then
                if a1 and v2.alternate ~= nil then
                    v1[if v2.key ~= nil then v2.key else v10] = nil
                end

                v5 = v9
                v2.index = v10

                if a1 then
                    alternate_3 = v2.alternate

                    if alternate_3 == nil then
                        v2.flags = bit32.bor(v2.flags, Placement)
                        v9 = v5
                    else
                        index_3 = alternate_3.index

                        if not (index_3 < v5) then
                            v9 = index_3
                        else
                            v2.flags = bit32.bor(v2.flags, Placement)
                            v9 = v5
                        end
                    end
                else
                    v9 = v5
                end

                if v7 ~= nil then
                    v7.sibling = v2
                else
                    v6 = v2
                end

                v7 = v2
            end

            v10 = v10 + 1
        end

        if a1 then
            local deletions_3

            for k, n in v1 do
                if a1 then
                    deletions_3 = a1_2.deletions

                    if deletions_3 ~= nil then
                        table.insert(deletions_3, n)
                    else
                        a1_2.deletions = {n}
                        a1_2.flags = bit32.bor(a1_2.flags, Deletion)
                    end
                end
            end
        end

        return v6
    end

    local function reconcileChildrenIterator(a1_2, a2, a3, a4, a5)
        -- Line: 1299
        -- upvalues: __DEV__ (upval), u102 (upval), console (upval), warnOnInvalidKey (val), updateSlot (val), a1 (val)
        -- upvalues: Deletion (upval), Placement (upval), createChild (val), mapRemainingChildren (val)
        -- upvalues: updateFromMap (val)
        -- types: a5: function
        local alternate, alternate_3, deletions, index, index_3, sibling, v1, v2, v3, v4, v5, v6

        if __DEV__ then
            if a3.entries == a5 then
                if not u102 then
                    console.error("Using Maps as children is not supported. Use an array of keyed ReactElements instead.")
                end

                u102 = true
            end

            v4 = a5(a3)

            if v4 then
                v5 = nil
                v6 = v4.next()

                while not v6.done do
                    v5 = warnOnInvalidKey((v4.next()).value, v5, a1_2)
                end
            end
        end

        v4 = a5(a3)
        v5 = nil
        v6 = nil
        local v7 = a2
        local v8 = 1
        local v9 = 1
        local v10 = v4.next()

        while v7 ~= nil do
            if v10.done then
                break
            end

            if not (v9 < v7.index) then
                sibling = v7.sibling
            else
                sibling = v7
                v7 = nil
            end

            v1 = updateSlot(a1_2, v7, v10.value, a4, v10.key)

            if v1 == nil then
                if v7 ~= nil then
                    break
                end

                v7 = sibling
                break
            end

            if a1 and v7 and v1.alternate == nil and a1 then
                deletions = a1_2.deletions

                if deletions ~= nil then
                    table.insert(deletions, v7)
                else
                    a1_2.deletions = {v7}
                    a1_2.flags = bit32.bor(a1_2.flags, Deletion)
                end
            end

            v2 = v8
            v1.index = v9

            if a1 then
                alternate = v1.alternate

                if alternate == nil then
                    v1.flags = bit32.bor(v1.flags, Placement)
                    v8 = v2
                else
                    index = alternate.index

                    if not (index < v2) then
                        v8 = index
                    else
                        v1.flags = bit32.bor(v1.flags, Placement)
                        v8 = v2
                    end
                end
            else
                v8 = v2
            end

            if v6 ~= nil then
                v6.sibling = v1
            else
                v5 = v1
            end

            v6 = v1
            v7 = sibling
            v9 = v9 + 1
            v10 = v4.next()
        end

        if v10.done then
            local deletions_2

            if not a1 then
                return v5
            end

            local sibling_2 = v7

            while sibling_2 ~= nil do
                if a1 then
                    deletions_2 = a1_2.deletions

                    if deletions_2 ~= nil then
                        table.insert(deletions_2, sibling_2)
                    else
                        a1_2.deletions = {sibling_2}
                        a1_2.flags = bit32.bor(a1_2.flags, Deletion)
                    end
                end

                sibling_2 = sibling_2.sibling
            end

            return v5
        end

        if v7 == nil then
            local alternate_2, index_2

            while not v10.done do
                v1 = createChild(a1_2, v10.value, a4, v10.key)

                if v1 ~= nil then
                    v2 = v8
                    v1.index = v9

                    if a1 then
                        alternate_2 = v1.alternate

                        if alternate_2 == nil then
                            v1.flags = bit32.bor(v1.flags, Placement)
                            v8 = v2
                        else
                            index_2 = alternate_2.index

                            if not (index_2 < v2) then
                                v8 = index_2
                            else
                                v1.flags = bit32.bor(v1.flags, Placement)
                                v8 = v2
                            end
                        end
                    else
                        v8 = v2
                    end

                    if v6 ~= nil then
                        v6.sibling = v1
                    else
                        v5 = v1
                    end

                    v6 = v1
                end

                v9 = v9 + 1
                v10 = v4.next()
            end

            return v5
        end

        v1 = nil

        while not v10.done do
            if not v1 then
                v1 = mapRemainingChildren(a1_2, v7)
            end

            v2 = updateFromMap(v1, a1_2, v9, v10.value, a4, v10.key)

            if v2 ~= nil then
                if a1 and v2.alternate ~= nil then
                    if v2.key ~= nil then
                        v1[v2.key] = nil
                    else
                        v1[v9] = nil
                    end
                end

                v3 = v8
                v2.index = v9

                if a1 then
                    alternate_3 = v2.alternate

                    if alternate_3 == nil then
                        v2.flags = bit32.bor(v2.flags, Placement)
                        v8 = v3
                    else
                        index_3 = alternate_3.index

                        if not (index_3 < v3) then
                            v8 = index_3
                        else
                            v2.flags = bit32.bor(v2.flags, Placement)
                            v8 = v3
                        end
                    end
                else
                    v8 = v3
                end

                if v6 ~= nil then
                    v6.sibling = v2
                else
                    v5 = v2
                end

                v6 = v2
            end

            v9 = v9 + 1
            v10 = v4.next()
        end

        if a1 then
            local deletions_3

            for i, j in v1 do
                if a1 then
                    deletions_3 = a1_2.deletions

                    if deletions_3 ~= nil then
                        table.insert(deletions_3, j)
                    else
                        a1_2.deletions = {j}
                        a1_2.flags = bit32.bor(a1_2.flags, Deletion)
                    end
                end
            end
        end

        return v5
    end

    local function reconcileSingleTextNode(a1_2, a2, a3, a4)
        -- Line: 1512
        -- upvalues: HostText (upval), a1 (val), Deletion (upval), createWorkInProgress (upval)
        -- upvalues: ReactFeatureFlags (upval), createFiberFromText (upval)
        -- types: a3: string
        local v1, v2

        if a2 ~= nil and a2.tag == HostText then
            local sibling = a2.sibling

            if a1 then
                local deletions
                local sibling_2 = sibling

                while sibling_2 ~= nil do
                    if a1 then
                        deletions = a1_2.deletions

                        if deletions ~= nil then
                            table.insert(deletions, sibling_2)
                        else
                            a1_2.deletions = {sibling_2}
                            a1_2.flags = bit32.bor(a1_2.flags, Deletion)
                        end
                    end

                    sibling_2 = sibling_2.sibling
                end
            end

            v2 = createWorkInProgress(a2, a3)
            v2.index = 1

            if not ReactFeatureFlags.enableWorkLoopTrims or v2.sibling ~= nil then
                v2.sibling = nil
            end

            v2.return_ = a1_2

            return v2
        end

        if a1 then
            local deletions_2
            local sibling_3 = a2
            v1 = a4

            while sibling_3 ~= nil do
                if a1 then
                    deletions_2 = a1_2.deletions

                    if deletions_2 ~= nil then
                        table.insert(deletions_2, sibling_3)
                    else
                        a1_2.deletions = {sibling_3}
                        a1_2.flags = bit32.bor(a1_2.flags, Deletion)
                    end
                end

                sibling_3 = sibling_3.sibling
            end
        else
            v1 = a4
        end

        v2 = createFiberFromText(a3, a1_2.mode, v1)
        v2.return_ = a1_2

        return v2
    end

    local function reconcileSingleElement(a1_2, a2, a3, a4)
        -- Line: 1537
        -- upvalues: Fragment (upval), REACT_FRAGMENT_TYPE (upval), a1 (val), Deletion (upval)
        -- upvalues: createWorkInProgress (upval), ReactFeatureFlags (upval), __DEV__ (upval)
        -- upvalues: isCompatibleFamilyForHotReloading (upval), createFiberFromFragment (upval)
        -- upvalues: createFiberFromElement (upval)
        local children, deletions, deletions_2, deletions_3, deletions_4, props_2, sibling, sibling_2, sibling_3,
            sibling_4, sibling_5, v1, v2
        local key = a3.key
        local sibling_6 = a2
        local v3, v4, v5, v6 = a3, a1_2, a2, a4

        while sibling_6 ~= nil do
            if sibling_6.key == key then
                if sibling_6.tag == Fragment then
                    if v3.type ~= REACT_FRAGMENT_TYPE then
                        if not a1 then
                            break
                        end

                        sibling_3 = sibling_6

                        while sibling_3 ~= nil do
                            if a1 then
                                deletions_2 = v4.deletions

                                if deletions_2 ~= nil then
                                    table.insert(deletions_2, sibling_3)
                                else
                                    v4.deletions = {sibling_3}
                                    v4.flags = bit32.bor(v4.flags, Deletion)
                                end
                            end

                            sibling_3 = sibling_3.sibling
                        end

                        break
                    end

                    sibling = sibling_6.sibling

                    if a1 then
                        sibling_2 = sibling

                        while sibling_2 ~= nil do
                            if a1 then
                                deletions = v4.deletions

                                if deletions ~= nil then
                                    table.insert(deletions, sibling_2)
                                else
                                    v4.deletions = {sibling_2}
                                    v4.flags = bit32.bor(v4.flags, Deletion)
                                end
                            end

                            sibling_2 = sibling_2.sibling
                        end
                    end

                    children = v3.props.children
                    v1 = createWorkInProgress(sibling_6, children)
                    v1.index = 1

                    if not ReactFeatureFlags.enableWorkLoopTrims or v1.sibling ~= nil then
                        v1.sibling = nil
                    end

                    v1.return_ = v4

                    if __DEV__ then
                        v1._debugSource = v3._source
                        v1._debugOwner = v3._owner
                    end

                    return v1
                end

                if sibling_6.elementType == v3.type then
                    sibling_4 = sibling_6.sibling

                    if a1 then
                        sibling_5 = sibling_4

                        while sibling_5 ~= nil do
                            if a1 then
                                deletions_3 = v4.deletions

                                if deletions_3 ~= nil then
                                    table.insert(deletions_3, sibling_5)
                                else
                                    v4.deletions = {sibling_5}
                                    v4.flags = bit32.bor(v4.flags, Deletion)
                                end
                            end

                            sibling_5 = sibling_5.sibling
                        end
                    end

                    props_2 = v3.props
                    v1 = createWorkInProgress(sibling_6, props_2)
                    v1.index = 1

                    if not ReactFeatureFlags.enableWorkLoopTrims or v1.sibling ~= nil then
                        v1.sibling = nil
                    end

                    if not ReactFeatureFlags.enableWorkLoopTrims then
                        v1.ref = coerceRef(v4, sibling_6, v3)
                    else
                        v2 = coerceRef(v4, sibling_6, v3)

                        if v2 ~= nil or v1.ref ~= nil then
                            v1.ref = v2
                        end
                    end

                    v1.return_ = v4

                    if __DEV__ then
                        v1._debugSource = v3._source
                        v1._debugOwner = v3._owner
                    end

                    return v1
                end

                if __DEV__ and isCompatibleFamilyForHotReloading(sibling_6, v3) then
                    sibling_4 = sibling_6.sibling

                    if a1 then
                        sibling_5 = sibling_4

                        while sibling_5 ~= nil do
                            if a1 then
                                deletions_3 = v4.deletions

                                if deletions_3 ~= nil then
                                    table.insert(deletions_3, sibling_5)
                                else
                                    v4.deletions = {sibling_5}
                                    v4.flags = bit32.bor(v4.flags, Deletion)
                                end
                            end

                            sibling_5 = sibling_5.sibling
                        end
                    end

                    props_2 = v3.props
                    v1 = createWorkInProgress(sibling_6, props_2)
                    v1.index = 1

                    if not ReactFeatureFlags.enableWorkLoopTrims or v1.sibling ~= nil then
                        v1.sibling = nil
                    end

                    if not ReactFeatureFlags.enableWorkLoopTrims then
                        v1.ref = coerceRef(v4, sibling_6, v3)
                    else
                        v2 = coerceRef(v4, sibling_6, v3)

                        if v2 ~= nil or v1.ref ~= nil then
                            v1.ref = v2
                        end
                    end

                    v1.return_ = v4

                    if __DEV__ then
                        v1._debugSource = v3._source
                        v1._debugOwner = v3._owner
                    end

                    return v1
                end

                if not a1 then
                    break
                end

                sibling_3 = sibling_6

                while sibling_3 ~= nil do
                    if a1 then
                        deletions_2 = v4.deletions

                        if deletions_2 ~= nil then
                            table.insert(deletions_2, sibling_3)
                        else
                            v4.deletions = {sibling_3}
                            v4.flags = bit32.bor(v4.flags, Deletion)
                        end
                    end

                    sibling_3 = sibling_3.sibling
                end

                break
            end

            if a1 then
                deletions_4 = v4.deletions

                if deletions_4 ~= nil then
                    table.insert(deletions_4, sibling_6)
                else
                    v4.deletions = {sibling_6}
                    v4.flags = bit32.bor(v4.flags, Deletion)
                end
            end

            sibling_6 = sibling_6.sibling
        end

        if v3.type == REACT_FRAGMENT_TYPE then
            v1 = createFiberFromFragment(v3.props.children, v4.mode, v6, v3.key)
            v1.return_ = v4

            return v1
        end

        v1 = createFiberFromElement(v3, v4.mode, v6)
        v1.ref = coerceRef(v4, v5, v3)
        v1.return_ = v4

        return v1
    end

    local function reconcileSinglePortal(a1_2, a2, a3, a4)
        -- Line: 1640
        -- upvalues: HostPortal (upval), a1 (val), Deletion (upval), createWorkInProgress (upval)
        -- upvalues: ReactFeatureFlags (upval), createFiberFromPortal (upval)
        local children, deletions, deletions_2, deletions_3, sibling, sibling_2, sibling_3, v1
        local key = a3.key
        local sibling_4 = a2
        local v2, v3, v4 = a3, a1_2, a4

        while sibling_4 ~= nil do
            if sibling_4.key == key then
                if sibling_4.tag == HostPortal
                    and sibling_4.stateNode.containerInfo == v2.containerInfo
                    and sibling_4.stateNode.implementation == v2.implementation then
                    sibling = sibling_4.sibling

                    if a1 then
                        sibling_2 = sibling

                        while sibling_2 ~= nil do
                            if a1 then
                                deletions = v3.deletions

                                if deletions ~= nil then
                                    table.insert(deletions, sibling_2)
                                else
                                    v3.deletions = {sibling_2}
                                    v3.flags = bit32.bor(v3.flags, Deletion)
                                end
                            end

                            sibling_2 = sibling_2.sibling
                        end
                    end

                    children = v2.children or {}
                    v1 = createWorkInProgress(sibling_4, children)
                    v1.index = 1

                    if not ReactFeatureFlags.enableWorkLoopTrims or v1.sibling ~= nil then
                        v1.sibling = nil
                    end

                    v1.return_ = v3

                    return v1
                end

                if not a1 then
                    break
                end

                sibling_3 = sibling_4

                while sibling_3 ~= nil do
                    if a1 then
                        deletions_2 = v3.deletions

                        if deletions_2 ~= nil then
                            table.insert(deletions_2, sibling_3)
                        else
                            v3.deletions = {sibling_3}
                            v3.flags = bit32.bor(v3.flags, Deletion)
                        end
                    end

                    sibling_3 = sibling_3.sibling
                end

                break
            end

            if a1 then
                deletions_3 = v3.deletions

                if deletions_3 ~= nil then
                    table.insert(deletions_3, sibling_4)
                else
                    v3.deletions = {sibling_4}
                    v3.flags = bit32.bor(v3.flags, Deletion)
                end
            end

            sibling_4 = sibling_4.sibling
        end

        v1 = createFiberFromPortal(v2, v3.mode, v4)
        v1.return_ = v3

        return v1
    end

    function reconcileChildFibers(a1_2, a2, a3, a4)
        -- Line: 1679
        -- upvalues: REACT_FRAGMENT_TYPE (upval), isArray (upval), REACT_ELEMENT_TYPE (upval)
        -- upvalues: reconcileSingleElement (val), a1 (val), Placement (upval), REACT_PORTAL_TYPE (upval)
        -- upvalues: reconcileSinglePortal (val), REACT_LAZY_TYPE (upval), enableLazyElements (upval)
        -- upvalues: reconcileChildFibers (val), reconcileChildrenArray (val), reconcileSingleTextNode (val)
        -- upvalues: getIteratorFn (upval), reconcileChildrenIterator (val), __DEV__ (upval), getComponentName (upval)
        -- upvalues: u104 (upval), console (upval), Deletion (upval)
        local children, deletions, sibling, v1, v2, v3, v4, v5
        local v6 = type(a3)
        local v7 = false

        if a3 ~= nil then
            v7 = false

            if v6 == "table" then
                v7 = false

                if a3.type == REACT_FRAGMENT_TYPE then
                    v7 = a3.key == nil
                end
            end
        end

        if not v7 then
            children = a3
        else
            v6 = type(a3.props.children)
        end

        local v8 = isArray(children)
        local v9 = false

        if children ~= nil then
            v9 = false

            if v6 == "table" then
                v9 = not v8
            end
        end

        if not v9 then
            if v8 then
                return (reconcileChildrenArray(a1_2, a2, children, a4))
            end

            if v6 ~= "string" and v6 ~= "number" then
                v1, v2, v3 = a1_2, a2, a4
                v4 = getIteratorFn(children)

                if v4 then
                    return (reconcileChildrenIterator(v1, v2, children, v3, v4))
                end

                if __DEV__ and v6 == "function" and __DEV__ then
                    v5 = getComponentName(v1.type) or "Component"

                    if not u104[v5] then
                        u104[v5] = true
                        console.error("Functions are not valid as a React child. This may happen if you return a Component instead of <Component /> from render. Or maybe you meant to call this function rather than return it.")
                    end
                end

                if children ~= nil then end

                if not a1 then
                    return nil
                end

                sibling = v2

                while sibling ~= nil do
                    if a1 then
                        deletions = v1.deletions

                        if deletions ~= nil then
                            table.insert(deletions, sibling)
                        else
                            v1.deletions = {sibling}
                            v1.flags = bit32.bor(v1.flags, Deletion)
                        end
                    end

                    sibling = sibling.sibling
                end

                return nil
            end

            v4 = reconcileSingleTextNode(a1_2, a2, tostring(children), a4)

            if a1 and v4.alternate == nil then
                v4.flags = bit32.bor(v4.flags, Placement)
            end

            return v4
        end

        v4 = children["$$typeof"]

        if v4 == REACT_ELEMENT_TYPE then
            v5 = reconcileSingleElement(a1_2, a2, children, a4)

            if a1 and v5.alternate == nil then
                v5.flags = bit32.bor(v5.flags, Placement)
            end

            return v5
        end

        if v4 == REACT_PORTAL_TYPE then
            v5 = reconcileSinglePortal(a1_2, a2, children, a4)

            if a1 and v5.alternate == nil then
                v5.flags = bit32.bor(v5.flags, Placement)
            end

            return v5
        end

        if v4 == REACT_LAZY_TYPE then
            if enableLazyElements then
                return reconcileChildFibers(a1_2, a2, children._init(children._payload), a4)
            end
        end

        v1, v2, v3 = a1_2, a2, a4
        v4 = getIteratorFn(children)

        if v4 then
            return (reconcileChildrenIterator(v1, v2, children, v3, v4))
        end

        if __DEV__ and v6 == "function" and __DEV__ then
            v5 = getComponentName(v1.type) or "Component"

            if not u104[v5] then
                u104[v5] = true
                console.error("Functions are not valid as a React child. This may happen if you return a Component instead of <Component /> from render. Or maybe you meant to call this function rather than return it.")
            end
        end

        if children ~= nil then end

        if not a1 then
            return nil
        end

        sibling = v2

        while sibling ~= nil do
            if a1 then
                deletions = v1.deletions

                if deletions ~= nil then
                    table.insert(deletions, sibling)
                else
                    v1.deletions = {sibling}
                    v1.flags = bit32.bor(v1.flags, Deletion)
                end
            end

            sibling = sibling.sibling
        end

        return nil
    end

    return reconcileChildFibers
end

v2.reconcileChildFibers = ChildReconciler(true)
v2.mountChildFibers = ChildReconciler(false)

function v2.cloneChildFibers(a1, a2) -- Line: 1827; upvalues: createWorkInProgress (val)
    if a2.child == nil then
        return
    end

    local child = a2.child
    local sibling = createWorkInProgress(child, child.pendingProps)
    a2.child = sibling
    sibling.return_ = a2

    while child.sibling ~= nil do
        child = child.sibling
        sibling.sibling = createWorkInProgress(child, child.pendingProps)
        sibling = sibling.sibling
        sibling.return_ = a2
    end

    sibling.sibling = nil
end

function v2.resetChildFibers(a1, a2) -- Line: 1854; upvalues: resetWorkInProgress (val)
    local child = a1.child

    while child ~= nil do
        resetWorkInProgress(child, a2)

        child = child.sibling
    end
end

return v2