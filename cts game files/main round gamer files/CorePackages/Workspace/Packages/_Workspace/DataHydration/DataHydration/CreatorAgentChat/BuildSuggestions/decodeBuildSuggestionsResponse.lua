-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.BuildSuggestions.decodeBuildSuggestionsResponse
-- Decompile time: 2.45 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local FFlagBuildFTUXChipInfiniteScroll = require(Parent.SharedFlags).FFlagBuildFTUXChipInfiniteScroll

return function(a1) -- Line: 18; upvalues: FFlagBuildFTUXChipInfiniteScroll (val)
    local options, v1
    local chips = if typeof(a1) ~= "table" then nil else a1.chips

    if typeof(if typeof(chips) ~= "table" then nil else chips.options) ~= "table" then
        error("build suggestions response is missing chips.options")
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = a1

    for i, j in options, v3, v4 do
        if typeof(j) == "table" and typeof(j.value) == "string" and j.value ~= "" then
            v1 = {value = j.value}
            v1.id = if typeof(j.id) ~= "string" then
                nil
            else
                if j.id == "" then nil else j.id

            table.insert(v2, v1)
        end
    end

    return {
        prompt = if typeof(v5.prompt) ~= "string" then nil else v5.prompt,
        seed = if not FFlagBuildFTUXChipInfiniteScroll then
            nil
        else
            if typeof(v5.seed) ~= "string" then nil else v5.seed,
        cursor = if not FFlagBuildFTUXChipInfiniteScroll then
            nil
        else
            if typeof(v5.cursor) ~= "string" then nil else v5.cursor,
        chips = v2,
    }
end