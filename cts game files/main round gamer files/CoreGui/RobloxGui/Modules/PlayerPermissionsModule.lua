-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerPermissionsModule
-- Decompile time: 17.10 ms

local v1
local v2 = {}
local Players = game:GetService("Players")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")

RobloxGui:WaitForChild("Modules")

local CorePackages = game:GetService("CorePackages")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local GameSettings = UserSettings().GameSettings
local Url = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Url
local FFlagBadgeVisibilitySettingEnabled = require(CorePackages.Workspace.Packages.SharedFlags).FFlagBadgeVisibilitySettingEnabled
local FFlagInExperienceRequestProfileSettings = require(RobloxGui.Modules.Common.Flags.FFlagInExperienceRequestProfileSettings)
local VerifiedBadgeDisplayStore = require(CorePackages.Workspace.Packages.UserProfiles).Stores.VerifiedBadgeDisplayStore
local FFlagEnableVerifiedBadgeStore = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableVerifiedBadgeStore
local u68 = {}
u68.__index = u68

function u68.new(a1) -- Line: 26; upvalues: u68 (val); types: a1: userdata
    local v1 = setmetatable(
        {},
        u68
    )
    v1.player = a1
    v1.pendingGroupData = {}
    v1.pendingCanManage = {}
    v1.pendingProfileSettings = {}
    v1.groupData = nil
    v1.canManage = nil
    v1.profileSettings = nil

    return v1
end

function u68:getGroupDataAsync() -- Line: 38
    if self.groupData then
        return self.groupData
    end

    table.insert(self.pendingGroupData, (coroutine.running()))
    coroutine.yield()

    return self.groupData
end

function u68:getCanManageAsync() -- Line: 49
    if self.canManage ~= nil then
        return self.canManage
    end

    table.insert(self.pendingCanManage, (coroutine.running()))
    coroutine.yield()

    return self.canManage
end

function u68:getProfileSettingsAsync() -- Line: 60
    if self.profileSettings ~= nil then
        return self.profileSettings
    end

    table.insert(self.pendingProfileSettings, (coroutine.running()))
    coroutine.yield()

    return self.profileSettings
end

function u68:setGroupData(a2) -- Line: 71
    self.groupData = a2
    local pendingGroupData = self.pendingGroupData
    self.pendingGroupData = {}

    for k, v in pairs(pendingGroupData) do
        coroutine.resume(v)
    end
end

function u68:setCanManage(a2) -- Line: 80
    self.canManage = not not a2
    local pendingCanManage = self.pendingCanManage
    self.pendingCanManage = {}

    for k, v in pairs(pendingCanManage) do
        coroutine.resume(v)
    end
end

function u68:setProfileSettings(a2) -- Line: 90
    self.profileSettings = a2
    local pendingProfileSettings = self.pendingProfileSettings
    self.pendingProfileSettings = {}

    for k, v in pairs(pendingProfileSettings) do
        coroutine.resume(v)
    end
end

function u68:destroy() -- Line: 99
    for k, v in pairs(self.pendingGroupData) do
        coroutine.resume(v)
    end

    for k2, i in pairs(self.pendingCanManage) do
        coroutine.resume(i)
    end

    for k3, j in pairs(self.pendingProfileSettings) do
        coroutine.resume(j)
    end
end

local u77 = {}

local function getPlayerInfo(a1) -- Line: 115; upvalues: u77 (val), u68 (val); types: a1: userdata
    local v1 = u77[a1]

    if not v1 and a1.Parent ~= nil then
        u77[a1] = (u68.new(a1))
    end

    return v1
end

spawn(function() -- Line: 124; upvalues: Players (val), u77 (val), u68 (val)
    (game:GetService("RobloxReplicatedStorage"):WaitForChild("NewPlayerGroupDetails", (1 / 0))).OnClientEvent:Connect(function(...)
        -- Line: 128
        -- upvalues: Players (upval), u77 (upval), u68 (upval)
        local v1 = {...}

        if #v1 == 1 then
            local PlayerByUserId, v2

            for k, v in pairs(v1[1]) do
                PlayerByUserId = Players:GetPlayerByUserId((tonumber(k)))

                if PlayerByUserId then
                    v2 = u77[PlayerByUserId]

                    if not v2 and PlayerByUserId.Parent ~= nil then
                        v2 = u68.new(PlayerByUserId)
                        u77[PlayerByUserId] = v2
                    end

                    if v2 then
                        v2:setGroupData(v)
                    end
                end
            end

            return
        end

        local v3 = v1[1]
        local v4 = v1[2]
        local PlayerByUserId_2 = Players:GetPlayerByUserId((tonumber(v3)))

        if PlayerByUserId_2 then
            local v5 = u77[PlayerByUserId_2]

            if not v5 and PlayerByUserId_2.Parent ~= nil then
                v5 = u68.new(PlayerByUserId_2)
                u77[PlayerByUserId_2] = v5
            end

            if v5 then
                v5:setGroupData(v4)
            end
        end
    end)
end)

coroutine.wrap(function() -- Line: 159; upvalues: Players (val), u77 (val), u68 (val)
    (game:GetService("RobloxReplicatedStorage"):WaitForChild("NewPlayerCanManageDetails", (1 / 0))).OnClientEvent:Connect(function(a1, a2)
        -- Line: 165
        -- upvalues: Players (upval), u77 (upval), u68 (upval)
        local PlayerByUserId = Players:GetPlayerByUserId((tonumber(a1)))

        if PlayerByUserId then
            local v1 = u77[PlayerByUserId]

            if not v1 and PlayerByUserId.Parent ~= nil then
                v1 = u68.new(PlayerByUserId)
                u77[PlayerByUserId] = v1
            end

            if v1 then
                v1:setCanManage(a2)
            end
        end
    end)
end)()

coroutine.wrap(function()
    -- Line: 176
    -- upvalues: Players (val), u77 (val), u68 (val), FFlagEnableVerifiedBadgeStore (val)
    -- upvalues: VerifiedBadgeDisplayStore (val), FFlagInExperienceRequestProfileSettings (val)
    local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
    ;(RobloxReplicatedStorage:WaitForChild("SendPlayerProfileSettings", (1 / 0))).OnClientEvent:Connect(function(a1, a2)
        -- Line: 182
        -- upvalues: Players (upval), u77 (upval), u68 (upval), FFlagEnableVerifiedBadgeStore (upval)
        -- upvalues: VerifiedBadgeDisplayStore (upval)
        local PlayerByUserId = Players:GetPlayerByUserId((tonumber(a1)))

        if PlayerByUserId then
            local v1 = u77[PlayerByUserId]

            if not v1 and PlayerByUserId.Parent ~= nil then
                v1 = u68.new(PlayerByUserId)
                u77[PlayerByUserId] = v1
            end

            if v1 then
                v1:setProfileSettings(a2)
            end

            if FFlagEnableVerifiedBadgeStore and a2.isInExperienceNameEnabled ~= nil then
                VerifiedBadgeDisplayStore.get().setBadgeVisibility(PlayerByUserId.UserId, not a2.isInExperienceNameEnabled)
            end
        end
    end)

    if FFlagInExperienceRequestProfileSettings then
        RobloxReplicatedStorage:WaitForChild("RequestPlayerProfileSettings", (1 / 0)):FireServer()
    end
end)()

Players.PlayerRemoving:Connect(function(a1) -- Line: 207; upvalues: u77 (val)
    if u77[a1] then
        local v1 = u77[a1]
        u77[a1] = nil

        v1:destroy()
    end
end)

local function NewInGroupFunctionFactory(a1) -- Line: 215; upvalues: u77 (val), u68 (val)
    return function(a1_2) -- Line: 216; upvalues: u77 (upval), u68 (upval), a1 (val)
        local v1 = u77[a1_2]

        if not v1 and a1_2.Parent ~= nil then
            v1 = u68.new(a1_2)
            u77[a1_2] = v1
        end

        if v1 then
            local v2 = v1:getGroupDataAsync()

            if v2 and v2[a1] then
                return true
            end
        end

        return false
    end
end

local u96 = {}
local u97 = "SpanishLocalizationExpert"
local u99 = "BrazilianLocalizationExpert"
local u101 = "FrenchLocalizationExpert"
local u103 = "GermanLocalizationExpert"

u96[1] = function(a1) -- Line: 216; upvalues: u77 (val), u68 (val), u97 (val)
    local v1 = u77[a1]

    if not v1 and a1.Parent ~= nil then
        u77[a1] = (u68.new(a1))
    end

    if v1 then
        local v2 = v1:getGroupDataAsync()

        if v2 and v2[u97] then
            return true
        end
    end

    return false
end

u96[2] = function(a1) -- Line: 216; upvalues: u77 (val), u68 (val), u99 (val)
    local v1 = u77[a1]

    if not v1 and a1.Parent ~= nil then
        u77[a1] = (u68.new(a1))
    end

    if v1 then
        local v2 = v1:getGroupDataAsync()

        if v2 and v2[u99] then
            return true
        end
    end

    return false
end

u96[3] = function(a1) -- Line: 216; upvalues: u77 (val), u68 (val), u101 (val)
    local v1 = u77[a1]

    if not v1 and a1.Parent ~= nil then
        u77[a1] = (u68.new(a1))
    end

    if v1 then
        local v2 = v1:getGroupDataAsync()

        if v2 and v2[u101] then
            return true
        end
    end

    return false
end

u96[4] = function(a1) -- Line: 216; upvalues: u77 (val), u68 (val), u103 (val)
    local v1 = u77[a1]

    if not v1 and a1.Parent ~= nil then
        u77[a1] = (u68.new(a1))
    end

    if v1 then
        local v2 = v1:getGroupDataAsync()

        if v2 and v2[u103] then
            return true
        end
    end

    return false
end

local function NewIsLocalizationExpertFunctionFactory() -- Line: 235; upvalues: u96 (val)
    return function(a1) -- Line: 236; upvalues: u96 (upval)
        local v1 = #u96

        for i = 1, v1 do
            if u96[i](a1) then
                return true
            end
        end

        return false
    end
end

local function IsPlaceOwnerFunctionFactory() -- Line: 246; upvalues: u77 (val), u68 (val)
    if game.CreatorType ~= Enum.CreatorType.Group then
        return function(a1) -- Line: 250
            return a1.UserId == game.CreatorId
        end
    end

    local u3 = "PlaceCreator"

    return function(a1) -- Line: 216; upvalues: u77 (upval), u68 (upval), u3 (val)
        local v1 = u77[a1]

        if not v1 and a1.Parent ~= nil then
            v1 = u68.new(a1)
            u77[a1] = v1
        end

        if v1 then
            local v2 = v1:getGroupDataAsync()

            if v2 and v2[u3] then
                return true
            end
        end

        return false
    end
end

local u110 = "Admin"

function v2.IsPlayerAdminAsync(a1) -- Line: 216; upvalues: u77 (val), u68 (val), u110 (val)
    local v1 = u77[a1]

    if not v1 and a1.Parent ~= nil then
        u77[a1] = (u68.new(a1))
    end

    if v1 then
        local v2 = v1:getGroupDataAsync()

        if v2 and v2[u110] then
            return true
        end
    end

    return false
end

local u112 = "Intern"

function v2.IsPlayerInternAsync(a1) -- Line: 216; upvalues: u77 (val), u68 (val), u112 (val)
    local v1 = u77[a1]

    if not v1 and a1.Parent ~= nil then
        u77[a1] = (u68.new(a1))
    end

    if v1 then
        local v2 = v1:getGroupDataAsync()

        if v2 and v2[u112] then
            return true
        end
    end

    return false
end

local u114 = "Star"

function v2.IsPlayerStarAsync(a1) -- Line: 216; upvalues: u77 (val), u68 (val), u114 (val)
    local v1 = u77[a1]

    if not v1 and a1.Parent ~= nil then
        u77[a1] = (u68.new(a1))
    end

    if v1 then
        local v2 = v1:getGroupDataAsync()

        if v2 and v2[u114] then
            return true
        end
    end

    return false
end

function v2.IsPlayerLocalizationExpertAsync(a1) -- Line: 236; upvalues: u96 (val)
    local v1 = #u96

    for i = 1, v1 do
        if u96[i](a1) then
            return true
        end
    end

    return false
end

if game.CreatorType ~= Enum.CreatorType.Group then
    function v1(a1) -- Line: 250
        return a1.UserId == game.CreatorId
    end
else
    local u120 = "PlaceCreator"

    function v1(a1) -- Line: 216; upvalues: u77 (val), u68 (val), u120 (val)
        local v1 = u77[a1]

        if not v1 and a1.Parent ~= nil then
            u77[a1] = (u68.new(a1))
        end

        if v1 then
            local v2 = v1:getGroupDataAsync()

            if v2 and v2[u120] then
                return true
            end
        end

        return false
    end
end

v2.IsPlayerPlaceOwnerAsync = v1

function v2.CanPlayerManagePlaceAsync(a1) -- Line: 255; upvalues: u77 (val), u68 (val)
    local v1 = u77[a1]

    if not v1 and a1.Parent ~= nil then
        u77[a1] = (u68.new(a1))
    end

    if v1 then
        return v1:getCanManageAsync() or false
    end

    return false
end

function v2.IsPlayerInExperienceNameEnabledAsync(a1) -- Line: 264; upvalues: u77 (val), u68 (val)
    local v1 = u77[a1]

    if not v1 and a1.Parent ~= nil then
        u77[a1] = (u68.new(a1))
    end

    if v1 then
        local v2 = v1:getProfileSettingsAsync()

        if v2 then
            return v2.isInExperienceNameEnabled
        end
    end

    return false
end

if FFlagBadgeVisibilitySettingEnabled then
    function v2.SetPlayerInExperienceNameEnabled(a1, a2)
        -- Line: 275
        -- upvalues: Url (val), HttpService (val), HttpRbxApiService (val)
        pcall(function() -- Line: 276; upvalues: Url (upval), HttpService (upval), a2 (val), HttpRbxApiService (upval)
            local UpdatePlayerProfileSettings = game:GetService("RobloxReplicatedStorage"):WaitForChild("UpdatePlayerProfileSettings", (1 / 0))
            local v1 = Url.APIS_URL .. "user-profile-api/v1/user/profiles/settings"
            local v2 = HttpService:JSONEncode({userProfileSettings = {isInExperienceNameEnabled = a2}})

            HttpRbxApiService:PostAsyncFullUrl(v1, v2, Enum.ThrottlingPriority.Default, Enum.HttpContentType.ApplicationJson, Enum.HttpRequestType.Players)
            UpdatePlayerProfileSettings:FireServer({isInExperienceNameEnabled = a2})
        end)
    end
end

return v2