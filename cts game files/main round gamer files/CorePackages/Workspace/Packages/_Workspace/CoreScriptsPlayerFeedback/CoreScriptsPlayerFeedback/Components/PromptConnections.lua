-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Components.PromptConnections
-- Decompile time: 5.24 ms

local CoreScriptsPlayerFeedback = script:FindFirstAncestor("CoreScriptsPlayerFeedback")
local Parent = CoreScriptsPlayerFeedback.Parent
local ReactUtils = require(Parent.ReactUtils)
local GetFFlagEnablePlayerSupportPrompt = require(CoreScriptsPlayerFeedback.Flags.GetFFlagEnablePlayerSupportPrompt)
local React = require(Parent.React)
local useEventConnection = ReactUtils.useEventConnection
local u18 = GetFFlagEnablePlayerSupportPrompt()
local u21 = React.memo(function(a1) -- Line: 22; upvalues: useEventConnection (val); types: a1: table
    useEventConnection(a1.event, a1.handler)
    return nil
end)

return (React.memo(function(a1) -- Line: 27; upvalues: React (val), u18 (val), u21 (val); types: a1: table
    local SocialService = game:GetService("SocialService")
    local useCallback = React.useCallback
    local v1 = {a1.openFeedbackPrompt}
    local v2 = useCallback(
        function() -- Line: 30; upvalues: a1 (val)
            a1.openFeedbackPrompt()
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v3 = {a1.openFeedbackPrompt, a1.openPlayerSupportPrompt}
    local v4 = useCallback_2(
        function(a1_2, a2) -- Line: 34; upvalues: a1 (val)
            local u2 = false
            pcall(function() -- Line: 36; upvalues: u2 (ref), a1_2 (val)
                u2 = a1_2 == Enum.FeedbackType.PlayerSupport
            end)

            if not u2 or not a1.openPlayerSupportPrompt then
                a1.openFeedbackPrompt()
            else
                a1.openPlayerSupportPrompt(a2)
            end
        end,
        v3
    )
    local useCallback_3 = React.useCallback
    local v5 = {a1.openUnavailablePrompt}
    v3 = useCallback_3(
        function(a1_2) -- Line: 55; upvalues: a1 (val); types: a1_2: string
            if a1.openUnavailablePrompt then
                a1.openUnavailablePrompt(a1_2)
            end
        end,
        v5
    )
    local useCallback_4 = React.useCallback
    local v6 = {a1.openUnavailablePrompt, a1.openPlayerSupportUnavailablePrompt}
    local v7 = useCallback_4(
        function(a1_2, a2) -- Line: 60; upvalues: a1 (val); types: a1_2: string
            local u2 = false
            pcall(function() -- Line: 62; upvalues: u2 (ref), a2 (val)
                u2 = a2 == Enum.FeedbackType.PlayerSupport
            end)

            if not u2 then
                if a1.openUnavailablePrompt then
                    a1.openUnavailablePrompt(a1_2)
                end
            elseif a1.openPlayerSupportUnavailablePrompt then
                a1.openPlayerSupportUnavailablePrompt(a1_2)
            end
        end,
        v6
    )
    v6 = nil
    local v8 = nil

    if SocialService then
        local success, err = pcall(function() -- Line: 83; upvalues: SocialService (val)
            return SocialService.ShowPromptFeedbackSubmission
        end)

        if success then
            v6 = err
        end

        local success_2, err_2 = pcall(function() -- Line: 90; upvalues: SocialService (val)
            return SocialService.ShowPromptFeedbackUnavailable
        end)

        if success_2 then
            v8 = err_2
        end
    end

    local createElement = React.createElement
    local Fragment = React.Fragment
    local v9 = {}
    local v10 = v6
        and React.createElement(
            u21,
            {event = v6, handler = if not u18 then v2 else v4}
        )
        or nil
    v9.Show = v10
    v10 = v8 and React.createElement(
        u21,
        {event = v8, handler = if not u18 then v3 else v7}
    )
        or nil
    v9.Unavailable = v10

    return createElement(
        Fragment,
        {},
        v9
    )
end))