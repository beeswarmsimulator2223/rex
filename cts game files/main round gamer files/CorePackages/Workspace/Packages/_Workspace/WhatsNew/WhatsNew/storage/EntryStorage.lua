-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew.storage.EntryStorage
-- Decompile time: 15.10 ms

local deepClone
local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Parent = WhatsNew.Parent
local AppCommonLib = require(Parent.AppCommonLib)

require(WhatsNew.Types)

local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local u26 = AppCommonLib.Utils.AppStorageJsonCacheUtils.new(AppStorageService)

local function getOrCreateStoredEntry(a1, a2) -- Line: 34; types: a1: table, a2: string
    local v1 = a1[a2]

    if type(v1) ~= "table" then
        a1[a2] = {}
    end

    return v1
end

local function emptyDeviceData() -- Line: 43
    return {entries = {}}
end

local function normalizeDeviceData(a1) -- Line: 49; types: a1: table
    if type(a1.entries) ~= "table" then
        a1.entries = {}
    end

    return a1
end

function deepClone(a1) -- Line: 56; upvalues: deepClone (val)
    local v1 = {}

    if type(a1) == "table" then
        for i, j in a1 do
            if type(j) ~= "table" then
                v1[i] = j
            else
                v1[i] = (deepClone(j))
            end
        end
    end

    return v1
end

local function readDeviceData() -- Line: 70; upvalues: u26 (val)
    local v1 = u26:getCachedJsonForKey("WhatsNewEntries")

    if type(v1) == "table" then
        return v1
    end

    return nil
end

local function cloneStoredDeviceData(a1) -- Line: 78; upvalues: deepClone (val); types: a1: table
    local v1 = {entries = deepClone(a1.entries)}

    if type(v1.entries) ~= "table" then
        v1.entries = {}
    end

    return v1
end

local function writeDeviceData(a1)
    -- Line: 84
    -- upvalues: HttpService (val), AppStorageService (val), u26 (val)
    -- types: a1: table
    local success, err = pcall(function() -- Line: 85; upvalues: HttpService (upval), a1 (val)
        return HttpService:JSONEncode(a1)
    end)

    if success and type(err) == "string" then
        local success_2, err_2 = pcall(function() -- Line: 93; upvalues: AppStorageService (upval), err (val)
            AppStorageService:SetItem("WhatsNewEntries", err)
            AppStorageService:Flush()
        end)

        if not success_2 then
            warn((("WhatsNew EntryStorage: failed to persist storage: %*"):format(err_2)))
            return false
        end

        u26:getCachedJsonForKey("WhatsNewEntries", true)

        return true
    end

    warn((("WhatsNew EntryStorage: failed to encode storage: %*"):format(err)))

    return false
end

local function getDeviceData() -- Line: 106; upvalues: u26 (val), deepClone (val)
    local v1
    local v2 = u26:getCachedJsonForKey("WhatsNewEntries")

    if (if type(v2) ~= "table" then nil else v2) == nil then
        return {entries = {}}
    end

    v2 = {entries = deepClone(v1.entries)}

    if type(v2.entries) ~= "table" then
        v2.entries = {}
    end

    return v2
end

local function updateDeviceData(a1)
    -- Line: 115
    -- upvalues: u26 (val), deepClone (val), writeDeviceData (val)
    -- types: a1: function
    local v1 = u26:getCachedJsonForKey("WhatsNewEntries")
    local v2 = if type(v1) ~= "table" then nil else v1

    if not v2 then
        v1 = {entries = {}}
    else
        v1 = {entries = deepClone(v2.entries)}

        if type(v1.entries) ~= "table" then
            v1.entries = {}
        end
    end

    if type(v1.entries) ~= "table" then
        v1.entries = {}
    end

    local v3 = a1(v1)

    if v3 == nil then
        return
    end

    if type(v3.entries) ~= "table" then
        v3.entries = {}
    end

    writeDeviceData(v3)
end

local function toSnapshot(a1) -- Line: 129; types: a1: table?
    local v1
    local v2 = {}

    if type(a1) ~= "table" then
        return v2
    end

    for i, j in a1 do
        if type(j) == "table" then
            v1 = {optOutCount = 0, adopted = false, seen = j.seen}
            v2[i] = v1
        end
    end

    return v2
end

return {
    STORAGE_KEY = "WhatsNewEntries",
    clearJsonCacheForTests = function() -- Line: 150; upvalues: u26 (val)
        u26._jsonDecodeCache = {}
    end,
    clearForTests = function() -- Line: 153; upvalues: writeDeviceData (val), u26 (val)
        writeDeviceData({entries = {}})

        u26._jsonDecodeCache = {}
    end,
    getEntries = function() -- Line: 157; upvalues: u26 (val), deepClone (val), toSnapshot (val)
        local v1
        local v2 = u26:getCachedJsonForKey("WhatsNewEntries")
        local v3 = if type(v2) ~= "table" then nil else v2

        if v3 ~= nil then
            v1 = {entries = deepClone(v3.entries)}

            if type(v1.entries) ~= "table" then
                v1.entries = {}
            end
        else
            v1 = {entries = {}}
        end

        return (toSnapshot(v1.entries))
    end,
    markSeen = function(a1, a2) -- Line: 162; upvalues: updateDeviceData (val); types: a1: string, a2: string
        updateDeviceData(function(a1_2) -- Line: 163; upvalues: a1 (val), a2 (val)
            local entries = a1_2.entries
            local v1 = entries[a1]

            if type(v1) ~= "table" then
                entries[a1] = {}
            end

            v1.seen = a2

            return a1_2
        end)
    end,
}