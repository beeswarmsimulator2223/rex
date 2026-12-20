-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Stores.Actions.discardOlderNavigationStarts
-- Decompile time: 3.35 ms

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
require(script.Parent.Parent.types)

local navigationEventPrefix = require(TimeToInteractiveTracker.Utils.navigationEventPrefix)
local logTTIDiscard = require(TimeToInteractiveTracker.Utils.logTTIDiscard)
local hasNavigationCommitted = require(TimeToInteractiveTracker.Utils.hasNavigationCommitted)

return function(a1, a2)
    -- Line: 12
    -- upvalues: navigationEventPrefix (val), hasNavigationCommitted (val), logTTIDiscard (val)
    -- types: a2: table
    return function(a1_2)
        -- Line: 13
        -- upvalues: a1 (val), navigationEventPrefix (upval), hasNavigationCommitted (upval), a2 (val)
        -- upvalues: logTTIDiscard (upval)
        -- types: a1_2: string
        local u1 = {}
        local u2 = {}

        a1(function(a1)
            -- Line: 16
            -- upvalues: a1_2 (val), navigationEventPrefix (upval), u1 (val), hasNavigationCommitted (upval), u2 (val)
            local v1 = a1[a1_2]

            if v1 ~= nil and v1.startTime ~= nil then
                local v2

                for i, j in a1 do
                    if i ~= a1_2 then
                        v2 = #navigationEventPrefix

                        if (string.sub(i, 1, v2)) == navigationEventPrefix
                            and j ~= nil
                            and j.startTime ~= nil
                            and not j.sent
                            and j.startTime < v1.startTime then
                            table.insert(u1, i)

                            if hasNavigationCommitted(j) then
                                u2[i] = true
                            end
                        end
                    end
                end

                if #u1 == 0 then
                    return a1
                end

                local v3 = table.clone(a1)

                for k, n in u1 do
                    v3[n] = nil
                end

                return v3
            end

            return a1
        end)

        for i, j in u1 do
            a2[j] = true

            if u2[j] then
                logTTIDiscard(j, "superseded")
            end
        end
    end
end