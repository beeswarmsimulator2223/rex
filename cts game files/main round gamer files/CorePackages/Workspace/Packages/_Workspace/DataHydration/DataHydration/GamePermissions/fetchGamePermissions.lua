-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.GamePermissions.fetchGamePermissions
-- Decompile time: 1.95 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClient = require(Parent.HttpClient)
local Http = require(Parent.Http)
local t = require(Parent.t)

require(script.Parent.GamePermissionsStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise
local u28 = t.interface({permissions = t.map(t.string, t.boolean)})

local function decodeUniversePermissions(a1) -- Line: 22; upvalues: u28 (val)
    local v1, v2 = u28(a1)
    assert(v1, (("Invalid universe permissions response: %*"):format((tostring(v2)))))

    local permissions = a1.permissions

    return {
        canEdit = permissions.canEdit == true,
        canEditOnBuild = permissions.canEditOnBuild == true,
        canPublish = permissions.canPublish == true,
        canMonetize = permissions.canMonetize == true,
        canViewAnalytics = permissions.canViewAnalytics == true,
        canPreview = permissions.canPreview == true,
        canAdvertise = permissions.canAdvertise == true,
        canViewOnCreatorHub = permissions.canViewOnCreatorHub == true,
    }
end

return {
    fetchUniversePermissions = function(a1, a2)
        -- Line: 38
        -- upvalues: Http (val), fetch (val), decodeUniversePermissions (val), asPromise (val)
        -- types: a1: number, a2: table?
        local v1 = a2 or {}
        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "groups.universe-permissions",
                network = v1.network,
                url = ("%*v2/universes/%*/permissions/resolved"):format(v1.baseUrl or Http.Url.GROUPS_URL, a1),
                decode = decodeUniversePermissions,
            }))
        )
    end,
}