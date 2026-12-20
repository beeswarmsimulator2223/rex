-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceDetailsPrompt.InExperienceDetailsPrompt.InExperienceDetailsPromptApp
-- Decompile time: 4.02 ms

local TeleportService = game:GetService("TeleportService")
local InExperienceDetailsPrompt = script:FindFirstAncestor("InExperienceDetailsPrompt")
local Parent = InExperienceDetailsPrompt.Parent
local React = require(Parent.React)
local InExperienceDetailsPromptContainer = require(InExperienceDetailsPrompt.Features.InExperienceDetailsPromptContainer)
local fireInExperienceDetailsPromptOpenedEvent = require(Parent.DiscoveryAnalytics).Events.fireInExperienceDetailsPromptOpenedEvent
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppIedpOverlayAndNavigationFix = (require(Parent.SharedFlags)).FFlagLuaAppIedpOverlayAndNavigationFix

return function()
    -- Line: 15
    -- upvalues: React (val), TeleportService (val), fireInExperienceDetailsPromptOpenedEvent (val)
    -- upvalues: DiscoveryEventErrorLogger (val), FFlagLuaAppIedpOverlayAndNavigationFix (val)
    -- upvalues: InExperienceDetailsPromptContainer (val)
    local u3, u4 = React.useState(nil)
    local v1, u9 = React.useState(false)

    React.useEffect(
        function()
            -- Line: 19
            -- upvalues: TeleportService (upval), u4 (val), u9 (val), fireInExperienceDetailsPromptOpenedEvent (upval)
            local u5 = TeleportService.OpenExperienceDetailsPrompt:Connect(function(a1)
                -- Line: 20
                -- upvalues: u4 (upval), u9 (upval), fireInExperienceDetailsPromptOpenedEvent (upval)
                u4((tostring(a1)))
                u9(true)
                fireInExperienceDetailsPromptOpenedEvent({targetUniverseId = tostring(a1)})
            end)
            return function() -- Line: 27; upvalues: u5 (val)
                if u5 then
                    u5:Disconnect()
                end
            end
        end,
        {}
    )

    if v1 and u3 then
        local function closePrompt() -- Line: 38; upvalues: u4 (val), u9 (val)
            u4(nil)
            u9(false)
        end

        local v2 = {
            universeId = u3,
            onJoin = function(a1)
                -- Line: 45
                -- upvalues: TeleportService (upval), u4 (val), u9 (val), DiscoveryEventErrorLogger (upval), u3 (val)
                -- types: a1: number?
                if not a1 then
                    DiscoveryEventErrorLogger.reportError(
                        "InExperienceDetailsPromptAppOnJoinMissingRootPlaceId",
                        "Missing valid root place id for universe id",
                        {universeId = u3}
                    )
                    return
                end

                TeleportService:PromptExperienceDetailsCompleted(Enum.PromptExperienceDetailsResult.TeleportAttempted)
                TeleportService:Teleport(a1)
                u4(nil)
                u9(false)
            end,
            onClose = function() -- Line: 58; upvalues: TeleportService (upval), u4 (val), u9 (val)
                TeleportService:PromptExperienceDetailsCompleted(Enum.PromptExperienceDetailsResult.PromptClosed)
                u4(nil)
                u9(false)
            end,
        }

        if FFlagLuaAppIedpOverlayAndNavigationFix then
            return (React.createElement(InExperienceDetailsPromptContainer, v2))
        end

        return (React.createElement(
            "ScreenGui",
            {ScreenInsets = Enum.ScreenInsets.None},
            {
                InExperienceDetailsPrompt = React.createElement(InExperienceDetailsPromptContainer, v2),
            }
        ))
    end

    return nil
end