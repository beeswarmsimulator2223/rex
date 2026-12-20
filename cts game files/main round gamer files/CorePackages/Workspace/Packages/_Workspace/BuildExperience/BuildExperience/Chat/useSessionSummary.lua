-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.useSessionSummary
-- Decompile time: 1.66 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
require(Parent.DataHydration.CreatorAgentChat)

local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local parseSessionStream = require(script.Parent.parseSessionStream)

return function(a1) -- Line: 24; upvalues: React (val), SignalsReact (val), parseSessionStream (val)
    local v1 = {a1}
    local u10 = SignalsReact.useSignalState(
        (React.useCallback(
            function(a1_2) -- Line: 25; upvalues: a1 (val)
                return a1.getMergedHistory(a1_2)
            end,
            v1
        ))
    )

    return React.useMemo(
        function() -- Line: 29; upvalues: parseSessionStream (upval), u10 (val), a1 (val)
            local v1 = parseSessionStream(
                u10,
                {sessionId = a1.getCasSessionId()}
            )
            return {
                subagentTaskState = v1.subagentTaskState,
                hasPublishedTurn = v1.includesPublishTool,
            }
        end,
        {u10, a1}
    )
end