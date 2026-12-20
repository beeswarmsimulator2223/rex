-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Charts.Charts.ChartsSortDetailPage.buildChartsSortDetailRequest
-- Decompile time: 2.10 ms

local Charts = script:FindFirstAncestor("Charts")
local Parent = Charts.Parent
local AddSystemInfoToArgs = require(Parent.DiscoveryUtils).AddSystemInfoToArgs
local FFlagSduiChartsAudienceFilter = require(Charts.Flags.FFlagSduiChartsAudienceFilter)

return function(a1, a2)
    -- Line: 22
    -- upvalues: AddSystemInfoToArgs (val), FFlagSduiChartsAudienceFilter (val)
    -- types: a2: table
    local v1 = {sort_id = a2.sortId}
    local v2 = {}

    AddSystemInfoToArgs(
        v2,
        {"maxMemory"}
    )

    if v2.maxMemory and v2.maxMemory ~= "" then
        v1.max_memory = v2.maxMemory
    end

    if a2.contentPageToken and a2.contentPageToken ~= "" then
        v1.content_page_token = a2.contentPageToken
    end

    if a2.sessionId and a2.sessionId ~= "" then
        v1.session_id = a2.sessionId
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

        if filterSelections.selectedGenre and filterSelections.selectedGenre ~= "" then
            v1.selected_genre = filterSelections.selectedGenre
        end

        if FFlagSduiChartsAudienceFilter
            and filterSelections.audience
            and filterSelections.audience ~= "" then
            v1.audience = filterSelections.audience
        end
    end

    if a2.cachedRobloxComponentToTemplateId then
        v1.cached_roblox_component_to_template_id = a2.cachedRobloxComponentToTemplateId
    end

    if a2.clientCapabilities then
        v1.client_capabilities = a2.clientCapabilities
    end

    return a1.GetChartsSortDetailRequest.new(v1)
end