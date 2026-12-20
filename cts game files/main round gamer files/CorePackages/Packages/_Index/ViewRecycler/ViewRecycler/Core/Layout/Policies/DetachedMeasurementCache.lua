-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Layout.Policies.DetachedMeasurementCache
-- Decompile time: 4.25 ms

local v1 = {}

local function resolveCapacity(a1) -- Line: 19; types: a1: number?
    if a1 == nil then
        return 256
    end

    if a1 == (1 / 0) then
        return nil
    end

    local v1 = false

    if type(a1) == "number" then
        v1 = false

        if a1 >= 0 then
            v1 = false

            if a1 < (1 / 0) then
                v1 = a1 % 1 == 0
            end
        end
    end

    assert(v1, "Layout.measured: detachedMeasurementCapacity must be zero, a positive integer, or math.huge")

    return a1
end

function v1.new(a1) -- Line: 33; types: a1: number?
    local u19

    if a1 == nil then
        u19 = 256
    elseif a1 ~= (1 / 0) then
        local v1 = false

        if type(a1) == "number" then
            v1 = false

            if a1 >= 0 then
                v1 = false

                if a1 < (1 / 0) then
                    v1 = a1 % 1 == 0
                end
            end
        end

        assert(v1, "Layout.measured: detachedMeasurementCapacity must be zero, a positive integer, or math.huge")

        u19 = a1
    else
        u19 = nil
    end

    local u20 = {}
    local u21 = nil
    local u22 = nil
    local u23 = 0

    local function unlink(a1) -- Line: 40; upvalues: u21 (ref), u22 (ref); types: a1: table
        if a1.previous == nil then
            u21 = a1.next
        else
            a1.previous.next = a1.next
        end

        if a1.next == nil then
            u22 = a1.previous
        else
            a1.next.previous = a1.previous
        end

        a1.previous = nil
        a1.next = nil
    end

    local function append(a1) -- Line: 55; upvalues: u22 (ref), u21 (ref); types: a1: table
        a1.previous = u22

        if u22 == nil then
            u21 = a1
        else
            u22.next = a1
        end

        u22 = a1
    end

    return {
        put = function(a1, a2)
            -- Line: 76
            -- upvalues: u19 (val), u20 (val), u21 (ref), u22 (ref), u23 (ref)
            -- types: a1: string, a2: number
            if u19 == 0 then
                return
            end

            local v1 = u20[a1]

            if v1 ~= nil then
                v1.value = a2

                if v1.previous == nil then
                    u21 = v1.next
                else
                    v1.previous.next = v1.next
                end

                if v1.next == nil then
                    u22 = v1.previous
                else
                    v1.next.previous = v1.previous
                end

                v1.previous = nil
                v1.next = nil
                v1.previous = u22

                if u22 == nil then
                    u21 = v1
                else
                    u22.next = v1
                end

                u22 = v1

                return
            end

            local v2 = {key = a1, value = a2}
            v1 = v2
            u20[a1] = v1
            v1.previous = u22

            if u22 == nil then
                u21 = v1
            else
                u22.next = v1
            end

            u22 = v1
            u23 = u23 + 1

            if u19 ~= nil and u19 < u23 then
                v2 = u21

                if v2.previous == nil then
                    u21 = v2.next
                else
                    v2.previous.next = v2.next
                end

                if v2.next == nil then
                    u22 = v2.previous
                else
                    v2.next.previous = v2.previous
                end

                v2.previous = nil
                v2.next = nil
                u20[v2.key] = nil
                u23 = u23 - 1
            end
        end,
        take = function(a1) -- Line: 65; upvalues: u20 (val), u21 (ref), u22 (ref), u23 (ref); types: a1: string
            local v1 = u20[a1]

            if v1 == nil then
                return nil
            end

            if v1.previous == nil then
                u21 = v1.next
            else
                v1.previous.next = v1.next
            end

            if v1.next == nil then
                u22 = v1.previous
            else
                v1.next.previous = v1.previous
            end

            v1.previous = nil
            v1.next = nil
            u20[a1] = nil
            u23 = u23 - 1

            return v1.value
        end,
    }
end

return v1