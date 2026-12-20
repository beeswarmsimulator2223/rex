-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.trackChatLanding
-- Decompile time: 1.28 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(Parent.SocialCommon)

local FFlagAppChatTTIStaleGuard = require(AppChat.Flags.FFlagAppChatTTIStaleGuard)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local u17 = false

return function(a1) -- Line: 17; upvalues: AppChatPerfTracker (val), FFlagAppChatTTIStaleGuard (val), u17 (ref)
    pcall(function()
        -- Line: 18
        -- upvalues: a1 (val), AppChatPerfTracker (upval), FFlagAppChatTTIStaleGuard (upval), u17 (upval)
        if a1 ~= nil then
            AppChatPerfTracker.start(
                AppChatPerfTracker.Events.ChatLandingTTI,
                {entryPoint = a1, coldStart = not u17}
            )

            u17 = true

            return
        end

        AppChatPerfTracker.cancel(
            AppChatPerfTracker.Events.ChatLandingTTI,
            {}
        )

        if not FFlagAppChatTTIStaleGuard then
            return
        end

        AppChatPerfTracker.cancel(
            AppChatPerfTracker.Events.ChatConversationTTI,
            {}
        )
    end)
end