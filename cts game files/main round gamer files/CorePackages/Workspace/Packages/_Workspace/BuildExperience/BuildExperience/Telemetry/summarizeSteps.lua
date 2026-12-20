-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.summarizeSteps
-- Decompile time: 3.29 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
require(BuildExperience.Chat.chatTypes)

local function createEmptyStats() -- Line: 17
    return {count = 0, titleSources = {}, fallbackTools = {}}
end

local function addFallbackTool(a1, a2) -- Line: 21; types: a1: table, a2: string
    if a2 ~= "" and not table.find(a1, a2) then
        table.insert(a1, a2)
    end
end

return {
    summarizeSteps = function(a1) -- Line: 27; upvalues: createEmptyStats (val); types: a1: table
        local fallbackTools, titleSource, toolKey
        local v1 = createEmptyStats()
        v1.count = #a1

        for i, j in a1 do
            titleSource = j.titleSource
            v1.titleSources[titleSource] = (v1.titleSources[titleSource] or 0) + 1

            if j.titleSource == "fallback" and j.toolKey ~= nil then
                fallbackTools = v1.fallbackTools
                toolKey = j.toolKey

                if toolKey ~= "" and not table.find(fallbackTools, toolKey) then
                    table.insert(fallbackTools, toolKey)
                end
            end
        end

        return v1
    end,
    combineStats = function(a1) -- Line: 41; upvalues: createEmptyStats (val); types: a1: table
        local fallbackTools_2
        local v1 = createEmptyStats()
        local v2 = nil
        local v3 = nil

        for i, j in a1, v2, v3 do
            v1.count = v1.count + j.count

            for k, n in j.titleSources do
                v1.titleSources[k] = (v1.titleSources[k] or 0) + n
            end

            for m, i5 in j.fallbackTools do
                fallbackTools_2 = v1.fallbackTools

                if i5 ~= "" and not table.find(fallbackTools_2, i5) then
                    table.insert(fallbackTools_2, i5)
                end
            end
        end

        return v1
    end,
    joinFallbackTools = function(a1) -- Line: 58; types: a1: table
        local v1
        local v2 = table.clone(a1)

        table.sort(v2)

        local v3 = ""
        local v4 = nil
        local v5 = nil

        for i, j in v2, v4, v5 do
            if #(if v3 ~= "" then ("%*,%*"):format(v3, j) else j) > 200 then
                break
            end

            v3 = v1
        end

        return v3
    end,
}