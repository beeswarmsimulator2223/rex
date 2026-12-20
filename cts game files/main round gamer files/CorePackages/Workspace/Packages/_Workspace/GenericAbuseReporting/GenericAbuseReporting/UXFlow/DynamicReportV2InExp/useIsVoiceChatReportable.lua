-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.UXFlow.DynamicReportV2InExp.useIsVoiceChatReportable
-- Decompile time: 2.39 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local React = require(Parent.React)
local VOICE_JOIN_PROGRESS = require(Parent.VoiceChatCore).Constants.VOICE_JOIN_PROGRESS

return {
    useIsVoiceChatReportable = function(a1) -- Line: 25; upvalues: VOICE_JOIN_PROGRESS (val), React (val); types: a1: table
        local v1, u6 = React.useState(function() -- Line: 26; upvalues: a1 (val), VOICE_JOIN_PROGRESS (upval)
            return a1:UserVoiceEnabled()
                and (a1:GetVoiceJoinProgress()) ~= VOICE_JOIN_PROGRESS.Suspended
        end)
        local v2 = {a1}

        React.useEffect(
            function() -- Line: 34; upvalues: u6 (val), a1 (val), VOICE_JOIN_PROGRESS (upval)
                local u0 = true

                local function recheck()
                    -- Line: 36
                    -- upvalues: u0 (ref), u6 (upval), a1 (upval), VOICE_JOIN_PROGRESS (upval)
                    if not u0 then
                        return
                    end

                    u6(a1:UserVoiceEnabled() and (a1:GetVoiceJoinProgress()) ~= VOICE_JOIN_PROGRESS.Suspended)
                end

                ;(a1:asyncInit():andThen(recheck)):catch(recheck)

                local u20 = a1.VoiceJoinProgressChanged.Event:Connect(recheck)

                return function() -- Line: 50; upvalues: u0 (ref), u20 (val)
                    u0 = false
                    u20:Disconnect()
                end
            end,
            v2
        )

        return v1
    end,
}