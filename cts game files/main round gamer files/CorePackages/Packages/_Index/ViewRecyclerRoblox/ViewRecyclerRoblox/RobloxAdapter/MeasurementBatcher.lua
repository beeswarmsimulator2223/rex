-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.MeasurementBatcher
-- Decompile time: 1.54 ms

local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
require(ViewRecyclerRoblox.Parent.ViewRecycler)

return {
    new = function(a1, a2) -- Line: 14; types: a1: function, a2: function?
        local defer = a2

        if not defer then
            defer = task.defer
        end

        local u4 = nil
        local u5 = true

        return {
            add = function(a1_2) -- Line: 22; upvalues: u5 (ref), u4 (ref), defer (val), a1 (val)
                if not u5 then
                    return
                end

                local u3 = u4

                if u3 == nil then
                    u3 = {}
                    u4 = u3

                    defer(function() -- Line: 30; upvalues: u5 (upval), u4 (upval), u3 (ref), a1 (upval)
                        if u5 and u4 == u3 then
                            u4 = nil
                            a1(u3)
                        end
                    end)
                end

                table.insert(u3, a1_2)
            end,
            flush = function() -- Line: 46; upvalues: u4 (ref), u5 (ref), a1 (val)
                local v1 = u4

                if u5 and v1 ~= nil then
                    u4 = nil
                    a1(v1)

                    return v1
                end

                return nil
            end,
            cancelPending = function() -- Line: 40; upvalues: u4 (ref)
                u4 = nil
            end,
            destroy = function() -- Line: 56; upvalues: u5 (ref), u4 (ref)
                u5 = false
                u4 = nil
            end,
        }
    end,
}