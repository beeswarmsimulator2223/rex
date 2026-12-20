-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.perUserAppStorage
-- Decompile time: 3.75 ms

local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local function getLocalUserKey() -- Line: 12; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer == nil then
        return ""
    end

    return (tostring(LocalPlayer.UserId))
end

local function readLookup(a1) -- Line: 20; upvalues: AppStorageService (val), HttpService (val); types: a1: string
    local success, err = pcall(function() -- Line: 21; upvalues: AppStorageService (upval), a1 (val)
        return AppStorageService:GetItem(a1)
    end)

    if success and type(err) == "string" and err ~= "" then
        local success_2, err_2 = pcall(function() -- Line: 27; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if success_2 and type(err_2) == "table" then
            return err_2
        end

        return {}
    end

    return {}
end

local function writeLookup(a1, a2)
    -- Line: 36
    -- upvalues: HttpService (val), AppStorageService (val)
    -- types: a1: string, a2: table
    local success, err = pcall(function() -- Line: 37; upvalues: HttpService (upval), a2 (val)
        return HttpService:JSONEncode(a2)
    end)

    if success and type(err) == "string" then
        return (pcall(function() -- Line: 43; upvalues: AppStorageService (upval), a1 (val), err (val)
            AppStorageService:SetItem(a1, err)
            AppStorageService:Flush()
        end))
    end

    return false
end

return {
    getEntry = function(a1) -- Line: 54; upvalues: Players (val), readLookup (val); types: a1: string
        local v1
        local LocalPlayer = Players.LocalPlayer

        if (if LocalPlayer ~= nil then tostring(LocalPlayer.UserId) else "") == "" then
            return {}
        end

        local v2 = readLookup(a1)[v1]

        if type(v2) == "table" then
            return v2
        end

        return {}
    end,
    updateEntry = function(a1, a2)
        -- Line: 71
        -- upvalues: Players (val), readLookup (val), writeLookup (val)
        -- types: a1: string, a2: function
        local v1
        local LocalPlayer = Players.LocalPlayer

        if (if LocalPlayer ~= nil then tostring(LocalPlayer.UserId) else "") == "" then
            return
        end

        local v2 = readLookup(a1)
        local v3 = v2[v1]
        local v4 = a2(
            if type(v3) ~= "table" then {} else v3
        )

        if v4 == nil then
            return
        end

        v2[v1] = v4
        writeLookup(a1, v2)
    end,
}