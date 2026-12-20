-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.EdpOpenPromptsHandler
-- Decompile time: 1.05 ms

local Parent = script:FindFirstAncestor("ServerTriggeredModals").Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local PromptsHandler = require(script.Parent.PromptsHandler).PromptsHandler
local PromptsEntryPoint = require(script.Parent.PromptsEntryPoint)
local FFlagPromptsEdpOpenReplaceOnFetch = SharedFlags.FFlagPromptsEdpOpenReplaceOnFetch

return function(a1)
    -- Line: 16
    -- upvalues: React (val), PromptsHandler (val), PromptsEntryPoint (val), FFlagPromptsEdpOpenReplaceOnFetch (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.universeId}
    local v2 = useMemo(
        function() -- Line: 17; upvalues: a1 (val)
            if a1.universeId == nil then
                return nil
            end

            return {universeId = a1.universeId}
        end,
        v1
    )

    if v2 == nil then
        return nil
    end

    return React.createElement(
        PromptsHandler,
        {
            entryPoint = PromptsEntryPoint.ExperienceDetailsPageOpen,
            clientAttributes = v2,
            replaceOnFetch = if not FFlagPromptsEdpOpenReplaceOnFetch then nil else true,
        }
    )
end