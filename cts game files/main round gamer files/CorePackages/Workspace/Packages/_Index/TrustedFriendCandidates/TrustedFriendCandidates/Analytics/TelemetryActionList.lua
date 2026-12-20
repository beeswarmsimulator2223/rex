-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedFriendCandidates.TrustedFriendCandidates.Analytics.TelemetryActionList
-- Decompile time: 6.60 ms

local Parent = (script:FindFirstAncestor("TrustedFriendCandidates")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local SupportedTelemetryBackends = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends
local EventTypes = SocialLuaAnalytics.Analytics.Enums.EventTypes
local Contexts = SocialLuaAnalytics.Analytics.Enums.Contexts
local Sources = SocialLuaAnalytics.Analytics.Enums.Sources
local ButtonNames = require(script.Parent.ButtonNames)
local EventNames = require(script.Parent.EventNames)

local function identity(a1) -- Line: 15
    return a1
end

local FriendsLandingTrustedCandidates = Sources.FriendsLandingTrustedCandidates
local u33 = {
    targetUserId = identity,
    absolutePosition = identity,
    contextType = identity,
    friendRequestOriginSource = identity,
    candidateState = identity,
}

local function rowEvent(a1, a2, a3)
    -- Line: 34
    -- upvalues: SupportedTelemetryBackends (val), u33 (val)
    -- types: a1: string, a2: string, a3: table
    return {
        description = a1,
        lastUpdated = {26, 11, 11},
        backendsList = {
            {
                type = SupportedTelemetryBackends.EventIngest,
                overrideName = function() -- Line: 45; upvalues: a2 (val)
                    return a2
                end,
                staticCustomFields = a3,
                dynamicCustomFields = u33,
            },
            {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
        },
    }
end

local v1 = {
    defaults = {
        links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/trusted_connections.proto",
        throttlingThousandths = game:DefineFastInt("TrustedFriendCandidatesAnalyticsThrottlingThousandths", 10000),
    },
}
v1[EventNames.SectionSeen] = {
    description = "Trusted friend candidates section shown",
    lastUpdated = {26, 11, 11},
    backendsList = {
        {
            type = SupportedTelemetryBackends.EventIngest,
            overrideName = function() -- Line: 69; upvalues: EventTypes (val)
                return EventTypes.UserSeen
            end,
            staticCustomFields = {
                namespace = "TrustedFriendCandidates",
                eventContext = Contexts.FriendsLanding,
                source = FriendsLandingTrustedCandidates,
            },
        },
        {type = SupportedTelemetryBackends.RobloxTelemetryCounter},
    },
}
v1[EventNames.RowSeen] = (rowEvent(
    "Trusted friend candidate rows shown",
    EventTypes.UserSeen,
    {
        namespace = "TrustedFriendCandidates",
        eventContext = Contexts.FriendsLanding,
        source = FriendsLandingTrustedCandidates,
    }
))
v1[EventNames.AddClicked] = (rowEvent(
    "Trusted friend candidate Add button clicked",
    EventTypes.ButtonClick,
    {
        namespace = "TrustedFriendCandidates",
        eventContext = Contexts.FriendsLanding,
        source = FriendsLandingTrustedCandidates,
        btn = ButtonNames.AddTrustedConnection,
    }
))
v1[EventNames.AcceptClicked] = (rowEvent(
    "Trusted friend candidate Accept button clicked",
    EventTypes.ButtonClick,
    {
        namespace = "TrustedFriendCandidates",
        eventContext = Contexts.FriendsLanding,
        source = FriendsLandingTrustedCandidates,
        btn = ButtonNames.AcceptTrustedConnection,
    }
))

return v1