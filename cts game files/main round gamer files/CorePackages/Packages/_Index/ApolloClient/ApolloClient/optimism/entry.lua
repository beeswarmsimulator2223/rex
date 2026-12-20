-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.optimism.entry
-- Decompile time: 13.83 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Set = LuauPolyfill.Set
local Map = LuauPolyfill.Map
local Error = LuauPolyfill.Error
local v1 = {}
local u14 = newproxy(true)
local v2 = getmetatable(u14)

function v2.__tostring() -- Line: 34
    return "Value.None"
end

local rememberParent = nil
local reallyRecompute = nil
local recomputeNewValue = nil
local mightBeDirty = nil
local setClean = nil
local reportDirty = nil
local reportClean = nil
local eachParent = nil
local reportDirtyChild = nil
local reportCleanChild = nil
local removeDirtyChild = nil
local forgetChildren = nil
local forgetChild = nil
local maybeSubscribe = nil
local parentEntrySlot = require(script.Parent.context).parentEntrySlot

require(script.Parent.initTypes)
require(script.Parent.depTypes)

local helpers = require(script.Parent.helpers)
local maybeUnsubscribe = helpers.maybeUnsubscribe
local toArray = helpers.toArray
local u56 = {}

local function assert(a1, a2) -- Line: 73; upvalues: Error (val); types: a2: string?
    if not a1 then
        error(Error.new(a2 or "assertion failure"))
    end
end

require(script.Parent.entryTypes)
require(script.Parent.anyEntryTypes)

local function valueIs(a1, a2) -- Line: 87
    local v1 = #a1
    local v2 = false

    if v1 > 0 then
        v2 = false

        if v1 == #a2 then
            v2 = a1[v1] == a2[v1]
        end
    end

    return v2
end

local function valueGet(a1) -- Line: 98; upvalues: u14 (val), Error (val)
    if a1[2] ~= nil then
        error(a1[2])
        return
    end

    if a1[1] == nil then
        error(Error.new("unknown value"))
        return
    end

    if a1[1] == u14 then
        return nil
    end

    return a1[1]
end

local function valueCopy(a1) -- Line: 123
    return (table.clone(a1))
end

local u71 = {}
u71.__index = u71
u71.count = 0

function u71.new(a1) -- Line: 138; upvalues: u71 (val), Set (val), Map (val); types: a1: function
    local v1 = setmetatable(
        {},
        u71
    )
    v1.parents = Set.new()
    v1.childValues = Map.new(nil)
    v1.dirtyChildren = nil
    v1.dirty = true
    v1.recomputing = false
    v1.value = {}
    v1.deps = nil
    v1.fn = a1
    u71.count = u71.count + 1

    return v1
end

function u71.peek(a1) -- Line: 159; upvalues: mightBeDirty (ref), rememberParent (ref)
    if #a1.value == 1 and not mightBeDirty(a1) then
        rememberParent(a1)
        return a1.value[1]
    end

    return nil
end

function u71.recompute(a1, a2)
    -- Line: 173
    -- upvalues: Error (val), rememberParent (ref), mightBeDirty (ref), reallyRecompute (ref), valueGet (val)
    if a1.recomputing then
        error(Error.new("already recomputing"))
    end

    rememberParent(a1)

    if mightBeDirty(a1) then
        return reallyRecompute(a1, a2)
    end

    return valueGet(a1.value)
end

function u71:setDirty() -- Line: 183; upvalues: reportDirty (ref), maybeUnsubscribe (val)
    if self.dirty then
        return
    end

    self.dirty = true
    self.value = {}

    reportDirty(self)
    maybeUnsubscribe(self)
end

function u71:dispose() -- Line: 198; upvalues: forgetChildren (ref), eachParent (ref), forgetChild (ref)
    self:setDirty()
    forgetChildren(self)

    eachParent(
        self,
        function(a1, a2) -- Line: 216; upvalues: forgetChild (upval), self (val)
            a1:setDirty()
            forgetChild(a1, self)

            return nil
        end
    )
end

function u71.forget(a1) -- Line: 223
    a1:dispose()
end

function u71.dependOn(a1, a2) -- Line: 230; upvalues: u56 (val), Set (val)
    a2:add(a1)

    if not a1.deps then
        a1.deps = table.remove(u56) or Set.new()
    end

    a1.deps:add(a2)
end

function u71:forgetDeps() -- Line: 240; upvalues: Array (val), toArray (val), u56 (val)
    if self.deps then
        Array.forEach(
            toArray(self.deps),
            function(a1) -- Line: 244; upvalues: self (val)
                a1:delete(self)
            end
        )

        self.deps:clear()
        table.insert(u56, self.deps)

        self.deps = nil
    end
end

v1.Entry = u71

function rememberParent(a1)
    -- Line: 255
    -- upvalues: parentEntrySlot (val), mightBeDirty (ref), reportDirtyChild (ref), reportCleanChild (ref)
    local v1 = parentEntrySlot:getValue()

    if not v1 then
        return nil
    end

    a1.parents:add(v1)

    if not v1.childValues:has(a1) then
        v1.childValues:set(
            a1,
            {}
        )
    end

    if mightBeDirty(a1) then
        reportDirtyChild(v1, a1)
        return v1
    end

    reportCleanChild(v1, a1)

    return v1
end

function reallyRecompute(a1, a2)
    -- Line: 281
    -- upvalues: forgetChildren (ref), parentEntrySlot (val), recomputeNewValue (ref), maybeSubscribe (ref)
    -- upvalues: setClean (ref), valueGet (val)
    forgetChildren(a1)

    parentEntrySlot:withValue(
        a1,
        recomputeNewValue,
        {a1, a2}
    )

    if maybeSubscribe(a1, a2) then
        setClean(a1)
    end

    return valueGet(a1.value)
end

function recomputeNewValue(a1, a2, a3) -- Line: 298; upvalues: u14 (val)
    a2.recomputing = true
    table.clear(a2.value)

    local success, err = pcall(a2.fn, (table.unpack(a3)))

    if success then
        a2.value[1] = err

        if a2.value[1] == nil then
            a2.value[1] = u14
        end
    end

    if not success then
        a2.value[2] = err
    end

    a2.recomputing = false
end

function mightBeDirty(a1) -- Line: 321
    local dirty = a1.dirty

    if not dirty then
        dirty = false

        if a1.dirtyChildren ~= nil then
            dirty = 0 < a1.dirtyChildren.size
        end
    end

    return dirty
end

function setClean(a1) -- Line: 327; upvalues: mightBeDirty (ref), reportClean (ref)
    a1.dirty = false

    if mightBeDirty(a1) then
        return
    end

    reportClean(a1)
end

function reportDirty(a1) -- Line: 339; upvalues: eachParent (ref), reportDirtyChild (ref)
    eachParent(a1, reportDirtyChild)
end

function reportClean(a1) -- Line: 343; upvalues: eachParent (ref), reportCleanChild (ref)
    eachParent(a1, reportCleanChild)
end

function eachParent(a1, a2) -- Line: 347; upvalues: toArray (val); types: a2: function
    local size = a1.parents.size

    if size then
        local v1 = toArray(a1.parents)

        for i = 1, size do
            a2(v1[i], a1)
        end
    end
end

function reportDirtyChild(a1, a2)
    -- Line: 360
    -- upvalues: Error (val), mightBeDirty (ref), u56 (val), Set (val), reportDirty (ref)
    local v1

    if _G.__DEV__ then
        local v2
        v1, v2 = a1.childValues:has(a2)

        if not v1 then
            error(Error.new(v2 or "assertion failure"))
        end

        v1, v2 = mightBeDirty(a2)

        if not v1 then
            error(Error.new(v2 or "assertion failure"))
        end
    end

    v1 = not mightBeDirty(a1)

    if not a1.dirtyChildren then
        a1.dirtyChildren = table.remove(u56) or Set.new()
        a1.dirtyChildren:add(a2)

        if v1 then
            reportDirty(a1)
        end

        return
    end

    if a1.dirtyChildren:has(a2) then
        return
    end

    a1.dirtyChildren:add(a2)

    if v1 then
        reportDirty(a1)
    end
end

function reportCleanChild(a1, a2)
    -- Line: 394
    -- upvalues: Error (val), mightBeDirty (ref), removeDirtyChild (ref), reportClean (ref)
    local v1, v2

    if _G.__DEV__ then
        v1, v2 = a1.childValues:has(a2)

        if not v1 then
            error(Error.new(v2 or "assertion failure"))
        end

        if mightBeDirty(a2) then
            error(Error.new("assertion failure"))
        end
    end

    v1 = a1.childValues:get(a2)

    if #v1 ~= 0 then
        local value_2 = a2.value
        local v3 = #v1
        v2 = false

        if v3 > 0 then
            v2 = false

            if v3 == #value_2 then
                v2 = v1[v3] == value_2[v3]
            end
        end

        if not v2 then
            a1:setDirty()
        end
    else
        a1.childValues:set(a2, (table.clone(a2.value)))
    end

    removeDirtyChild(a1, a2)

    if mightBeDirty(a1) then
        return
    end

    reportClean(a1)
end

function removeDirtyChild(a1, a2) -- Line: 421; upvalues: u56 (val)
    local dirtyChildren = a1.dirtyChildren

    if dirtyChildren ~= nil then
        dirtyChildren:delete(a2)

        if dirtyChildren.size == 0 then
            if #u56 < 100 then
                table.insert(u56, dirtyChildren)
            end

            a1.dirtyChildren = nil
        end
    end
end

function forgetChildren(a1) -- Line: 436; upvalues: Array (val), forgetChild (ref), Error (val)
    if 0 < a1.childValues.size then
        Array.forEach(
            table.clone(a1.childValues:keys()),
            function(a1_2) -- Line: 444; upvalues: forgetChild (upval), a1 (val)
                forgetChild(a1, a1_2)
            end
        )
    end

    a1:forgetDeps()

    if not (a1.dirtyChildren == nil) then
        error(Error.new("assertion failure"))
    end
end

function forgetChild(a1, a2) -- Line: 458; upvalues: removeDirtyChild (ref)
    a2.parents:delete(a1)
    a1.childValues:delete(a2)
    removeDirtyChild(a1, a2)
end

function maybeSubscribe(a1, a2) -- Line: 464; upvalues: maybeUnsubscribe (val)
    if typeof(a1.subscribe) == "function"
        and not pcall(function() -- Line: 466; upvalues: maybeUnsubscribe (upval), a1 (val), a2 (val)
            maybeUnsubscribe(a1)

            a1.unsubscribe = a1.subscribe(table.unpack(a2))

            return nil, false
        end) then
        a1:setDirty()
        return false
    end

    return true
end

return v1