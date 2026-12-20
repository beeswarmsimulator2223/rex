-- Script path: game:GetService("CorePackages").Packages._Index.React.React.ReactBaseClasses
-- Decompile time: 10.93 ms

local v1
local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local Object = require(Parent.LuauPolyfill).Object
local console = require(Parent.Shared).console
local enableAllocationTrims = require(Parent.Shared).ReactFeatureFlags.enableAllocationTrims
local ReactNoopUpdateQueue = require(script.Parent.ReactNoopUpdateQueue)
local u24 = {}
local __DEV__ = ReactGlobals.__DEV__
local __COMPAT_WARNINGS__ = ReactGlobals.__COMPAT_WARNINGS__

if __DEV__ then
    Object.freeze(u24)
end

local UninitializedState = require(Parent.Shared).UninitializedState

local function trimPath(a1) -- Line: 52; types: a1: string
    local v1 = string.match(a1, "%.%u[%.%w]-$")

    if v1 then
        return string.gsub(v1, "^%.", "")
    end

    return a1
end

local function warnAboutExistingLifecycle(a1, a2, a3) -- Line: 66; upvalues: console (val)
    console.warn("%s already defined '%s', but it also defining the deprecated Roact method '%s'. %s should only implement one of these methods, preferably using the non-deprecated name.", a1, a3, a2, a1)
end

local function warnAboutDeprecatedLifecycleName(a1, a2, a3)
    -- Line: 76
    -- upvalues: __DEV__ (val), __COMPAT_WARNINGS__ (val), console (val)
    if __DEV__ and __COMPAT_WARNINGS__ then
        local v1, v2 = debug.info(3, "sln")
        local warn = console.warn
        local v3 = string.match(v1, "%.%u[%.%w]-$")

        warn("%s is using method '%s', which is no longer supported and should be updated to '%s'\nFile: %s:%s", a1, a2, a3, if not v3 then v1 else string.gsub(v3, "^%.", ""), (tostring(v2)))
    end
end

local u42 = {
    didMount = "componentDidMount",
    shouldUpdate = "shouldComponentUpdate",
    willUpdate = "UNSAFE_componentWillUpdate",
    didUpdate = "componentDidUpdate",
    willUnmount = "componentWillUnmount",
}

local function handleNewLifecycle(a1, a2, a3)
    -- Line: 98
    -- upvalues: u42 (val), console (val), __DEV__ (val), __COMPAT_WARNINGS__ (val)
    if u42[a2] ~= nil then
        if a1[u42[a2]] ~= nil then
            local __componentName = a1.__componentName
            console.warn("%s already defined '%s', but it also defining the deprecated Roact method '%s'. %s should only implement one of these methods, preferably using the non-deprecated name.", __componentName, u42[a2], a2, __componentName)
        elseif a2 ~= "willUpdate" or not a1.componentWillUpdate then
            local __componentName_3 = a1.__componentName
            local v1 = u42[a2]

            if __DEV__ and __COMPAT_WARNINGS__ then
                local v2, v3 = debug.info(3, "sln")
                local warn = console.warn
                local v4 = string.match(v2, "%.%u[%.%w]-$")

                warn("%s is using method '%s', which is no longer supported and should be updated to '%s'\nFile: %s:%s", __componentName_3, a2, v1, if not v4 then v2 else string.gsub(v4, "^%.", ""), (tostring(v3)))
            end
        else
            local __componentName_2 = a1.__componentName
            console.warn("%s already defined '%s', but it also defining the deprecated Roact method '%s'. %s should only implement one of these methods, preferably using the non-deprecated name.", __componentName_2, "UNSAFE_componentWillUpdate", a2, __componentName_2)
        end

        a2 = u42[a2]
    end

    rawset(a1, a2, a3)
end

local v2 = {
    __newindex = handleNewLifecycle,
    __index = {isReactComponent = true},
    __tostring = function(a1) -- Line: 128
        return a1.__componentName
    end,
}
local u49 = setmetatable(
    {__componentName = "Component"},
    v2
)
local u53 = if ReactGlobals.__TESTEZ_RUNNING_TEST__ then 0 else 900
local u54 = 1
local u58 = table.create(u53)

for i = 1, u53 do
    table.insert(
        u58,
        {state = UninitializedState, __refs = u24, __updater = ReactNoopUpdateQueue}
    )
end

local function setStateInInit(a1, a2, a3)
    -- Line: 164
    -- upvalues: __DEV__ (val), console (val), enableAllocationTrims (val), Object (val)
    -- types: a3: nil
    if __DEV__ and a3 ~= nil then
        console.warn("Received a `callback` argument to `setState` during initialization of \"%s\". The callback behavior is not supported when using `setState` in `init`.\n\nConsider defining similar behavior in a `compontentDidMount` method instead.", a1.__componentName)
    end

    local v1 = a2 and type(a2)

    if a2 == nil or v1 ~= "table" and v1 ~= "function" then
        error("setState(...): takes an object of state variables to update or a function which returns an object of state variables.")
    end

    local state = a1.state
    local v2 = if v1 ~= "function" then a2 else a2(state, a1.props)

    if not enableAllocationTrims then
        a1.state = Object.assign(
            {},
            state,
            v2
        )
        return
    end

    local v3 = if type(state) ~= "table" or getmetatable(state) ~= nil then
        Object.assign(
            {},
            state,
            v2
        )
    else
        Object.assign(table.clone(state), v2)
    a1.state = v3
end

function u49:extend(a2)
    -- Line: 213
    -- upvalues: __COMPAT_WARNINGS__ (val), console (val), u54 (ref), u53 (val), u58 (val), UninitializedState (val)
    -- upvalues: u24 (val), ReactNoopUpdateQueue (val), setStateInInit (val)
    if a2 == nil then
        if __COMPAT_WARNINGS__ then
            console.warn("Component:extend() accepting no arguments is deprecated, and will not be supported in a future version of Roact. Please provide an explicit name.")
        end

        a2 = ""
    elseif type(a2) ~= "string" then
        error("Component class name must be a string")
    end

    local u14 = {__componentName = a2, setState = self.setState, forceUpdate = self.forceUpdate}
    u14.__index = u14

    function u14.__ctor(a1, a2, a3)
        -- Line: 247
        -- upvalues: u54 (upval), u53 (upval), u58 (upval), UninitializedState (upval), u24 (upval)
        -- upvalues: ReactNoopUpdateQueue (upval), u14 (val), setStateInInit (upval)
        local v1

        if not (u54 <= u53) then
            v1 = {
                props = a1,
                context = a2,
                state = UninitializedState,
                __refs = u24,
                __updater = a3 or ReactNoopUpdateQueue,
            }
        else
            v1 = u58[u54]
            v1.props = a1
            v1.context = a2
            u58[u54] = nil
            u54 = u54 + 1
        end

        v1 = setmetatable(v1, u14)

        if u14.init and type(u14.init) == "function" then
            v1.setState = setStateInInit
            u14.init(v1, a1, a2)

            v1.setState = nil
        end

        return v1
    end

    local v1 = getmetatable(self)

    setmetatable(u14, v1)

    return u14
end

function u49.setState(a1, a2, a3) -- Line: 339
    if a2 ~= nil and type(a2) ~= "table" and type(a2) ~= "function" then
        error("setState(...): takes an object of state variables to update or a function which returns an object of state variables.")
    end

    a1.__updater.enqueueSetState(a1, a2, a3, "setState")
end

function u49.forceUpdate(a1, a2) -- Line: 368
    a1.__updater.enqueueForceUpdate(a1, a2, "forceUpdate")
end

if __DEV__ then
    v1 = {
        isMounted = {
            "isMounted",
            "Instead, make sure to clean up subscriptions and pending requests in componentWillUnmount to prevent memory leaks.",
        },
        replaceState = {
            "replaceState",
            "Refactor your code to use setState instead (see https://github.com/facebook/react/issues/3236).",
        },
    }

    local function v3(a1, a2) -- Line: 392; upvalues: u49 (val), console (val)
        u49[a1] = function() -- Line: 393; upvalues: console (upval), a2 (val)
            console.warn("%s(...) is deprecated in plain JavaScript React classes. %s", a2[1], a2[2])
            return nil
        end
    end

    for j, k in v1 do
        if v1[j] ~= nil then
            local u134 = v1[j]

            u49[j] = function() -- Line: 393; upvalues: console (val), u134 (val)
                console.warn("%s(...) is deprecated in plain JavaScript React classes. %s", u134[1], u134[2])
                return nil
            end
        end
    end
end

v1 = u49:extend("PureComponent")
v1.extend = u49.extend
local v4 = {
    __newindex = handleNewLifecycle,
    __index = {isReactComponent = true, isPureReactComponent = true},
    __tostring = function(a1) -- Line: 440
        return a1.__componentName
    end,
}

setmetatable(v1, v4)

return {Component = u49, PureComponent = v1}