-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.dataLoaders.userProfilesDataLoader
-- Decompile time: 5.96 ms

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local DataLoader = (require(Parent.DataLoader)).DataLoader
local Cryo = require(Parent.Cryo)
local FFlagUserProfilePlatformProfile = require(Parent.SharedFlags).FFlagUserProfilePlatformProfile
local fetchProfilesByIds = (require(script.Parent.Parent.connectors.UserProfileConnector)).fetchProfilesByIds
local u25 = {}
u25.__index = u25
local u31 = game:DefineFastInt("UserProfilesDataLoaderClearTime_v1", 15)
local getFFlagRemoveDataLoaderTimer = (require(Parent.SharedFlags)).getFFlagRemoveDataLoaderTimer

function u25.new() -- Line: 23; upvalues: u25 (val)
    local v1 = {
        loader = nil,
        lastTime = 0,
        fieldsSet = {},
        loadersByFields = {},
        dataLoaderOptions = {batchSize = 50, batchDelay = 0},
    }
    setmetatable(v1, u25)

    return v1
end

function convertToSet(a1) -- Line: 39
    local v1 = {}

    for i, j in a1 do
        v1[j] = true
    end

    return v1
end

function u25:getFields() -- Line: 47
    local v1 = {}

    for i, j in self.fieldsSet do
        table.insert(v1, i)
    end

    return v1
end

function u25:makeDataLoader(a2, a3, a4)
    -- Line: 55
    -- upvalues: Cryo (val), DataLoader (val), fetchProfilesByIds (val), FFlagUserProfilePlatformProfile (val)
    -- types: self: table, a3: table, a4: table
    self.fieldsSet = Cryo.Dictionary.join(self.fieldsSet, convertToSet(a3))
    local dataLoaderOptions = a4

    if not dataLoaderOptions then
        dataLoaderOptions = self.dataLoaderOptions
    end

    return DataLoader.new(
        function(a1)
            -- Line: 58
            -- upvalues: fetchProfilesByIds (upval), FFlagUserProfilePlatformProfile (upval), a3 (val), self (val)
            -- upvalues: a2 (val)
            return fetchProfilesByIds(a1, if not FFlagUserProfilePlatformProfile then self:getFields() else a3, a2)
        end,
        {
            cache = true,
            maxBatchSize = dataLoaderOptions.batchSize,
            batchScheduleFn = function(a1) -- Line: 67; upvalues: dataLoaderOptions (val)
                task.delay(dataLoaderOptions.batchDelay, a1)
            end,
        }
    )
end

function u25.getLoader(a1, a2, a3, a4)
    -- Line: 74
    -- upvalues: FFlagUserProfilePlatformProfile (val), getFFlagRemoveDataLoaderTimer (val), u31 (val), Cryo (val)
    -- types: a1: table, a3: table, a4: table
    local v1, v2, v3

    if not FFlagUserProfilePlatformProfile then
        a1.fieldsSet = Cryo.Dictionary.join(a1.fieldsSet, convertToSet(a3))
        v1 = os.clock()
        v2 = if not getFFlagRemoveDataLoaderTimer() then u31 < v1 - a1.lastTime else false

        if not a1.loader or v2 then
            a1.lastTime = v1
            a1.loader = a1:makeDataLoader(a2, a3, a4)
        end

        return a1.loader
    end

    v1 = table.clone(a3)
    table.sort(v1)

    v2 = table.concat(v1, ",")
    local v4 = os.clock()
    local v5 = a1.loadersByFields[v2]

    if not v5 then
        v3 = a1:makeDataLoader(a2, v1, a4)
        a1.loadersByFields[v2] = {loader = v3, lastTime = v4}

        return v3
    end

    if not getFFlagRemoveDataLoaderTimer() then
        v3 = v4 - v5.lastTime

        if u31 < v3 then
            v3 = a1:makeDataLoader(a2, v1, a4)
            a1.loadersByFields[v2] = {loader = v3, lastTime = v4}

            return v3
        end
    end

    return v5.loader
end

return u25