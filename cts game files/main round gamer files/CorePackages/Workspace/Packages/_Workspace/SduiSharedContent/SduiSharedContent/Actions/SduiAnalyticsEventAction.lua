-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Actions.SduiAnalyticsEventAction
-- Decompile time: 6.57 ms

local Parent = (script:FindFirstAncestor("SduiSharedContent")).Parent
require(Parent.SduiCoreSystem)

local function isScalar(a1) -- Line: 11
    local v1 = typeof(a1)
    local v2 = true

    if v1 ~= "string" then
        v2 = true

        if v1 ~= "number" then
            v2 = v1 == "boolean"
        end
    end

    return v2
end

local function mergeScalars(a1, a2, a3) -- Line: 16; types: a1: table, a2: table?, a3: table?
    local v1, v2

    if a2 == nil then
        return
    end

    local v3 = nil
    local v4 = nil
    local v5, v6 = a3, a1

    for i, j in a2, v3, v4 do
        if not v5 or not v5[i] then
            v2 = typeof(j)
            v1 = true

            if v2 ~= "string" then
                v1 = true

                if v2 ~= "number" then
                    v1 = v2 == "boolean"
                end
            end

            if v1 then
                v6[i] = j
            end
        end
    end
end

local u11 = {eventName = true, eventFields = true}

return function(a1, a2, a3) -- Line: 32; upvalues: mergeScalars (val), u11 (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        return
    end

    local eventName = actionParams.eventName

    if typeof(eventName) == "string" and eventName ~= "" then
        local v1, v2, v3, v4
        local v5 = {}
        local ancestorAnalyticsData = a2.ancestorAnalyticsData

        if ancestorAnalyticsData ~= nil then
            v3 = nil
            v4 = nil

            for i, j in ancestorAnalyticsData, v3, v4 do
                v2 = typeof(j)
                v1 = true

                if v2 ~= "string" then
                    v1 = true

                    if v2 ~= "number" then
                        v1 = v2 == "boolean"
                    end
                end

                if v1 then
                    v5[i] = j
                end
            end
        end

        local analyticsData = a2.analyticsData

        if analyticsData ~= nil then
            v3 = nil
            v4 = nil

            for k, n in analyticsData, v3, v4 do
                v2 = typeof(n)
                v1 = true

                if v2 ~= "string" then
                    v1 = true

                    if v2 ~= "number" then
                        v1 = v2 == "boolean"
                    end
                end

                if v1 then
                    v5[k] = n
                end
            end
        end

        mergeScalars(v5, actionParams, u11)

        local eventFields = actionParams.eventFields

        if typeof(eventFields) == "table" and eventFields ~= nil then
            v3 = nil
            v4 = nil

            for m, i5 in eventFields, v3, v4 do
                v2 = typeof(i5)
                v1 = true

                if v2 ~= "string" then
                    v1 = true

                    if v2 ~= "number" then
                        v1 = v2 == "boolean"
                    end
                end

                if v1 then
                    v5[m] = i5
                end
            end
        end

        a3.dependencies.eventIngest:sendEventDeferred(a3.appPage, eventName, v5)
    end
end