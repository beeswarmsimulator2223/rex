-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.dictationU13PolicyLatch
-- Decompile time: 1.98 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local EngineFeature = game:GetEngineFeature("BuildAppStorageKey")
local BuildAppStorage = if not EngineFeature then
    nil
else
    require(BuildExperience.Storage.BuildAppStorage)
local u20 = {}

local function getUserKey() -- Line: 18; upvalues: LocalUserIdStore (val)
    return LocalUserIdStore.getCurrentUserId(false) or ""
end

return {
    hasBeenTold = function() -- Line: 23; upvalues: LocalUserIdStore (val), u20 (ref), EngineFeature (val), BuildAppStorage (val)
        local v1 = LocalUserIdStore.getCurrentUserId(false) or ""

        if u20[v1] == true then
            return true
        end

        local v2 = EngineFeature

        if v2 then
            v2 = false

            if v1 ~= "" then
                v2 = BuildAppStorage.getDictationU13PolicyShown(v1)
            end
        end

        return v2
    end,
    markTold = function() -- Line: 30; upvalues: LocalUserIdStore (val), u20 (ref), EngineFeature (val), BuildAppStorage (val)
        local v1 = LocalUserIdStore.getCurrentUserId(false) or ""
        u20[v1] = true

        if EngineFeature and v1 ~= "" then
            BuildAppStorage.setDictationU13PolicyShown(v1)
        end
    end,
    reset = function() -- Line: 38; upvalues: u20 (ref)
        u20 = {}
    end,
}