-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.buildHomePageRequest
-- Decompile time: 2.69 ms

local Home = script:FindFirstAncestor("Home")
local HttpService = game:GetService("HttpService")
local buildHomePromptClientAttributes = require(Home.buildHomePromptClientAttributes)
local buildHomeSystemContextFeatures = require(Home.buildHomeSystemContextFeatures)
local FFlagLuaAppSduiHomePromptClientAttributes = require(Home.Flags.FFlagLuaAppSduiHomePromptClientAttributes)
local u21 = if not FFlagLuaAppSduiHomePromptClientAttributes then nil else "prompt_client_attributes"

local function buildContextualFeatures(a1)
    -- Line: 35
    -- upvalues: buildHomeSystemContextFeatures (val), FFlagLuaAppSduiHomePromptClientAttributes (val)
    -- upvalues: buildHomePromptClientAttributes (val), HttpService (val), u21 (val)
    -- types: a1: table
    local v1 = buildHomeSystemContextFeatures()

    if FFlagLuaAppSduiHomePromptClientAttributes then
        local v2 = buildHomePromptClientAttributes()

        if next(v2) ~= nil then
            local success, err = pcall(HttpService.JSONEncode, HttpService, v2)

            if success and typeof(err) == "string" then
                v1[u21] = err
            end
        end
    end

    if typeof(a1.contextualFeatures) == "table" then
        for i, j in a1.contextualFeatures do
            if typeof(i) == "string" and j ~= nil then
                v1[i] = (tostring(j))
            end
        end
    end

    if a1.requestIntent and a1.requestIntent ~= "" then
        v1.request_intent = a1.requestIntent
    end

    if next(v1) ~= nil then
        return v1
    end

    return nil
end

return function(a1, a2) -- Line: 66; upvalues: buildContextualFeatures (val); types: a2: table?
    local v1 = {}

    if a2 then
        if a2.sessionId and a2.sessionId ~= "" then
            v1.session_id = a2.sessionId
        end

        v1.topic_ids = a2.topicIds
        v1.contextual_features = buildContextualFeatures(a2)

        if a2.cachedRobloxComponentToTemplateId then
            v1.cached_roblox_component_to_template_id = a2.cachedRobloxComponentToTemplateId
        end

        if a2.clientCapabilities then
            v1.client_capabilities = a2.clientCapabilities
        end

        if a2.collectionLayout then
            v1.collection_layout = a1.HomeCollectionLayoutInfo.new({
                items_per_row = a2.collectionLayout.items_per_row,
                rows_above_fold = a2.collectionLayout.rows_above_fold,
            })
        end
    end

    return a1.HomePageRequest.new(v1)
end