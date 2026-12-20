-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.StreamPromptsHandler
-- Decompile time: 0.99 ms

local Parent = script:FindFirstAncestor("ServerTriggeredModals").Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local PromptsHandler = require(script.Parent.PromptsHandler).PromptsHandler
local PromptsEntryPoint = require(script.Parent.PromptsEntryPoint)
local PromptStyle = require(script.Parent.PromptStyle)
local FFlagPromptsEdpOpenReplaceOnFetch = SharedFlags.FFlagPromptsEdpOpenReplaceOnFetch

return function(a1)
    -- Line: 19
    -- upvalues: React (val), PromptsHandler (val), PromptsEntryPoint (val), PromptStyle (val)
    -- upvalues: FFlagPromptsEdpOpenReplaceOnFetch (val)
    -- types: a1: table
    if a1.clientAttributes == nil then
        return nil
    end

    return React.createElement(
        PromptsHandler,
        {
            entryPoint = PromptsEntryPoint.NotificationStreamOpen,
            promptStyle = PromptStyle.InlineBanner,
            clientAttributes = a1.clientAttributes,
            bottomPadding = a1.bottomPadding,
            replaceOnFetch = if not FFlagPromptsEdpOpenReplaceOnFetch then nil else true,
        }
    )
end