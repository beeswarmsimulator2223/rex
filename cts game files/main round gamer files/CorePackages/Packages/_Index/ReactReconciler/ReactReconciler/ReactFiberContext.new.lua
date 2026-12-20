-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler["ReactFiberContext.new"]
-- Decompile time: 9.81 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Object = LuauPolyfill.Object
local Error = LuauPolyfill.Error
local __DEV__ = ReactGlobals.__DEV__
local __DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__ = ReactGlobals.__DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__
local console = require(Parent.Shared).console

require(script.Parent.ReactInternalTypes)

local v1 = require(script.Parent["ReactFiberStack.new"])
local isFiberMounted = require(script.Parent.ReactFiberTreeReflection).isFiberMounted
local disableLegacyContext = require(Parent.Shared).ReactFeatureFlags.disableLegacyContext
local ReactWorkTags = require(script.Parent.ReactWorkTags)
local ClassComponent = ReactWorkTags.ClassComponent
local HostRoot = ReactWorkTags.HostRoot
local getComponentName = require(Parent.Shared).getComponentName
local checkPropTypes = require(Parent.Shared).checkPropTypes
local createCursor = v1.createCursor
local push = v1.push
local pop = v1.pop
local u57 = nil

if __DEV__ then
    u57 = {}
end

local u58 = {}

if __DEV__ then
    Object.freeze(u58)
end

local u69 = createCursor(u58)
local u72 = createCursor(false)
local u73 = u58
local isContextProvider = nil

function isContextProvider(a1) -- Line: 163
    if type(a1) == "function" then
        return false
    end

    return a1.childContextTypes ~= nil
end

local function processChildContext(a1, a2, a3)
    -- Line: 221
    -- upvalues: __DEV__ (val), getComponentName (val), u57 (ref), console (val), Error (val)
    -- upvalues: __DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__ (val), checkPropTypes (val), Object (val)
    -- types: a3: table
    local v1
    local stateNode = a1.stateNode
    local childContextTypes = a2.childContextTypes

    if stateNode.getChildContext ~= nil and type(stateNode.getChildContext) == "function" then
        v1 = stateNode:getChildContext()

        for i, j in v1 do
            if childContextTypes[i] == nil then
                error(Error.new(string.format("%s.getChildContext(): key \"%s\" is not defined in childContextTypes.", getComponentName(a2) or "Unknown", i)))
            end
        end

        if __DEV__ or __DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__ then
            checkPropTypes(childContextTypes, nil, v1, "child context", getComponentName(a2) or "Unknown")
        end

        return Object.assign(
            {},
            a3,
            v1
        )
    end

    if __DEV__ then
        v1 = getComponentName(a2) or "Unknown"

        if not u57[v1] then
            u57[v1] = true
            console.error("%s.childContextTypes is specified but there is no getChildContext() method on the instance. You can either define getChildContext() on %s or remove childContextTypes from it.", v1, v1)
        end
    end

    return a3
end

return {
    emptyContextObject = u58,
    getUnmaskedContext = function(a1, a2, a3) -- Line: 70; upvalues: isContextProvider (ref), u73 (ref), u69 (val); types: a3: boolean
        if a3 and isContextProvider(a2) then
            return u73
        end

        return u69.current
    end,
    cacheContext = function(a1, a2, a3) -- Line: 90; types: a2: table, a3: table
        local stateNode = a1.stateNode
        stateNode.__reactInternalMemoizedUnmaskedChildContext = a2
        stateNode.__reactInternalMemoizedMaskedChildContext = a3
    end,
    getMaskedContext = function(a1, a2)
        -- Line: 105
        -- upvalues: u58 (val), __DEV__ (val), __DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__ (val)
        -- upvalues: getComponentName (val), checkPropTypes (val)
        -- types: a2: table
        local type_2 = a1.type

        if type(type_2) == "function" then
            return a2
        end

        local contextTypes = type_2.contextTypes

        if not contextTypes then
            return u58
        end

        local stateNode = a1.stateNode

        if stateNode and stateNode.__reactInternalMemoizedUnmaskedChildContext == a2 then
            return stateNode.__reactInternalMemoizedMaskedChildContext
        end

        local v1 = {}

        for i, j in contextTypes do
            v1[i] = a2[i]
        end

        if __DEV__ or __DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__ then
            checkPropTypes(contextTypes, nil, v1, "context", getComponentName(type_2) or "Unknown")
        end

        if stateNode then
            local stateNode_2 = a1.stateNode
            stateNode_2.__reactInternalMemoizedUnmaskedChildContext = a2
            stateNode_2.__reactInternalMemoizedMaskedChildContext = v1
        end

        return v1
    end,
    hasContextChanged = function() -- Line: 154; upvalues: disableLegacyContext (val), u72 (val)
        if disableLegacyContext then
            return false
        end

        return u72.current
    end,
    popContext = function(a1) -- Line: 178; upvalues: pop (val), u72 (val), u69 (val)
        pop(u72, a1)
        pop(u69, a1)
    end,
    popTopLevelContextObject = function(a1) -- Line: 188; upvalues: pop (val), u72 (val), u69 (val)
        pop(u72, a1)
        pop(u69, a1)
    end,
    pushTopLevelContextObject = function(a1, a2, a3)
        -- Line: 198
        -- upvalues: u69 (val), u58 (val), Error (val), push (val), u72 (val)
        -- types: a2: table, a3: boolean
        if u69.current ~= u58 then
            error(Error.new("Unexpected context found on stack. This error is likely caused by a bug in React. Please file an issue."))
        end

        push(u69, a2, a1)
        push(u72, a3, a1)
    end,
    processChildContext = processChildContext,
    isContextProvider = isContextProvider,
    pushContextProvider = function(a1) -- Line: 281; upvalues: u58 (val), u73 (ref), u69 (val), push (val), u72 (val)
        local stateNode = a1.stateNode
        local __reactInternalMemoizedMergedChildContext = stateNode
            and stateNode.__reactInternalMemoizedMergedChildContext
            or u58
        u73 = u69.current

        push(u69, __reactInternalMemoizedMergedChildContext, a1)
        push(u72, u72.current, a1)

        return true
    end,
    invalidateContextProvider = function(a1, a2, a3)
        -- Line: 304
        -- upvalues: Error (val), processChildContext (val), u73 (ref), pop (val), u72 (val), u69 (val), push (val)
        -- types: a3: boolean
        local stateNode = a1.stateNode

        if not stateNode then
            error(Error.new("Expected to have an instance by this point. This error is likely caused by a bug in React. Please file an issue."))
        end

        if not a3 then
            pop(u72, a1)
            push(u72, a3, a1)

            return
        end

        local v1 = processChildContext(a1, a2, u73)
        stateNode.__reactInternalMemoizedMergedChildContext = v1

        pop(u72, a1)
        pop(u69, a1)
        push(u69, v1, a1)
        push(u72, a3, a1)
    end,
    findCurrentUnmaskedContext = function(a1) -- Line: 345; upvalues: ClassComponent (val), isFiberMounted (val), Error (val), HostRoot (val)
        if a1.tag ~= ClassComponent or not isFiberMounted(a1) then
            error(Error.new("Expected subtree parent to be a mounted class component. This error is likely caused by a bug in React. Please file an issue."))
        end

        local return_ = a1

        while return_.tag ~= HostRoot do
            if return_.tag == ClassComponent and return_.type.childContextTypes ~= nil then
                return return_.stateNode.__reactInternalMemoizedMergedChildContext
            end

            return_ = return_.return_

            if return_ == nil then
                error(Error.new("Found unexpected detached subtree parent. This error is likely caused by a bug in React. Please file an issue."))
                return
            end
        end

        return return_.stateNode.context
    end,
}