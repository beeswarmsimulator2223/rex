-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.wry.context.slot
-- Decompile time: 5.37 ms

local u27
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local uuid = (require(Parent_2.utilities.common.makeUniqueId)).uuid
local v1 = {}
local u17 = nil
local u18 = {}
local u19 = 1

local function makeSlotClass() -- Line: 62; upvalues: Array (val), u19 (ref), uuid (val), u17 (ref), u18 (val)
    local u0 = {}
    u0.__index = u0

    function u0.new() -- Line: 66; upvalues: u0 (val), Array (upval), u19 (upval), uuid (upval)
        local v1 = setmetatable(
            {},
            u0
        )
        v1.id = Array.join(
            {"slot", u19, DateTime.now().UnixTimestampMillis, uuid()},
            ":"
        )
        u19 = u19 + 1

        return v1
    end

    function u0:hasValue() -- Line: 84; upvalues: u17 (upval), u18 (upval)
        local v1
        local parent = u17

        while parent do
            if parent.slots[self.id] then
                v1 = parent.slots[self.id]

                if v1 == u18 then
                    break
                end

                if parent ~= u17 then
                    u17.slots[self.id] = v1
                end

                return true
            end

            parent = parent.parent
        end

        if u17 then
            u17.slots[self.id] = u18
        end

        return false
    end

    function u0.getValue(a1) -- Line: 120; upvalues: u17 (upval)
        if a1:hasValue() then
            return u17.slots[a1.id]
        end

        return nil
    end

    function u0.withValue(a1, a2, a3, a4, a5) -- Line: 127; upvalues: u17 (upval); types: a1: table, a3: function
        local v1 = {[a1.id] = a2}
        local v2 = u17
        u17 = {parent = v2, slots = v1}
        local success, err, v3 = pcall(function() -- Line: 144; upvalues: a3 (val), a5 (val), a4 (val)
            return (a3(
                a5,
                table.unpack(
                    a4 or {}
                )
            )), true
        end)
        u17 = v2

        if v3 then
            return err
        end

        if not success then
            error(err)
        end

        return nil
    end

    function u0.bind(a1) -- Line: 162; upvalues: u17 (upval); types: a1: function
        local u1 = u17
        return function(a1_2, ...) -- Line: 164; upvalues: u17 (upval), u1 (val), a1 (val)
            local v1 = {...}
            local v2 = u17
            u17 = u1
            local success, err = pcall(a1, a1_2, (table.unpack(v1)))
            u17 = v2

            if not success then
                error(err)
            end

            return err
        end
    end

    function u0.noContext(a1, a2, a3) -- Line: 178; upvalues: u17 (upval); types: a1: function
        if not u17 then
            return a1(
                a3,
                table.unpack(
                    a2 or {}
                )
            )
        end

        local v1 = u17
        local success, err, v2 = pcall(function() -- Line: 189; upvalues: u17 (upval), a1 (val), a3 (val), a2 (val)
            u17 = nil
            return (a1(
                a3,
                table.unpack(
                    a2 or {}
                )
            )), true
        end)
        u17 = v1

        if v2 then
            return err
        end

        if not success then
            error(err)
        end

        return nil
    end

    return u0
end

if not Boolean.toJSBoolean(Array["@wry/context:Slot"]) then
    u27 = makeSlotClass()
    pcall(function() -- Line: 227; upvalues: Array (val), u27 (val)
        Array["@wry/context:Slot"] = u27
    end)
else
    u27 = Array["@wry/context:Slot"]

    if not u27 then
        u27 = makeSlotClass()
        pcall(function() -- Line: 227; upvalues: Array (val), u27 (val)
            Array["@wry/context:Slot"] = u27
        end)
    end
end

v1.Slot = u27

return v1