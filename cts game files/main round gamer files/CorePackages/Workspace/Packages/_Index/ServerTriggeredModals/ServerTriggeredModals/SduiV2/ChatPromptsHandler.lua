-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.ChatPromptsHandler
-- Decompile time: 0.76 ms

local Parent = script:FindFirstAncestor("ServerTriggeredModals").Parent
local React = require(Parent.React)
local NotificationsUpsell = require(Parent.NotificationsUpsell)
local usePushPermissionClientAttributes = NotificationsUpsell.usePushPermissionClientAttributes
local useOpenPendingLegacyUpsell = NotificationsUpsell.ChatPushUpsellLegacyPrompt.useOpenPendingLegacyUpsell
local PromptsHandler = require(script.Parent.PromptsHandler).PromptsHandler
local PromptsEntryPoint = require(script.Parent.PromptsEntryPoint)

return function()
    -- Line: 15
    -- upvalues: usePushPermissionClientAttributes (val), useOpenPendingLegacyUpsell (val), React (val)
    -- upvalues: PromptsHandler (val), PromptsEntryPoint (val)
    local v1 = usePushPermissionClientAttributes()
    useOpenPendingLegacyUpsell()

    if v1 == nil then
        return nil
    end

    return React.createElement(
        PromptsHandler,
        {entryPoint = PromptsEntryPoint.ChatLandingOpen, clientAttributes = v1}
    )
end