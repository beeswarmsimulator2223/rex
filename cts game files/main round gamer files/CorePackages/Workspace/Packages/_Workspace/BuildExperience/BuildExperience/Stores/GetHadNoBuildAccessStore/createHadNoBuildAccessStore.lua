-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetHadNoBuildAccessStore.createHadNoBuildAccessStore
-- Decompile time: 1.70 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(Parent.Signals)

local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal
local LocalUserIdStore_3 = (require(Parent.LocalUserIdStore)).LocalUserIdStore
local BuildAppStorage = require(BuildExperience.Storage.BuildAppStorage)
local getCurrentUserId = LocalUserIdStore_3.getCurrentUserId

return function()
    -- Line: 17
    -- upvalues: createSessionScopedSignal (val), BuildAppStorage (val), getCurrentUserId (val)
    local v1, u3 = createSessionScopedSignal(function()
        -- Line: 18
        -- upvalues: BuildAppStorage (upval), getCurrentUserId (upval)
        return BuildAppStorage.getHadNoBuildAccess(getCurrentUserId(false))
    end)
    return {
        getHadNoBuildAccess = v1,
        setHadNoBuildAccess = function(a1)
            -- Line: 22
            -- upvalues: getCurrentUserId (upval), BuildAppStorage (upval), u3 (val)
            -- types: a1: boolean
            local v1 = getCurrentUserId(false)

            if (tonumber(v1) or 0) <= 0 then
                return
            end

            BuildAppStorage.setHadNoBuildAccess(v1, a1)
            u3(a1)
        end,
    }
end