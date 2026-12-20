-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BlockingUtility.BlockingUtility.BlockingUtility
-- Decompile time: 20.93 ms

local Parent = (script:FindFirstAncestor("BlockingUtility")).Parent
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local Url = require(Parent.Http).Url
local v1 = {}
v1.__index = v1
local u36 = nil

spawn(function() -- Line: 19; upvalues: u36 (ref), RobloxReplicatedStorage (val)
    u36 = RobloxReplicatedStorage:WaitForChild("UpdatePlayerBlockList", (1 / 0))
end)

local BindableEvent = Instance.new("BindableEvent")
local BindableEvent_2 = Instance.new("BindableEvent")
local BindableEvent_3 = Instance.new("BindableEvent")
local u49 = false
local BindableEvent_4 = Instance.new("BindableEvent")
local u53 = {}
local u54 = {}

local function getBlockedUserIdsFromBlockedList() -- Line: 32; upvalues: u53 (ref)
    local v1 = {}

    for i, j in u53 do
        table.insert(v1, i)
    end

    return v1
end

local function getBlockedUserIds() -- Line: 40; upvalues: Players (val), u49 (ref), u53 (ref)
    if not (0 < Players.LocalPlayer.UserId) then
        return {}
    end

    local v1 = 0

    while not u49 do
        v1 = v1 + wait()

        if v1 > 5 then
            return {}
        end
    end

    local v2 = {}

    for i, j in u53 do
        table.insert(v2, i)
    end

    return v2
end

local function isBlocked(a1) -- Line: 57; upvalues: u53 (ref)
    if u53[a1] then
        return true
    end

    return false
end

local function isMuted(a1) -- Line: 64; upvalues: u54 (val)
    if u54[a1] ~= nil and u54[a1] == true then
        return true
    end

    return false
end

local function BlockPlayerAsync(a1)
    -- Line: 71
    -- upvalues: Players (val), u53 (ref), BindableEvent (val), Url (val), HttpRbxApiService (val), HttpService (val)
    -- upvalues: u36 (ref), BindableEvent_2 (val)
    local LocalPlayer = Players.LocalPlayer

    if a1 and LocalPlayer ~= a1 then
        local UserId = a1.UserId

        if UserId > 0 then
            if not not u53[UserId] then
                return true
            end

            u53[UserId] = true
            BindableEvent:Fire(UserId, true)

            local success, err = pcall(function()
                -- Line: 81
                -- upvalues: Url (upval), a1 (val), HttpRbxApiService (upval), HttpService (upval)
                local v1 = Url.APIS_URL
                    .. "user-blocking-api/v1/users/" .. (tostring(a1.UserId)) .. "/block-user"
                local v2 = HttpRbxApiService:PostAsyncFullUrl(v1, "")

                if v2 then
                    return (HttpService:JSONDecode(v2))
                end
            end)
            local v1 = success
            local v2 = err

            if not v1 or not v2 then
                u53[UserId] = nil
                BindableEvent:Fire(UserId, false)
            else
                if u36 then
                    u36:FireServer(UserId, true)
                end

                BindableEvent_2:Fire(UserId, true)
            end

            return v1 and v2
        end
    end

    return false
end

local function UnblockPlayerAsync(a1)
    -- Line: 115
    -- upvalues: u53 (ref), BindableEvent (val), Url (val), HttpRbxApiService (val), HttpService (val), u36 (ref)
    -- upvalues: BindableEvent_2 (val)
    if not a1 then
        return false
    end

    local UserId = a1.UserId

    if not not not u53[UserId] then
        return true
    end

    u53[UserId] = nil
    BindableEvent:Fire(UserId, false)

    local success, err = pcall(function()
        -- Line: 124
        -- upvalues: Url (upval), a1 (val), HttpRbxApiService (upval), HttpService (upval)
        local v1 = Url.APIS_URL
            .. "user-blocking-api/v1/users/" .. (tostring(a1.UserId)) .. "/unblock-user"
        local v2 = HttpRbxApiService:PostAsyncFullUrl(v1, "")

        if not v2 then
            return
        end

        v2 = HttpService:JSONDecode(v2)

        return v2 and not v2.errors
    end)
    local v1 = success
    local v2 = err

    if not v1 or not v2 then
        u53[UserId] = true
        BindableEvent:Fire(UserId, true)
    else
        if u36 then
            u36:FireServer(UserId, false)
        end

        BindableEvent_2:Fire(UserId, false)
    end

    return v1 and v2
end

local function AddPlayerToBlockList(a1)
    -- Line: 161
    -- upvalues: Players (val), u53 (ref), BindableEvent (val), u36 (ref), BindableEvent_2 (val)
    local LocalPlayer = Players.LocalPlayer

    if a1 and LocalPlayer ~= a1 then
        local UserId = a1.UserId

        if UserId > 0 then
            if not not not u53[UserId] then
                u53[UserId] = true
                BindableEvent:Fire(UserId, true)

                if u36 then
                    u36:FireServer(UserId, true)
                end

                if BindableEvent_2 then
                    BindableEvent_2:Fire(UserId, true)
                end
            end

            return true
        end
    end

    return false
end

local function RemovePlayerFromBlockList(a1)
    -- Line: 189
    -- upvalues: u53 (ref), BindableEvent (val), u36 (ref), BindableEvent_2 (val)
    if not a1 then
        return false
    end

    local UserId = a1.UserId

    if not not u53[UserId] then
        u53[UserId] = nil
        BindableEvent:Fire(UserId, false)

        if u36 then
            u36:FireServer(UserId, false)
        end

        if BindableEvent_2 then
            BindableEvent_2:Fire(UserId, false)
        end
    end

    return true
end

local function MutePlayer(a1) -- Line: 211; upvalues: Players (val), u54 (val), BindableEvent_3 (val)
    local LocalPlayer = Players.LocalPlayer

    if a1 and LocalPlayer ~= a1 then
        local UserId = a1.UserId

        if UserId > 0 and not (if u54[UserId] == nil then false else not (u54[UserId] ~= true)) then
            u54[UserId] = true
            BindableEvent_3:Fire(UserId, true)
        end
    end
end

local function UnmutePlayer(a1) -- Line: 224; upvalues: u54 (val), BindableEvent_3 (val)
    if a1 then
        local UserId = a1.UserId
        u54[UserId] = nil

        BindableEvent_3:Fire(UserId, false)
    end
end

local BindableEvent_5 = Instance.new("BindableEvent")
local BindableEvent_6 = Instance.new("BindableEvent")
local BindableEvent_7 = Instance.new("BindableEvent")
local BindableEvent_8 = Instance.new("BindableEvent")

BindableEvent.Event:Connect(function(a1, a2)
    -- Line: 239
    -- upvalues: Players (val), BindableEvent_5 (val), BindableEvent_6 (val)
    local PlayerByUserId = Players:GetPlayerByUserId(a1)

    if PlayerByUserId then
        if a2 then
            BindableEvent_5:Fire(PlayerByUserId)
            return
        end

        BindableEvent_6:Fire(PlayerByUserId)
    end
end)

BindableEvent_3.Event:Connect(function(a1, a2)
    -- Line: 252
    -- upvalues: Players (val), BindableEvent_7 (val), BindableEvent_8 (val)
    local PlayerByUserId = Players:GetPlayerByUserId(a1)

    if PlayerByUserId then
        if a2 then
            BindableEvent_7:Fire(PlayerByUserId)
            return
        end

        BindableEvent_8:Fire(PlayerByUserId)
    end
end)

StarterGui:RegisterGetCore(
    "PlayerBlockedEvent",
    function() -- Line: 265; upvalues: BindableEvent_5 (val)
        return BindableEvent_5
    end
)

StarterGui:RegisterGetCore(
    "PlayerUnblockedEvent",
    function() -- Line: 268; upvalues: BindableEvent_6 (val)
        return BindableEvent_6
    end
)

StarterGui:RegisterGetCore(
    "PlayerMutedEvent",
    function() -- Line: 271; upvalues: BindableEvent_7 (val)
        return BindableEvent_7
    end
)

StarterGui:RegisterGetCore(
    "PlayerUnmutedEvent",
    function() -- Line: 274; upvalues: BindableEvent_8 (val)
        return BindableEvent_8
    end
)

task.spawn(function() -- Line: 278; upvalues: u53 (ref), u49 (ref), BindableEvent (val), BindableEvent_4 (val)
    (game:GetService("RobloxReplicatedStorage"):WaitForChild("SendPlayerBlockList", (1 / 0))).OnClientEvent:Connect(function(a1)
        -- Line: 281
        -- upvalues: u53 (upval), u49 (upval), BindableEvent (upval), BindableEvent_4 (upval)
        local v1 = {}

        for i, j in a1 do
            v1[(tonumber(i))] = true
        end

        local v2 = u53
        u53 = v1
        u49 = true

        for k in v1 do
            if not v2[k] then
                BindableEvent:Fire(k, true)
            end
        end

        for n in v2 do
            if not v1[n] then
                BindableEvent:Fire(n, false)
            end
        end

        BindableEvent_4:Fire()
    end)
end)

task.spawn(function() -- Line: 306; upvalues: u53 (ref), BindableEvent (val)
    (game:GetService("RobloxReplicatedStorage"):WaitForChild("UpdateLocalPlayerBlockList", (1 / 0))).OnClientEvent:Connect(function(a1, a2)
        -- Line: 310
        -- upvalues: u53 (upval), BindableEvent (upval)
        u53[a1] = if not a2 then nil else true
        BindableEvent:Fire(a1, a2)
    end)
end)

function v1.BlockPlayerAsync(a1, a2) -- Line: 316; upvalues: BlockPlayerAsync (val)
    return (BlockPlayerAsync(a2))
end

function v1.UnblockPlayerAsync(a1, a2) -- Line: 320; upvalues: UnblockPlayerAsync (val)
    return (UnblockPlayerAsync(a2))
end

function v1.MutePlayer(a1, a2) -- Line: 324; upvalues: MutePlayer (val)
    return MutePlayer(a2)
end

function v1.UnmutePlayer(a1, a2) -- Line: 328; upvalues: UnmutePlayer (val)
    return UnmutePlayer(a2)
end

function v1.IsPlayerBlockedByUserId(a1, a2) -- Line: 332; upvalues: u53 (ref)
    if u53[a2] then
        return true
    end

    return false
end

function v1.GetBlockedStatusChangedEvent(a1) -- Line: 336; upvalues: BindableEvent (val)
    return BindableEvent.Event
end

function v1.GetAfterBlockedStatusChangedEvent(a1) -- Line: 342; upvalues: BindableEvent_2 (val)
    return BindableEvent_2.Event
end

function v1.GetMutedStatusChangedEvent(a1) -- Line: 346; upvalues: BindableEvent_3 (val)
    return BindableEvent_3.Event
end

function v1.IsPlayerMutedByUserId(a1, a2) -- Line: 350; upvalues: u54 (val)
    if u54[a2] ~= nil and u54[a2] == true then
        return true
    end

    return false
end

function v1.GetBlockedUserIdsAsync(a1) -- Line: 354; upvalues: getBlockedUserIds (val)
    return (getBlockedUserIds())
end

function v1.AddPlayerToBlockList(a1, a2) -- Line: 358; upvalues: AddPlayerToBlockList (val)
    return (AddPlayerToBlockList(a2))
end

function v1.RemovePlayerFromBlockList(a1, a2) -- Line: 362; upvalues: RemovePlayerFromBlockList (val)
    return (RemovePlayerFromBlockList(a2))
end

return v1