-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Stores.EditProfileStore
-- Decompile time: 0.97 ms

local Parent = script:FindFirstAncestor("EditProfile").Parent
require(Parent.Signals)

local DataHydration = require(Parent.DataHydration)
local createDataCache = DataHydration.createDataCache
local createDataResolver = DataHydration.createDataResolver
local fetchUserDescription = require(script.Parent.Requests.fetchUserDescription)
local fetchUsernameChangePrice = require(script.Parent.Requests.fetchUsernameChangePrice)
local updateUserDescription = require(script.Parent.Requests.updateUserDescription)
local u33 = createDataCache()
local u36 = createDataResolver({supportsMultiGet = false, queueProcessDelaySec = 0, cache = u33, fetchFn = fetchUserDescription})
local u42 = createDataResolver({
    supportsMultiGet = false,
    queueProcessDelaySec = 0,
    cache = createDataCache(),
    fetchFn = fetchUsernameChangePrice,
})

return {
    getDescription = function(a1) -- Line: 33; upvalues: u36 (val); types: a1: string
        return (u36.getAndFetchItem(a1))
    end,
    getUsernameChangePrice = function(a1) -- Line: 46; upvalues: u42 (val); types: a1: string
        return u42.getAndFetchItem(a1)
    end,
    updateDescription = function(a1, a2) -- Line: 50; upvalues: updateUserDescription (val), u33 (val); types: a1: string, a2: string
        return (updateUserDescription(a2)):andThen(function(a1_2) -- Line: 51; upvalues: u33 (upval), a1 (val)
            u33.replaceItem(a1, a1_2)
            return a1_2
        end)
    end,
}