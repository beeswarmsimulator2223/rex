-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Charts.Charts.ChartsPage.buildChartsPageRequest
-- Decompile time: 2.98 ms

local Charts = script:FindFirstAncestor("Charts")
local Parent = Charts.Parent
local AddSystemInfoToArgs = require(Parent.DiscoveryUtils).AddSystemInfoToArgs
local buildSduiCollectionInfo = (require(Parent.SduiSharedUtilities)).buildSduiCollectionInfo
local SharedFlags = require(Parent.SharedFlags)
local FFlagSduiChartsRequestPlaceholders = SharedFlags.FFlagSduiChartsRequestPlaceholders
local FFlagSduiPreferredTextSizeLineBudgets = SharedFlags.FFlagSduiPreferredTextSizeLineBudgets
local FFlagSduiChartsAudienceFilter = require(Charts.Flags.FFlagSduiChartsAudienceFilter)
local u26 = UDim.new(1, 72)

return function(a1, a2)
    -- Line: 36
    -- upvalues: AddSystemInfoToArgs (val), FFlagSduiChartsAudienceFilter (val)
    -- upvalues: FFlagSduiChartsRequestPlaceholders (val), buildSduiCollectionInfo (val), u26 (val)
    -- upvalues: FFlagSduiPreferredTextSizeLineBudgets (val)
    -- types: a2: table?
    local v1 = {}
    local v2 = {}

    AddSystemInfoToArgs(
        v2,
        {"maxMemory"}
    )

    if v2.maxMemory and v2.maxMemory ~= "" then
        v1.max_memory = v2.maxMemory
    end

    if a2 then
        if a2.feedPageToken and a2.feedPageToken ~= "" then
            v1.feed_page_token = a2.feedPageToken
        end

        if a2.sessionId and a2.sessionId ~= "" then
            v1.session_id = a2.sessionId
        end

        if a2.entryPaginationKey and a2.entryPaginationKey ~= "" then
            v1.entry_pagination_key = a2.entryPaginationKey
        end

        if a2.entryPageToken and a2.entryPageToken ~= "" then
            v1.entry_page_token = a2.entryPageToken
        end

        if a2.pageType and a2.pageType ~= "" then
            v1.page_type = a2.pageType
        end

        local filterSelections = a2.filterSelections

        if filterSelections then
            if filterSelections.device and filterSelections.device ~= "" then
                v1.device = filterSelections.device
            end

            if filterSelections.country and filterSelections.country ~= "" then
                v1.country = filterSelections.country
            end

            if filterSelections.ageGroup and filterSelections.ageGroup ~= "" then
                v1.age_group = filterSelections.ageGroup
            end

            if FFlagSduiChartsAudienceFilter
                and filterSelections.audience
                and filterSelections.audience ~= "" then
                v1.audience = filterSelections.audience
            end
        end

        if FFlagSduiChartsRequestPlaceholders and a2.includePlaceholders then
            v1.include_placeholders = true
        end

        if a2.hydrationStreamEnabled ~= nil then
            v1.hydration_stream_enabled = a2.hydrationStreamEnabled
        end

        if a2.cachedRobloxComponentToTemplateId then
            v1.cached_roblox_component_to_template_id = a2.cachedRobloxComponentToTemplateId
        end

        if a2.clientCapabilities then
            v1.client_capabilities = a2.clientCapabilities
        end

        if a2.hydrationStreamEnabled then
            local v3 = buildSduiCollectionInfo("Small", u26, if not FFlagSduiPreferredTextSizeLineBudgets then nil else 3)
            v1.collection_layout = a1.CollectionLayoutInfo.new({items_per_row = v3.items_per_row, rows_above_fold = v3.rows_above_fold})
        end
    end

    return a1.GetChartsPageRequest.new(v1)
end