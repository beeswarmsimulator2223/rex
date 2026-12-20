-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NextDataExpirationTimeRodux.NextDataExpirationTimeRodux.NextDataExpirationTimeReducer
-- Decompile time: 2.22 ms

local NextDataExpirationTimeRodux = script:FindFirstAncestor("NextDataExpirationTimeRodux")
local SetNextDataExpirationTime = require(NextDataExpirationTimeRodux.SetNextDataExpirationTime)
local ExpirationTimeNamespace = require(NextDataExpirationTimeRodux.ExpirationTimeNamespace)
local Parent = NextDataExpirationTimeRodux.Parent

require(Parent.DiscoveryTypes)

local function initializeExpirationTimes() -- Line: 8; upvalues: ExpirationTimeNamespace (val)
    local v1 = {}

    for i, j in ExpirationTimeNamespace do
        v1[j] = {}
    end

    return v1
end

return {
    key = "NextDataExpirationTimeKey",
    reducer = function(a1, a2) -- Line: 17; upvalues: initializeExpirationTimes (val), SetNextDataExpirationTime (val)
        local v1 = a1 or initializeExpirationTimes()

        if a2.type ~= SetNextDataExpirationTime.name then
            return v1
        end

        assert(v1, "state should always exist, assert for linter")

        local namespace = a2.namespace
        local key = a2.key

        assert(namespace, "SetNextDataExpirationTime does not have a valid namespace")
        assert(key, (("SetNextDataExpirationTime does not have a valid key for namespace %*"):format(namespace)))

        local v2 = v1[namespace]

        if not v2 then
            warn((("No namespace %* defined in NextDataExpirationTimeReducer for action"):format(namespace)))
            return v1
        end

        assert(v2, "namespaceState should always exist, assert for linter")

        local v3 = table.clone(v2)
        v3[key] = a2.nextDataExpirationTime
        local v4 = table.clone(v1)
        v4[namespace] = v3

        return v4
    end,
}