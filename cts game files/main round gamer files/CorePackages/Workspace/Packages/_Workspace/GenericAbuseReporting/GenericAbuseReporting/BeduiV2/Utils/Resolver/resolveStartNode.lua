-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Utils.Resolver.resolveStartNode
-- Decompile time: 1.45 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local configResolvers = require(script.Parent.configResolvers)

return {
    DEFAULT_START_NODE_ID = "root",
    resolveStartNode = function(a1) -- Line: 26; upvalues: configResolvers (val)
        if a1.startNode ~= nil and a1.startNode ~= "" then
            local resolveConfig = configResolvers.resolveConfig
            local startNode = a1.startNode
            local v1 = {}
            local attributes = a1.attributes or {}
            v1.attribute = attributes
            v1.resources = {}
            v1.store = {}
            local v2 = resolveConfig(startNode, v1)

            if type(v2) == "string" then
                return v2
            end

            return "root"
        end

        return "root"
    end,
}