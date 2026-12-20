-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.DataSource.TranslatedDataSource
-- Decompile time: 1.53 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
require(ViewRecycler.Core.Types)

local createEvent = require(ViewRecycler.Internal.createEvent)
local readDenseRange = require(script.Parent.readDenseRange)

return function(a1, a2, a3, a4)
    -- Line: 16
    -- upvalues: createEvent (val), readDenseRange (val)
    -- types: a1: function, a2: function, a3: function, a4: function
    local u5 = createEvent()
    local u6 = 0
    local u7 = nil

    return {
        getItemCount = a1,
        getItem = a2,
        getItemKey = a3,
        getItems = function(a1_2, a2_2) -- Line: 51; upvalues: readDenseRange (upval), a1 (val), a2 (val)
            return readDenseRange(a1(), a2, a1_2, a2_2)
        end,
        subscribe = function(a1) -- Line: 26; upvalues: u6 (ref), u7 (ref), a4 (val), u5 (val); types: a1: function
            if u6 == 0 then
                u7 = a4(u5.fire)
            end

            u6 = u6 + 1
            local u12 = u5.connect(a1)
            local u13 = true

            return function() -- Line: 33; upvalues: u13 (ref), u12 (val), u6 (upval), u7 (upval)
                if not u13 then
                    return
                end

                u13 = false
                u12()

                u6 = u6 - 1

                if u6 == 0 and u7 ~= nil then
                    u7()

                    u7 = nil
                end
            end
        end,
    }
end