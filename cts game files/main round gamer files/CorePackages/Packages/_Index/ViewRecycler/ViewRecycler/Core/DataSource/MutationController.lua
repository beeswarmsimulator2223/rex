-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.DataSource.MutationController
-- Decompile time: 3.99 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
require(ViewRecycler.Core.Types)

local createEvent = require(ViewRecycler.Internal.createEvent)

return function(a1, a2, a3, a4)
    -- Line: 15
    -- upvalues: createEvent (val)
    -- types: a1: function, a2: function, a3: function, a4: function?
    local u5 = createEvent()
    local u6 = 0
    local u7 = {}
    local u8 = nil

    local function flush() -- Line: 26; upvalues: u8 (ref), u7 (ref), u5 (val), a1 (val)
        local v1 = u8
        local v2 = u7
        u7 = {}
        u8 = nil

        u5.fire({changes = v2, previousItemCount = v1, itemCount = a1()})
    end

    local function queueChanges(a1, a2) -- Line: 38; upvalues: u7 (ref), u8 (ref); types: a1: table, a2: number
        if #u7 == 0 then
            u8 = a2
        end

        for i, j in a1 do
            table.insert(u7, j)
        end
    end

    return {
        subscribe = u5.connect,
        emit = function(a1, a2) -- Line: 54; upvalues: u7 (ref), u8 (ref), u6 (ref), flush (val); types: a2: number
            if #u7 == 0 then
                u8 = a2
            end

            for i, j in {a1} do
                table.insert(u7, j)
            end

            if u6 == 0 then
                flush()
            end
        end,
        emitMany = function(a1, a2)
            -- Line: 47
            -- upvalues: u7 (ref), u8 (ref), u6 (ref), flush (val)
            -- types: a1: table, a2: number
            if #u7 == 0 then
                u8 = a2
            end

            for i, j in a1 do
                table.insert(u7, j)
            end

            if u6 == 0 then
                flush()
            end
        end,
        transaction = function(a1)
            -- Line: 61
            -- upvalues: a2 (val), u7 (ref), u8 (ref), u6 (ref), a3 (val), a4 (val), flush (val)
            -- types: a1: function
            local v1 = a2()
            local v2 = table.clone(u7)
            local v3 = u8
            u6 = u6 + 1
            local v4 = table.pack(
                pcall(function() -- Line: 66; upvalues: a1 (val)
                    a1()
                    return true
                end)
            )
            u6 = u6 - 1

            if not v4[1] then
                a3(v1)

                u7 = v2
                u8 = v3

                error(v4[2], 0)
            end

            if a4 ~= nil then
                a4(v1)
            end

            if u6 == 0 and #u7 > 0 then
                flush()
            end
        end,
    }
end