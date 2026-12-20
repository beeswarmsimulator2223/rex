-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceService.ExperienceService.GameProtocol
-- Decompile time: 3.91 ms

local HttpService = game:GetService("HttpService")
local Parent = script.Parent.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local t = require(Parent.t)
local Cryo = require(Parent.Cryo)
local default = require(Parent.LoggingProtocol).default

require(script.Parent.GameProtocolTypes)

local GetFFlagMoveLuaExpLaunchBegin = require(script.Parent.Flags.GetFFlagMoveLuaExpLaunchBegin)
local v1 = t.strictInterface({
    placeId = t.optional(t.number),
    userId = t.optional(t.number),
    accessCode = t.optional(t.string),
    gameInstanceId = t.optional(t.string),
    linkCode = t.optional(t.string),
    referralPage = t.optional(t.string),
    launchData = t.optional(t.string),
    eventId = t.optional(t.string),
    referredByPlayerId = t.optional(t.number),
    joinAttemptOrigin = t.optional(t.string),
    joinAttemptId = t.string,
})
local u68 = {}
u68.GAME_LAUNCH_DESCRIPTOR = {
    mid = MessageBus.getMessageId("Game", "launch"),
    validateParams = t.intersection(
        v1,
        function(a1) -- Line: 45
            return a1.placeId or a1.userId
        end
    ),
}
u68.__index = u68

function u68.new() -- Line: 57; upvalues: MessageBus (val), u68 (val)
    return (setmetatable(
        {subscriber = MessageBus.Subscriber.new()},
        u68
    ))
end

function u68.launchGame(a1, a2, a3, a4)
    -- Line: 64
    -- upvalues: HttpService (val), Cryo (val), GetFFlagMoveLuaExpLaunchBegin (val), default (val), MessageBus (val)
    -- types: a1: table, a3: string?, a4: function?
    if type(a2.placeId) == "string" then
        a2.placeId = tonumber(a2.placeId)
    end

    if type(a2.userId) == "string" then
        a2.userId = tonumber(a2.userId)
    end

    local v1 = Cryo.Dictionary.join(
        a2,
        {
            joinAttemptId = if a2.joinAttemptId == nil then HttpService:GenerateGUID(false) else a2.joinAttemptId,
            joinAttemptOrigin = if a3 == nil then a2.joinAttemptOrigin else a3,
        }
    )

    if a4 then
        local joinAttemptId
        a4(joinAttemptId)
    end

    if GetFFlagMoveLuaExpLaunchBegin() then
        default:logEvent("experience_launch_begin")
    end

    MessageBus.publish(a1.GAME_LAUNCH_DESCRIPTOR, v1)
end

u68.default = u68.new()

return u68