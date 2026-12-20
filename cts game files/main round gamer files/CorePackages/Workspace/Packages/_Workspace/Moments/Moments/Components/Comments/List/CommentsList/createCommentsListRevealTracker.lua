-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.CommentsList.createCommentsListRevealTracker
-- Decompile time: 7.94 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
require(Parent.ViewRecycler)

return function(a1) -- Line: 27; types: a1: table
    local schedule = a1.schedule

    if not schedule then
        function schedule(a1) -- Line: 28
            task.defer(a1)
        end
    end

    local u3 = {}
    local u4 = nil
    local u5 = false
    local u6 = false

    local function isVisibleRangeMeasured() -- Line: 44; upvalues: u4 (ref), a1 (val), u3 (val)
        local v1 = u4

        if v1 ~= nil and not (v1.lastIndex < v1.firstIndex) then
            local v2
            local firstIndex = v1.firstIndex
            local lastIndex = v1.lastIndex

            for i = firstIndex, lastIndex do
                v2 = a1.getItemKey(i)

                if v2 ~= nil and u3[v2] then
                    continue
                end

                return false
            end

            return true
        end

        return false
    end

    local function check() -- Line: 58; upvalues: u6 (ref), u5 (ref), isVisibleRangeMeasured (val), a1 (val)
        u6 = false

        if not u5 and isVisibleRangeMeasured() then
            if u5 then
                return
            end

            u5 = true
            a1.onReady()
        end
    end

    local function scheduleCheck() -- Line: 65; upvalues: u5 (ref), u6 (ref), schedule (val), check (val)
        if not u5 and not u6 then
            u6 = true
            schedule(check)
        end
    end

    local layout = a1.layout
    local updateItemMeasurement = layout.updateItemMeasurement

    function layout.updateItemMeasurement(a1)
        -- Line: 76
        -- upvalues: updateItemMeasurement (val), u5 (ref), u3 (val), u6 (ref), schedule (val), check (val)
        local v1 = updateItemMeasurement(a1)

        if v1.accepted and not u5 then
            u3[a1.itemKey] = true

            if not u5 then
                if u6 then
                    return v1
                end

                u6 = true
                schedule(check)
            end
        end

        return v1
    end

    return {
        onVisibleRangeChanged = function(a1) -- Line: 86; upvalues: u4 (ref), u5 (ref), u6 (ref), schedule (val), check (val)
            u4 = a1

            if not u5 then
                if u6 then
                    return
                end

                u6 = true
                schedule(check)
            end
        end,
        reveal = function() -- Line: 36; upvalues: u5 (ref), a1 (val)
            if u5 then
                return
            end

            u5 = true
            a1.onReady()
        end,
        destroy = function() -- Line: 91; upvalues: u5 (ref)
            u5 = true
        end,
    }
end