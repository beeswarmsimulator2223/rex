-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedFriendCandidates.TrustedFriendCandidates.Analytics.useFireRowSeenEvent
-- Decompile time: 5.54 ms

local Parent = (script:FindFirstAncestor("TrustedFriendCandidates")).Parent
local React = require(Parent.React)
local EventNames = require(script.Parent.EventNames)
local fireAnalyticsEvent = require(script.Parent.fireAnalyticsEvent)

local function fireRowSeenEvent(a1)
    -- Line: 28
    -- upvalues: fireAnalyticsEvent (val), EventNames (val)
    -- types: a1: table
    if #a1 == 0 then
        return
    end

    local v1 = ""
    local v2 = ""
    local v3 = ""
    local v4 = ""
    local v5 = ""

    for i, j in a1 do
        v1 = v1 .. j.targetUserId .. ","
        v2 = v2 .. j.absolutePosition .. ","
        v3 = v3 .. (j.contextType or "") .. ","
        v4 = v4 .. (j.friendRequestOriginSource or "") .. ","
        v5 = v5 .. (j.candidateState or "") .. ","
    end

    fireAnalyticsEvent(
        EventNames.RowSeen,
        {
            targetUserId = v1,
            absolutePosition = v2,
            contextType = v3,
            friendRequestOriginSource = v4,
            candidateState = v5,
        }
    )
end

return function() -- Line: 59; upvalues: React (val), fireRowSeenEvent (val)
    local u3 = React.useRef({})
    local u7 = React.useRef({})

    return {
        onRowAnalyticsInfo = React.useCallback(
            function(a1, a2)
                -- Line: 64
                -- upvalues: u3 (val), u7 (val), fireRowSeenEvent (upval)
                -- types: a1: table, a2: boolean
                u3.current[a1.absolutePosition] = {info = a1, isReady = a2}

                if a2 and u7.current[a1.targetUserId] == false then
                    u7.current[a1.targetUserId] = true
                    fireRowSeenEvent({a1})
                end
            end,
            {}
        ),
        sendImpressions = React.useCallback(
            function(a1) -- Line: 72; upvalues: u3 (val), u7 (val), fireRowSeenEvent (upval); types: a1: table
                local v1
                local v2 = {}

                for i, j in a1 do
                    v1 = u3.current[j]

                    if v1 and u7.current[v1.info.targetUserId] == nil then
                        u7.current[v1.info.targetUserId] = v1.isReady

                        if v1.isReady then
                            table.insert(v2, v1.info)
                        end
                    end
                end

                fireRowSeenEvent(v2)
            end,
            {}
        ),
    }
end