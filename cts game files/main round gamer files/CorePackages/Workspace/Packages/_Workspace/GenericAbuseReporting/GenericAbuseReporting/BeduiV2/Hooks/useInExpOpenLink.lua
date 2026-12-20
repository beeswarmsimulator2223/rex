-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Hooks.useInExpOpenLink
-- Decompile time: 1.04 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local default = require(Parent.LinkingProtocol).LinkingProtocol.default
local React = require(Parent.React)

return function() -- Line: 13; upvalues: React (val), default (val)
    return React.useCallback(
        function(a1) -- Line: 14; upvalues: default (upval); types: a1: string
            if a1 ~= nil and a1 ~= "" then
                default:openURL(a1)
            end
        end,
        {}
    )
end