-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.ViewportBehavior.PaginationEdges
-- Decompile time: 5.14 ms

local validate
local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact08
local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local DataSourceChangeType = require(ViewRecycler.Core.Enums.DataSourceChangeType)
local ReachedThreshold = require(ViewRecycler.Core.ViewportBehavior.ReachedThreshold)

require(ViewRecycler.Core.Types)

local v1 = {}

if not FFlagViewRecyclerReact084 then
    validate = nil

    if FFlagViewRecyclerReact08 then
        function validate(a1) -- Line: 53; upvalues: ReachedThreshold (val); types: a1: table
            if a1.startReachedThreshold ~= nil then
                ReachedThreshold.validate(a1.startReachedThreshold, "Virtualizer: startReachedThreshold")
            end
        end
    end
else
    function validate(a1) -- Line: 45; upvalues: ReachedThreshold (val); types: a1: table
        if a1.startReachedThreshold ~= nil then
            ReachedThreshold.validate(a1.startReachedThreshold, "Virtualizer: startReachedThreshold")
        end
    end
end

function v1.hasStructuralChange(a1) -- Line: 61; upvalues: DataSourceChangeType (val)
    for i, j in a1.changes do
        if j.type ~= DataSourceChangeType.Update then
            return true
        end
    end

    return false
end

if FFlagViewRecyclerReact084 then
    function v1.create(a1) -- Line: 71; upvalues: validate (ref), ReachedThreshold (val); types: a1: table
        validate(a1)

        local u4 = a1
        local u5 = true
        local u6 = true

        return {
            configure = function(a1) -- Line: 78; upvalues: validate (upval), u4 (ref)
                validate(a1)

                u4 = a1
            end,
            isEnabled = function() -- Line: 82; upvalues: u4 (ref)
                return u4.startReachedEnabled or u4.endReachedEnabled
            end,
            check = function(a1, a2) -- Line: 85; upvalues: u5 (ref), u6 (ref), ReachedThreshold (upval), u4 (ref)
                if a2 then
                    u5 = true
                    u6 = true
                end

                local v1 = a1.scrollOffset
                    <= (ReachedThreshold.resolve(u4.startReachedThreshold, a1.viewportLength, 0))
                local atEnd = a1.atEnd
                local startReachedEnabled = v1 and u5 and u4.startReachedEnabled
                local endReachedEnabled = atEnd and u6 and u4.endReachedEnabled

                if startReachedEnabled then
                    u5 = false
                elseif not v1 then
                    u5 = true
                end

                if endReachedEnabled then
                    u6 = false
                    return startReachedEnabled, endReachedEnabled
                end

                if not atEnd then
                    u6 = true
                end

                return startReachedEnabled, endReachedEnabled
            end,
        }
    end
elseif not FFlagViewRecyclerReact08 then
    function v1.create(a1) -- Line: 158; types: a1: table?
        local u1 = true
        local u2 = true

        return {
            check = function(a1) -- Line: 163; upvalues: u1 (ref), u2 (ref); types: a1: table
                if a1.rearmAfterStructureChange then
                    u1 = true
                    u2 = true
                end

                local v1 = a1.scrollOffset <= a1.startThreshold
                local atEnd = a1.atEnd
                local canReachStart = v1 and u1 and a1.canReachStart
                local canReachEnd = atEnd and u2 and a1.canReachEnd

                if canReachStart then
                    u1 = false
                elseif not v1 then
                    u1 = true
                end

                if canReachEnd then
                    u2 = false
                elseif not atEnd then
                    u2 = true
                end

                return {startReached = canReachStart, endReached = canReachEnd}
            end,
        }
    end
else
    function v1.create(a1) -- Line: 115; upvalues: validate (ref), ReachedThreshold (val); types: a1: table
        validate(a1)

        local u4 = a1
        local u5 = true
        local u6 = true

        return {
            configure = function(a1) -- Line: 122; upvalues: validate (upval), u4 (ref)
                validate(a1)

                u4 = a1
            end,
            isEnabled = function() -- Line: 126; upvalues: u4 (ref)
                return u4.startReachedEnabled or u4.endReachedEnabled
            end,
            check = function(a1, a2) -- Line: 129; upvalues: u5 (ref), u6 (ref), ReachedThreshold (upval), u4 (ref)
                if a2 then
                    u5 = true
                    u6 = true
                end

                local v1 = a1.scrollOffset
                    <= (ReachedThreshold.resolve(u4.startReachedThreshold, a1.viewportLength, 0))
                local atEnd = a1.atEnd
                local startReachedEnabled = v1 and u5 and u4.startReachedEnabled
                local endReachedEnabled = atEnd and u6 and u4.endReachedEnabled

                if startReachedEnabled then
                    u5 = false
                elseif not v1 then
                    u5 = true
                end

                if endReachedEnabled then
                    u6 = false
                    return startReachedEnabled, endReachedEnabled
                end

                if not atEnd then
                    u6 = true
                end

                return startReachedEnabled, endReachedEnabled
            end,
        }
    end
end

return v1