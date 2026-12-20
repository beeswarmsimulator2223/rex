-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.isExperienceChatUserProfileApiEnabled
-- Decompile time: 5.57 ms

local AppStorageService = game:GetService("AppStorageService")
game:DefineFastInt("ExperienceChatUserProfileApiRollout_v1", 0)
game:DefineFastFlag("ExperienceChatUserProfileApiEnabledForAll_v1", false)

local function v1(a1) -- Line: 8; upvalues: AppStorageService (val); types: a1: table?
    local v1 = AppStorageService

    if a1 then
        v1 = a1
    end

    local Item = v1:GetItem("AppInstallationId")
    local v2 = typeof(Item)

    if v2 == "number" then
        return Item
    end

    if v2 ~= "string" or (string.len(Item)) <= 0 then
        return nil
    end

    return (tonumber((string.sub(Item, -2))))
end

local function v2(a1, a2) -- Line: 35; upvalues: AppStorageService (val); types: a1: function, a2: table?
    local v1
    local v2 = a1()
    local v3 = AppStorageService

    if a2 then
        v3 = a2
    end

    local Item = v3:GetItem("AppInstallationId")
    local v4 = typeof(Item)

    if (if v4 == "number" then
        Item
    else
        if v4 ~= "string" then
            nil
        else
            if not ((string.len(Item)) <= 0) then tonumber((string.sub(Item, -2))) else nil)
        == nil then
        return v2 >= 100
    end

    return v1 % 100 + 1 <= v2
end

local function v3(a1, a2) -- Line: 51; upvalues: AppStorageService (val); types: a1: function, a2: table?
    local v1 = a1()
    local v2 = AppStorageService

    if a2 then
        v2 = a2
    end

    local Item = v2:GetItem("AppInstallationId")
    local v3 = typeof(Item)
    local v4 = if v3 == "number" then
        Item
    else
        if v3 ~= "string" then
            nil
        else
            if not ((string.len(Item)) <= 0) then tonumber((string.sub(Item, -2))) else nil
    local u33 = if v4 ~= nil then v4 % 100 + 1 <= v1 else v1 >= 100

    return function() -- Line: 57; upvalues: u33 (val)
        return u33
    end
end

local function v4() -- Line: 62
    return game:GetFastInt("ExperienceChatUserProfileApiRollout_v1")
end

local function v5() -- Line: 66
    return game:GetFastFlag("ExperienceChatUserProfileApiEnabledForAll_v1")
end

local FastInt = game:GetFastInt("ExperienceChatUserProfileApiRollout_v1")
local Item = AppStorageService:GetItem("AppInstallationId")
local v6 = typeof(Item)
local v7 = if v6 == "number" then
    Item
else
    if v6 ~= "string" then
        nil
    else
        if not ((string.len(Item)) <= 0) then tonumber((string.sub(Item, -2))) else nil
local u53 = if v7 ~= nil then v7 % 100 + 1 <= FastInt else FastInt >= 100

local function u58() -- Line: 57; upvalues: u53 (val)
    return u53
end

return function() -- Line: 72; upvalues: u58 (val)
    return game:GetFastFlag("ExperienceChatUserProfileApiEnabledForAll_v1") or u58()
end