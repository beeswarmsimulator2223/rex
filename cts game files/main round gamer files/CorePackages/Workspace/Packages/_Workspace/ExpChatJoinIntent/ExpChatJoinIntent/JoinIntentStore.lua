-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatJoinIntent.ExpChatJoinIntent.JoinIntentStore
-- Decompile time: 6.06 ms

local HttpService = game:GetService("HttpService")
local MemStorageService = game:GetService("MemStorageService")
local Parent = script.Parent
local getGameLaunchPlaceId = require(Parent.getGameLaunchPlaceId)
local parseNotificationTypes = require(Parent.parseNotificationTypes)
local u18 = {}
u18.__index = u18

local function toJoinIntent(a1) -- Line: 62
    if type(a1) ~= "table" then
        return nil
    end

    if a1.version == 1
        and type(a1.source) == "string"
        and type(a1.notificationType) == "string"
        and type(a1.placeId) == "number"
        and type(a1.createdAt) == "number" then
        local notificationId = a1.notificationId
        local chatTarget = a1.chatTarget

        return {
            version = 1,
            source = a1.source,
            notificationType = a1.notificationType,
            notificationId = if type(notificationId) ~= "string" then nil else notificationId,
            chatTarget = if type(chatTarget) ~= "string" then nil else chatTarget,
            placeId = a1.placeId,
            createdAt = a1.createdAt,
        }
    end

    return nil
end

function u18.new(a1) -- Line: 89; upvalues: parseNotificationTypes (val), u18 (val); types: a1: table
    local v1 = {notificationTypes = parseNotificationTypes(a1.notificationTypes)}
    local now = a1.now or os.time
    v1.now = now

    return (setmetatable(v1, u18))
end

function u18.handleDeeplinkTap(a1, a2)
    -- Line: 100
    -- upvalues: getGameLaunchPlaceId (val), MemStorageService (val), HttpService (val)
    -- types: a2: table
    local notificationType = a2.notificationType

    if notificationType == nil then
        return
    end

    local v1 = a1.notificationTypes[notificationType]

    if v1 == nil then
        return
    end

    local v2 = getGameLaunchPlaceId(a2.url)

    if v2 == nil then
        return
    end

    MemStorageService:SetItem(
        "ExpChatJoinIntent",
        (HttpService:JSONEncode({
            version = 1,
            source = a2.source,
            notificationType = notificationType,
            notificationId = a2.notificationId,
            chatTarget = v1.chatTarget,
            placeId = v2,
            createdAt = a1.now(),
        }))
    )
end

function u18.read(a1, a2)
    -- Line: 127
    -- upvalues: MemStorageService (val), HttpService (val), toJoinIntent (val)
    -- types: a2: number
    local v1
    local cachedRead = a1.cachedRead

    if cachedRead then
        return cachedRead
    end

    local Item = MemStorageService:GetItem("ExpChatJoinIntent")

    if Item ~= "" then
        MemStorageService:SetItem("ExpChatJoinIntent", "")

        local success, err = pcall(HttpService.JSONDecode, HttpService, Item)
        local v2 = if not success then nil else toJoinIntent(err)
        v1 = if v2 == nil then
            {result = "invalid"}
        else
            if 300 < a1.now() - v2.createdAt then
                {result = "expired", intent = v2}
            else
                if v2.placeId == a2 then
                    {result = "accepted", intent = v2}
                else
                    {result = "placeMismatch", intent = v2}
    else
        v1 = {result = "none"}
    end

    a1.cachedRead = v1

    return v1
end

function u18.getIntent(a1) -- Line: 157
    local cachedRead = a1.cachedRead

    if cachedRead and cachedRead.result == "accepted" then
        return cachedRead.intent
    end

    return nil
end

return u18