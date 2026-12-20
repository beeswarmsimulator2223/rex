-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.resumeBuildChat
-- Decompile time: 6.04 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Signals = require(Parent.Signals)
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local UniverseConfiguration = require(Parent.DataHydration.UniverseConfiguration)

require(BuildExperience.Chat.chatTypes)

local function resolveUniverseIdFromSessionLoad(a1) -- Line: 36
    if a1 == nil then
        return nil
    end

    local _meta = a1._meta
    local _roblox = if _meta == nil then nil else _meta._roblox
    local universeId = if _roblox == nil then nil else _roblox.universeId

    if typeof(universeId) == "number" and universeId ~= 0 then
        return universeId
    end

    return nil
end

local function gameIconForUniverseId(a1) -- Line: 49; types: a1: number
    return string.format("rbxthumb://type=GameIcon&id=%d&w=150&h=150", a1)
end

local function makeTarget(a1, a2, a3, a4) -- Line: 53; types: a1: number?, a2: string?, a4: string
    local v1 = a1 or 0
    local v2 = {universeId = v1}
    v2.placeId = if a3 == nil then nil else a3.rootPlaceId
    v2.sessionId = a2
    v2.experienceName = if a3 == nil then a4 else if a3.name == "" then a4 else a3.name
    v2.gameIcon = if v1 == 0 then
        nil
    else
        string.format("rbxthumb://type=GameIcon&id=%d&w=150&h=150", v1)

    return v2
end

return function(a1)
    -- Line: 69
    -- upvalues: CreatorAgentChat (val), UniverseConfiguration (val), Signals (val), makeTarget (val)
    -- types: a1: table
    local sessionId = a1.sessionId
    local v1 = false

    if typeof(sessionId) == "string" then
        v1 = sessionId ~= ""
    end

    local u13 = false

    if a1.universeId ~= nil then
        u13 = a1.universeId ~= 0
    end

    if not u13 and not v1 then
        return nil
    end

    local fallbackExperienceName = a1.fallbackExperienceName
    local u36 = nil

    if not u13 and v1 then
        local creatorAgentChatStore = a1.creatorAgentChatStore
            or CreatorAgentChat.getCreatorAgentChatStore()
        u36 = creatorAgentChatStore.sessionLoad(sessionId)
    end

    local configurationStore = a1.configurationStore

    local function getConfigurationStore()
        -- Line: 86
        -- upvalues: configurationStore (ref), UniverseConfiguration (upval)
        local v1 = configurationStore or UniverseConfiguration.getUniverseConfigurationStore()
        configurationStore = v1

        return v1
    end

    local u41 = false

    return (Signals.createEffect(function(a1_2)
        -- Line: 94
        -- upvalues: u41 (ref), u13 (val), a1 (val), u36 (ref), sessionId (val), fallbackExperienceName (val)
        -- upvalues: configurationStore (ref), UniverseConfiguration (upval), makeTarget (upval)
        local universeId, v1

        if u41 then
            return
        end

        if u13 then
            universeId = a1.universeId

            if universeId == nil then
                u41 = true
                a1.onOpenChat({universeId = 0, sessionId = sessionId, experienceName = fallbackExperienceName})

                return
            end

            v1 = configurationStore or UniverseConfiguration.getUniverseConfigurationStore()
            configurationStore = v1
            v1 = v1.getAndFetchSummary(universeId)

            if v1.status(a1_2) == "NotReady" then
                return
            end

            u41 = true
            a1.onOpenChat((makeTarget(universeId, sessionId, v1.data(a1_2), fallbackExperienceName)))

            return
        end

        if u36 == nil then
            if true then
                u41 = true
                a1.onOpenChat({universeId = 0, sessionId = sessionId, experienceName = fallbackExperienceName})

                return
            end

            v1 = configurationStore or UniverseConfiguration.getUniverseConfigurationStore()
            configurationStore = v1
            v1 = v1.getAndFetchSummary(universeId)

            if v1.status(a1_2) == "NotReady" then
                return
            end

            u41 = true
            a1.onOpenChat((makeTarget(universeId, sessionId, v1.data(a1_2), fallbackExperienceName)))

            return
        end

        v1 = u36.state(a1_2)

        if v1.status == "pending" then
            return
        end

        if v1.status ~= "succeeded" then
            universeId = nil
        else
            local result = v1.result

            if result ~= nil then
                local _meta = result._meta
                local _roblox = if _meta == nil then nil else _meta._roblox
                local universeId_2 = if _roblox == nil then nil else _roblox.universeId
                universeId = if typeof(universeId_2) ~= "number" then
                    nil
                else
                    if universeId_2 == 0 then nil else universeId_2
            else
                universeId = nil
            end
        end

        if universeId == nil then
            u41 = true
            a1.onOpenChat({universeId = 0, sessionId = sessionId, experienceName = fallbackExperienceName})

            return
        end

        v1 = configurationStore or UniverseConfiguration.getUniverseConfigurationStore()
        configurationStore = v1
        v1 = v1.getAndFetchSummary(universeId)

        if v1.status(a1_2) == "NotReady" then
            return
        end

        u41 = true
        a1.onOpenChat((makeTarget(universeId, sessionId, v1.data(a1_2), fallbackExperienceName)))
    end))
end