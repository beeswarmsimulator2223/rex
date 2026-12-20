-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.ViewportBehavior.AutoScroll
-- Decompile time: 3.02 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local AutoScrollPolicy = require(ViewRecycler.Core.Enums.AutoScrollPolicy)
local AutoScrollTarget = require(ViewRecycler.Core.Enums.AutoScrollTarget)

require(ViewRecycler.Core.Types)

local u19 = {}

function u19.followedEdge(a1) -- Line: 27; upvalues: AutoScrollPolicy (val), AutoScrollTarget (val)
    if a1 == AutoScrollPolicy.WhenAtStart then
        return AutoScrollTarget.Start
    end

    if a1 == AutoScrollPolicy.WhenAtEnd then
        return AutoScrollTarget.End
    end

    return nil
end

function u19.distanceFromEdge(a1, a2) -- Line: 36; upvalues: AutoScrollTarget (val)
    if a1 == AutoScrollTarget.Start then
        return a2.scrollOffset
    end

    return a2.distanceFromEnd
end

function u19.validate(a1) -- Line: 40; upvalues: u19 (val)
    local v1 = true

    if a1 ~= nil then
        v1 = u19.followedEdge(a1) ~= nil
    end

    assert(v1, "Virtualizer: autoScrollOnChange must be AutoScrollPolicy.WhenAtStart or AutoScrollPolicy.WhenAtEnd")
end

function u19.resolveTarget(a1, a2, a3) -- Line: 47; upvalues: u19 (val); types: a3: number
    local v1 = u19.followedEdge(a1)

    if v1 ~= nil and u19.distanceFromEdge(v1, a2) <= a3 then
        return v1
    end

    return false
end

function u19.getTargetOffset(a1, a2, a3)
    -- Line: 55
    -- upvalues: AutoScrollTarget (val)
    -- types: a2: number, a3: number
    if a1 == AutoScrollTarget.Start then
        return 0
    end

    return (math.max(0, a2 - a3))
end

function u19.create() -- Line: 63; upvalues: u19 (val)
    local u0 = nil
    local u1 = false

    return {
        onDataSourceChanged = function(a1) -- Line: 73; upvalues: u1 (ref), u0 (ref)
            if a1 ~= false then
                u1 = u1 and a1 == u0
                u0 = a1

                return a1
            end

            if u1 then
                return u0
            end

            u1 = u1 and u0 == nil
            u0 = nil

            return false
        end,
        settleAt = function(a1) -- Line: 67; upvalues: u1 (ref), u0 (ref)
            u1 = u1 and a1 == u0
            u0 = a1
        end,
        pin = function(a1) -- Line: 87; upvalues: u0 (ref), u1 (ref)
            u0 = a1
            u1 = true
        end,
        getSettleOffset = function(a1, a2) -- Line: 92; upvalues: u0 (ref), u19 (upval)
            local v1 = u0

            if v1 == nil then
                return nil
            end

            return u19.getTargetOffset(v1, a1, a2)
        end,
        onScrollOffsetChanged = function(a1, a2, a3) -- Line: 100; upvalues: u0 (ref), u19 (upval), u1 (ref)
            local v1 = u0

            if v1 ~= nil and u19.distanceFromEdge(v1, a1) <= a2 then
                return
            end

            if a3 ~= nil and u19.distanceFromEdge(a3, a1) <= a2 then
                u1 = u1 and a3 == u0
                u0 = a3

                return
            end

            u1 = u1 and u0 == nil
            u0 = nil
        end,
    }
end

return u19