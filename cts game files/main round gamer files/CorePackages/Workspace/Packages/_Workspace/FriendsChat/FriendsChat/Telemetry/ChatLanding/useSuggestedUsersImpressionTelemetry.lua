-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Telemetry.ChatLanding.useSuggestedUsersImpressionTelemetry
-- Decompile time: 2.05 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local ChatLandingTelemetryLayer = require(Parent.AppChat.ChatLandingTelemetryLayer)

require(Parent.AppChat.ConversationListTrailingItems)

local useTelemetry = require(Parent.AppChat.useTelemetry)
local SuggestedUsersTelemetryEvents = require(script.Parent.SuggestedUsersTelemetryEvents)

local function countSuggestedUsersBySource(a1) -- Line: 15; types: a1: table?
    local v1 = {friendRequestCount = 0, inServerCount = 0}

    if a1 == nil then
        return v1
    end

    for i, j in a1 do
        if j.kind == "suggestedUser" then
            if j.source == "friendRequest" then
                v1.friendRequestCount = v1.friendRequestCount + 1
            elseif j.source == "inServer" then
                v1.inServerCount = v1.inServerCount + 1
            end
        end
    end

    return v1
end

return function(a1)
    -- Line: 35
    -- upvalues: useTelemetry (val), ChatLandingTelemetryLayer (val), React (val), countSuggestedUsersBySource (val)
    -- upvalues: SuggestedUsersTelemetryEvents (val)
    -- types: a1: table?
    local v1 = useTelemetry(ChatLandingTelemetryLayer.Context)
    local u8 = React.useRef(v1.emit)
    u8.current = v1.emit
    local u13 = React.useRef(a1)
    u13.current = a1
    local u17 = React.useRef(false)

    return React.useCallback(
        function()
            -- Line: 43
            -- upvalues: u17 (val), countSuggestedUsersBySource (upval), u13 (val), u8 (val)
            -- upvalues: SuggestedUsersTelemetryEvents (upval)
            if u17.current then
                return
            end

            local v1 = countSuggestedUsersBySource(u13.current)

            if v1.friendRequestCount == 0 and v1.inServerCount == 0 then
                return
            end

            u17.current = true
            u8.current(SuggestedUsersTelemetryEvents.SuggestedUsersRendered, v1)
        end,
        {}
    )
end