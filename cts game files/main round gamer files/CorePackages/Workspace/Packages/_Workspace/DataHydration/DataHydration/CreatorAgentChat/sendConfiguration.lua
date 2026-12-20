-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.sendConfiguration
-- Decompile time: 2.31 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
require(script.Parent.Types.acpSession)
require(script.Parent.Types.model)

local FFlagBuildExperienceAdvancedPreviewSpecs = require(Parent.SharedFlags).FFlagBuildExperienceAdvancedPreviewSpecs

return {
    capture = function(a1, a2) -- Line: 8
        local v1 = true

        if a1 ~= "default" then
            v1 = a1 == "advanced"
        end

        assert(v1, "invalid model tier")

        local v2 = if a2 == nil then nil else table.clone(a2)

        if v2 ~= nil then
            if v2.clientToolConfig ~= nil then
                v1 = table.clone(v2.clientToolConfig)
                v1.tools = table.freeze(table.clone(v1.tools))
                v2.clientToolConfig = table.freeze(v1)
            end

            table.freeze(v2)
        end

        return table.freeze({tier = a1, experiment = v2})
    end,
    sameExperiment = function(a1, a2) -- Line: 22; upvalues: FFlagBuildExperienceAdvancedPreviewSpecs (val)
        if a1 ~= nil and a2 ~= nil then
            if a1.specVersion == a2.specVersion and a1.runId == a2.runId then
                if FFlagBuildExperienceAdvancedPreviewSpecs and a1.specName ~= a2.specName then
                    return false
                end

                local clientToolConfig = a1.clientToolConfig
                local clientToolConfig_2 = a2.clientToolConfig

                if clientToolConfig ~= nil and clientToolConfig_2 ~= nil then
                    if clientToolConfig.mode == clientToolConfig_2.mode
                        and #clientToolConfig.tools == #clientToolConfig_2.tools then
                        for i, j in clientToolConfig.tools do
                            if j ~= clientToolConfig_2.tools[i] then
                                return false
                            end
                        end

                        return true
                    end

                    return false
                end

                return clientToolConfig == clientToolConfig_2
            end

            return false
        end

        return a1 == a2
    end,
}