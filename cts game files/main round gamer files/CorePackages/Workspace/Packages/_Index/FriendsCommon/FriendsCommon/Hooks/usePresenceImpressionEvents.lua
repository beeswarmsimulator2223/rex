-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCommon.FriendsCommon.Hooks.usePresenceImpressionEvents
-- Decompile time: 4.63 ms

local Parent = script:FindFirstAncestor("FriendsCommon").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local LoggingProtocol = require(Parent.LoggingProtocol)
local v1 = game:DefineFastInt("PresenceImpressionLoggingThrottlePerMyriad", 10000)
local FFlagFriendsSignalMigrationTelemetry = require(Parent.SharedFlags).FFlagFriendsSignalMigrationTelemetry
local u34 = SocialLuaAnalytics.Telemetry.createEmitter({
    telemetryImpl = LoggingProtocol.default,
    defaultTelemetryConfig = {
        links = "https://docs.google.com/document/d/1uj9vb188k-wC2u3U3-UX3fm7xLffIbbvF7BDq3hs2Ak",
        throttlingThousandths = v1,
    },
    getSharedInfo = function() -- Line: 31
        return {}
    end,
})
local u45 = SocialLuaAnalytics.Telemetry.new({
    name = "PresenceImpression",
    description = "Emitted when the presence status of a friend updates on the client",
    lastUpdated = {2025, 4, 10},
    backendsList = {
        {
            type = "EventIngest",
            format = function(a1, a2) -- Line: 43; types: a1: table, a2: table
                return a1
            end,
        },
    },
})

function areEqual(a1, a2) -- Line: 50
    local v1 = false

    if a1.userPresenceType == a2.userPresenceType then
        v1 = a1.placeId == a2.placeId
    end

    return v1
end

function usePresenceImpressionEvents(a1)
    -- Line: 54
    -- upvalues: React (val), Cryo (val), u34 (val), u45 (val), FFlagFriendsSignalMigrationTelemetry (val)
    local u4, u5 = React.useState({})
    local v1 = {a1}

    React.useEffect(
        function()
            -- Line: 57
            -- upvalues: a1 (val), Cryo (upval), u4 (val), u34 (upval), u45 (upval)
            -- upvalues: FFlagFriendsSignalMigrationTelemetry (upval), u5 (val)
            local v1
            local v2 = {}

            for k, v in pairs(a1) do
                v2[v.id] = v.presence
            end

            local v3 = false

            for k2, i in pairs((Cryo.Dictionary.join(u4, v2))) do
                if v2[k2] == nil then
                    u34.emit(
                        u45,
                        {
                            presenceType = "Offline",
                            lastLocation = "Website",
                            observedUserId = k2,
                            implementationVariant = if not FFlagFriendsSignalMigrationTelemetry then
                                "UniversalAppGraphQL"
                            else
                                "UniversalAppFriendsStore",
                        }
                    )

                    v3 = true
                elseif u4[k2] == nil or not areEqual(u4[k2], v2[k2]) then
                    v1 = {
                        observedUserId = i.id,
                        presenceType = i.userPresenceType,
                        placeId = i.placeId,
                        universeId = i.universeId,
                        gameId = i.gameId,
                        lastLocation = i.lastLocation,
                        implementationVariant = if not FFlagFriendsSignalMigrationTelemetry then
                            "UniversalAppGraphQL"
                        else
                            "UniversalAppFriendsStore",
                    }
                    u34.emit(u45, v1)

                    v3 = true
                end
            end

            if v3 then
                u5(v2)
            end
        end,
        v1
    )
end

return usePresenceImpressionEvents