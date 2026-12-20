-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Hooks.Enrichment.useVoiceSnapshot
-- Decompile time: 2.39 ms

local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local React = require(Parent.React)

local function computeChannelId(a1) -- Line: 16
    if not a1 then
        return ""
    end

    if game:GetEngineFeature("VoiceChatServiceExposesChannelId") and a1.service then
        return (tostring((a1.service:GetChannelId())))
    end

    if a1.service then
        return (tostring((a1.service:GetGroupId())))
    end

    return ""
end

local function buildState(a1) -- Line: 28
    local v1 = {}

    if a1 and a1.participants then
        local v2

        for k in pairs(a1.participants) do
            v2 = tonumber(k)

            if v2 then
                table.insert(v1, v2)
            end
        end

        table.sort(v1)
    end

    local v3 = {sortedPlayerListUserIds = v1}
    v3.channelId = if not a1 then
        ""
    else
        if not game:GetEngineFeature("VoiceChatServiceExposesChannelId") then
            if not a1.service then "" else tostring((a1.service:GetGroupId()))
        else
            if a1.service then
                tostring((a1.service:GetChannelId()))
            else
                if not a1.service then "" else tostring((a1.service:GetGroupId()))
    v3.voiceUserCount = #v1

    return v3
end

return {
    useVoiceSnapshot = function(a1) -- Line: 53; upvalues: React (val), buildState (val)
        local u6 = React.useRef((buildState(a1)))
        local v1 = {a1}

        React.useEffect(
            function() -- Line: 56; upvalues: a1 (val), u6 (val), buildState (upval)
                if not a1 then
                    return
                end

                u6.current = buildState(a1)
                local u11 = a1.participantsUpdate.Event:Connect(function()
                    -- Line: 63
                    -- upvalues: u6 (upval), buildState (upval), a1 (upval)
                    u6.current = buildState(a1)
                end)

                return function() -- Line: 67; upvalues: u11 (val)
                    u11:Disconnect()
                end
            end,
            v1
        )

        return u6
    end,
}