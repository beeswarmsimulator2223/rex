-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.BuildGameCards.decodeBuildGameCardsResponse
-- Decompile time: 2.99 ms

local function decodeChips(a1) -- Line: 17
    local v1 = {}

    if typeof(a1) ~= "table" then
        return v1
    end

    for i, j in a1 do
        if typeof(j) == "string" and j ~= "" then
            table.insert(v1, j)
        end
    end

    return v1
end

local function decodeCard(a1) -- Line: 30; upvalues: decodeChips (val)
    if typeof(a1) ~= "table" then
        return nil
    end

    local template = a1.template
    local variant = a1.variant
    local prompt = a1.prompt
    local videoAssetId = a1.videoAssetId

    if typeof(template) == "string"
        and template ~= ""
        and typeof(variant) == "string"
        and variant ~= ""
        and typeof(prompt) == "string" then
        if videoAssetId ~= nil and typeof(videoAssetId) ~= "number" then
            return nil
        end

        return {
            template = template,
            variant = variant,
            prompt = prompt,
            chipsUsedForGeneration = decodeChips(a1.chipsUsedForGeneration),
            videoAssetId = videoAssetId,
        }
    end

    return nil
end

return function(a1) -- Line: 58; upvalues: decodeCard (val)
    local v1

    if typeof(a1) ~= "table" then
        error("build game cards response is not an object")
    end

    local gameCards = a1.gameCards

    if typeof(gameCards) ~= "table" then
        error("build game cards response is missing gameCards")
    end

    local seed = a1.seed

    if typeof(seed) ~= "string" or seed == "" then
        error("build game cards response is missing seed")
    end

    local v2 = {}

    for i, j in gameCards do
        v1 = decodeCard(j)

        if v1 ~= nil then
            table.insert(v2, v1)
        end
    end

    return {
        gameCards = v2,
        seed = seed,
        cursor = if typeof(a1.cursor) ~= "string" then
            nil
        else
            if a1.cursor == "" then nil else a1.cursor,
    }
end