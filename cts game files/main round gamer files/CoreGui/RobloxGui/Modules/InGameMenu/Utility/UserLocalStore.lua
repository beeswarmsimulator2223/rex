-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Utility.UserLocalStore
-- Decompile time: 2.99 ms

local AppStorageService = game:GetService("AppStorageService")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")

local function getCurrentUser() -- Line: 5; upvalues: Players (val)
    if Players.LocalPlayer and 0 < Players.LocalPlayer.UserId then
        return (tostring(Players.LocalPlayer.UserId))
    end

    return "0"
end

local function getUserKey(a1) -- Line: 14
    return "u_" .. tostring(a1 or "0")
end

local function getValuesForAllUsers(a1) -- Line: 18; upvalues: AppStorageService (val), HttpService (val)
    local Item = AppStorageService:GetItem(a1)
    local success, err = pcall(function() -- Line: 20; upvalues: HttpService (upval), Item (val)
        return HttpService:JSONDecode(Item)
    end)

    if success and type(err) == "table" then
        return err
    end

    return {default = Item}
end

local function setValuesForAllUsers(a1, a2) -- Line: 32; upvalues: HttpService (val), AppStorageService (val)
    AppStorageService:SetItem(a1, (HttpService:JSONEncode(a2)))
end

local u19 = {}
u19.__index = u19

function u19.new(a1) -- Line: 40; upvalues: Players (val), u19 (val)
    if not a1 then
        a1 = if not Players.LocalPlayer or not (0 < Players.LocalPlayer.UserId) then
            "0"
        else
            tostring(Players.LocalPlayer.UserId)
    end

    local v1 = {userId = tostring(a1)}
    setmetatable(v1, u19)

    return v1
end

function u19:GetItem(a2) -- Line: 52; upvalues: getValuesForAllUsers (val)
    local v1 = getValuesForAllUsers(a2)
    local default = v1["u_" .. tostring(self.userId or "0")]

    if default == nil then
        default = v1.default
    end

    return default
end

function u19:SetItem(a2, a3)
    -- Line: 62
    -- upvalues: getValuesForAllUsers (val), HttpService (val), AppStorageService (val)
    local v1 = getValuesForAllUsers(a2)
    local userId = self.userId
    v1["u_" .. tostring(userId or "0")] = a3

    AppStorageService:SetItem(a2, (HttpService:JSONEncode(v1)))
end

function u19.Flush(a1) -- Line: 69; upvalues: AppStorageService (val)
    AppStorageService:Flush()
end

u19.getItem = u19.GetItem
u19.setItem = u19.SetItem
u19.flush = u19.Flush

return u19