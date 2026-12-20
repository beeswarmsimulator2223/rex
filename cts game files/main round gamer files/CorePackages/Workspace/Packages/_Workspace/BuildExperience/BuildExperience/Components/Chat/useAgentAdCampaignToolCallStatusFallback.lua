-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useAgentAdCampaignToolCallStatusFallback
-- Decompile time: 12.32 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Players = game:GetService("Players")
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local AdCampaignToolCallStatus = require(Parent.DataHydration.AdCampaignToolCallStatus)

require(BuildExperience.Chat.chatTypes)

local u30 = Signals.createComputed(function() -- Line: 21
    return {cardStates = {}, pendingToolCallIds = {}}
end)

local function toolCallIdsKey(a1) -- Line: 31; types: a1: table
    return table.concat(a1, "\000")
end

return function(a1, a2)
    -- Line: 35
    -- upvalues: Players (val), AdCampaignToolCallStatus (val), React (val), u30 (val), Signals (val)
    -- upvalues: SignalsReact (val)
    -- types: a1: table, a2: number?
    local LocalPlayer = Players.LocalPlayer
    local UserId = a2

    if not UserId then
        UserId = if LocalPlayer == nil then
            nil
        else
            if not (0 < LocalPlayer.UserId) then nil else LocalPlayer.UserId
    end

    local u12 = AdCampaignToolCallStatus.getAdCampaignToolCallStatusStore(false)
    local v1 = table.concat(a1, "\000")
    local v2 = React.useRef({key = "", value = {}})

    if v2.current.key ~= v1 then
        v2.current = {key = v1, value = table.clone(a1)}
    end

    local value = v2.current.value
    local v3 = {u12, UserId, value}
    local u47 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 48; upvalues: UserId (val), value (val), u30 (upval), Signals (upval), u12 (val)
                if UserId ~= nil and #value ~= 0 then
                    return Signals.createComputed(function(a1)
                        -- Line: 52
                        -- upvalues: value (upval), u12 (upval), UserId (upval)
                        local v1, v2, v3, v4
                        local v5 = {}
                        local v6 = {}
                        local v7 = nil
                        local v8 = nil
                        local v9 = a1

                        for i, j in value, v7, v8 do
                            v3 = u12.getAndFetchToolCallStatus(UserId, j)
                            v4 = v3.data(v9)
                            v1 = v3.status(v9)

                            if v1 == "NotReady" then
                                v6[j] = true
                            elseif v1 == "Ready" and v4 ~= nil then
                                if v4.campaignId ~= nil then
                                    v2 = {campaignId = v4.campaignId}
                                    v5[j] = v2
                                elseif v4.status == "processing" or v4.status == "created" then
                                    v6[j] = true
                                end
                            end
                        end

                        return {cardStates = v5, pendingToolCallIds = v6}
                    end)
                end

                return u30
            end,
            v3
        ))
    )
    local u51 = React.useRef({})
    local v4 = {u47, UserId, u12}

    React.useEffect(
        function() -- Line: 82; upvalues: UserId (val), u47 (val), u51 (val), u12 (val)
            if UserId ~= nil and next(u47.pendingToolCallIds) ~= nil then
                local v1
                local current = u51.current

                for i in current do
                    if u47.pendingToolCallIds[i] == nil then
                        current[i] = nil
                    end
                end

                local u46 = {}
                local v2 = nil
                local v3 = nil

                for j in u47.pendingToolCallIds, v2, v3 do
                    local u31 = current[j] or 0

                    if not (u31 >= 3) then
                        v1 = 5 * 2 ^ u31
                        local u37 = nil
                        u37 = task.delay(
                            v1,
                            function()
                                -- Line: 100
                                -- upvalues: u37 (ref), u46 (val), u12 (upval), UserId (upval), j (val), current (val)
                                -- upvalues: u31 (val)
                                if u37 ~= nil then
                                    u46[u37] = nil
                                end

                                local v1 = u12.getToolCallStatus(UserId, j)
                                local v2 = v1.data(false)

                                if v1.status(false) == "Ready"
                                    and v2 ~= nil
                                    and v2.campaignId == nil then
                                    if v2.status == "processing" or v2.status == "created" then
                                        current[j] = u31 + 1
                                        u12.fetchToolCallStatus(UserId, j)
                                    end
                                end
                            end
                        )

                        if u37 ~= nil then
                            u46[u37] = true
                        end
                    end
                end

                return function() -- Line: 120; upvalues: u46 (val)
                    for i in u46 do
                        task.cancel(i)
                    end
                end
            end
        end,
        v4
    )

    return u47
end