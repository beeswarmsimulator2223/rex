-- Script path: game:GetService("CorePackages").Packages._Index.React.React["ReactBinding.roblox"]
-- Decompile time: 8.08 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local LuauPolyfill = require(Parent.LuauPolyfill)
local ReactSymbols = require(Parent.Shared).ReactSymbols

require(Parent.Shared)

local Symbol = LuauPolyfill.Symbol
local u21 = require(script.Parent["createSignal.roblox"])
local enableAllocationTrims = require(Parent.Shared).ReactFeatureFlags.enableAllocationTrims
local BindingImpl = Symbol("BindingImpl")
local u30 = {}
local u34 = {
    __index = {
        getValue = function(a1) -- Line: 50; upvalues: u30 (val); types: a1: table
            return u30.getValue(a1)
        end,
        map = function(a1, a2) -- Line: 54; upvalues: u30 (val); types: a1: table, a2: function
            return u30.map(a1, a2)
        end,
    },
}

function u34.__tostring(a1) -- Line: 63
    return string.format("RoactBinding(%s)", (tostring((a1:getValue()))))
end

local u36 = {}

function u36:getValue() -- Line: 73
    return self.value
end

function u36.update(a1, a2) -- Line: 77
    a1.value = a2
    local fire = a1.fire

    if fire ~= nil then
        fire(a2)
    end
end

function u36.subscribe(a1, a2) -- Line: 85; upvalues: u21 (val); types: a2: function
    local subscribeToSignal = a1.subscribeToSignal

    if subscribeToSignal == nil then
        local v1, v2 = u21()
        a1.fire = v2
        a1.subscribeToSignal = v1
    end

    return subscribeToSignal(a2)
end

local u40 = {__index = u36}

function u30.update(a1, a2)
    -- Line: 96
    -- upvalues: enableAllocationTrims (val), BindingImpl (val), u40 (val), u36 (val)
    if not enableAllocationTrims then
        return a1[BindingImpl].update(a2)
    end

    local v1 = a1[BindingImpl]

    if (getmetatable(v1)) == u40 then
        return u36.update(v1, a2)
    end

    return v1.update(a2)
end

function u30.subscribe(a1, a2)
    -- Line: 108
    -- upvalues: enableAllocationTrims (val), BindingImpl (val), u40 (val), u36 (val)
    -- types: a2: function
    if not enableAllocationTrims then
        return a1[BindingImpl].subscribe(a2)
    end

    local v1 = a1[BindingImpl]

    if (getmetatable(v1)) == u40 then
        return u36.subscribe(v1, a2)
    end

    return v1.subscribe(a2)
end

function u30:getValue() -- Line: 120; upvalues: BindingImpl (val)
    return self[BindingImpl]:getValue()
end

function u30.createWithoutUpdater(a1, a2)
    -- Line: 126
    -- upvalues: u40 (val), ReactSymbols (val), BindingImpl (val), u34 (val)
    -- types: a2: string?
    return (setmetatable(
        {
            ["$$typeof"] = ReactSymbols.REACT_BINDING_TYPE,
            [BindingImpl] = setmetatable(
                {value = a1},
                u40
            ),
            ["_source"] = a2,
        },
        u34
    ))
end

function u30.create(a1)
    -- Line: 141
    -- upvalues: enableAllocationTrims (val), ReactGlobals (val), u30 (val), BindingImpl (val), u36 (val), u21 (val)
    -- upvalues: ReactSymbols (val), u34 (val)
    local u23, v1

    if enableAllocationTrims then
        v1 = nil

        if ReactGlobals.__DEV__ then
            v1 = debug.traceback("Binding created at:", 3)
        end

        local v2 = u30.createWithoutUpdater(a1, v1)
        local u18 = v2[BindingImpl]

        return v2,
            function(a1) -- Line: 151; upvalues: u36 (upval), u18 (val); types: a1: userdata
                u36.update(u18, a1)
            end
    end

    v1, u23 = u21()
    local u24 = {value = a1, subscribe = v1}

    function u24.update(a1) -- Line: 162; upvalues: u24 (val), u23 (val); types: a1: userdata
        u24.value = a1
        u23(a1)
    end

    function u24.getValue() -- Line: 167; upvalues: u24 (val)
        return u24.value
    end

    local v3 = nil

    if ReactGlobals.__DEV__ then
        v3 = debug.traceback("Binding created at:", 3)
    end

    local v4 = {["$$typeof"] = ReactSymbols.REACT_BINDING_TYPE, [BindingImpl] = u24, ["_source"] = v3}

    return (setmetatable(v4, u34)), u24.update
end

function u30.map(a1, a2)
    -- Line: 185
    -- upvalues: ReactGlobals (val), ReactSymbols (val), u30 (val), BindingImpl (val), u34 (val)
    -- types: a1: table, a2: function
    local v1

    if ReactGlobals.__DEV__ then
        v1 = false

        if typeof(a1) == "table" then
            v1 = a1["$$typeof"] == ReactSymbols.REACT_BINDING_TYPE
        end

        assert(v1, "Expected `self` to be a binding")
        assert(typeof(a2) == "function", "Expected arg #1 to be a function")
    end

    local v2 = {
        subscribe = function(a1_2) -- Line: 201; upvalues: u30 (upval), a1 (val), a2 (val)
            return u30.subscribe(
                a1,
                function(a1) -- Line: 202; upvalues: a1_2 (val), a2 (upval)
                    a1_2(a2(a1))
                end
            )
        end,
        update = function(a1) -- Line: 207
            error("Bindings created by Binding:map(fn) cannot be updated directly", 2)
        end,
        getValue = function() -- Line: 211; upvalues: a2 (val), a1 (val)
            return a2(a1:getValue())
        end,
    }
    v1 = nil

    if ReactGlobals.__DEV__ then
        v1 = debug.traceback("Mapped binding created at:", 3)
    end

    return (setmetatable(
        {
            ["$$typeof"] = ReactSymbols.REACT_BINDING_TYPE,
            [BindingImpl] = v2,
            ["_source"] = v1,
        },
        u34
    ))
end

function u30.join(a1)
    -- Line: 232
    -- upvalues: ReactGlobals (val), ReactSymbols (val), u30 (val), BindingImpl (val), u34 (val)
    -- types: a1: table
    local v1

    if ReactGlobals.__DEV__ then
        assert(typeof(a1) == "table", "Expected arg #1 to be of type table")

        local v2 = nil
        v1 = nil

        for i, j in a1, v2, v1 do
            if typeof(j) ~= "table" or j["$$typeof"] ~= ReactSymbols.REACT_BINDING_TYPE then
                error(("Expected arg #1 to contain only bindings, but key %q had a non-binding value"):format((tostring(i))), 2)
            end
        end
    end

    local v3 = {}

    local function getValue() -- Line: 253; upvalues: a1 (val)
        local v1 = {}

        for k, v in pairs(a1) do
            v1[k] = (v:getValue())
        end

        return v1
    end

    function v3.subscribe(a1_2) -- Line: 264; upvalues: a1 (val), u30 (upval), getValue (val)
        local u1 = {}

        for i, j in a1 do
            u1[i] = (u30.subscribe(
                j,
                function(a1) -- Line: 269; upvalues: a1_2 (val), getValue (upval)
                    a1_2((getValue()))
                end
            ))
        end

        return function() -- Line: 274; upvalues: u1 (ref)
            if u1 == nil then
                return
            end

            for i, j in u1 do
                j()
            end

            u1 = nil
        end
    end

    function v3.update(a1) -- Line: 287
        error("Bindings created by joinBindings(...) cannot be updated directly", 2)
    end

    function v3.getValue() -- Line: 291; upvalues: getValue (val)
        return (getValue())
    end

    v1 = nil

    if ReactGlobals.__DEV__ then
        v1 = debug.traceback("Joined binding created at:", 2)
    end

    return (setmetatable(
        {
            ["$$typeof"] = ReactSymbols.REACT_BINDING_TYPE,
            [BindingImpl] = v3,
            ["_source"] = v1,
        },
        u34
    ))
end

return u30