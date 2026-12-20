-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiTemplateApi
-- Decompile time: 13.07 ms

local v1
local LocalizationService = game:GetService("LocalizationService")
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local SduiApiStorePostConfig = require(SduiSharedUtilities.SduiApiStorePostConfig)

require(SduiSharedUtilities.SduiIntegrationTypes)

local SduiSurfaceToDisplayLocation = require(SduiSharedUtilities.SduiSurfaceToDisplayLocation)
local getSduiTemplateStore = require(SduiSharedUtilities.getSduiTemplateStore)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local ServiceContractsProto = require(Parent.ServiceContractsProto)
local UrlBuilder = require(Parent.UrlBuilder)
local SduiCapabilities = SduiCoreSystem.SduiCapabilities
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiLogger = SduiCoreSystem.SduiLogger
local DisplayLocation = ServiceContractsProto.apppageplatform.shared.display_location.DisplayLocation
local template_api_messages = ServiceContractsProto.apppageplatform.templates.template_api_messages

local function getTemplatesUrl() -- Line: 44; upvalues: UrlBuilder (val)
    return (("%*/landing-page-api/v1/templates"):format(UrlBuilder.UrlBase.APIS))
end

local function resolveSurfaceKey(a1, a2)
    -- Line: 48
    -- upvalues: SduiSurfaceToDisplayLocation (val), SduiLogger (val), SduiErrors (val), DisplayLocation (val)
    -- types: a1: string, a2: table
    local v1 = SduiSurfaceToDisplayLocation[a1]

    if v1 == nil then
        SduiLogger.reportError(
            SduiErrors.SduiErrorType.CodeError,
            {name = a1, message = ("Unmapped SDUI surfaceKey %*"):format(a1)},
            a1
        )
        return
    end

    local success, err = pcall(DisplayLocation.toNumber, v1)

    if success and type(err) == "number" then
        if not a2.uniqueDisplayLocationNumbers[err] then
            a2.uniqueDisplayLocationNumbers[err] = true
            table.insert(a2.displayLocationNumbers, err)
        end

        local v2 = a2.surfaceKeysByDisplayLocation[v1]

        if v2 == nil then
            a2.surfaceKeysByDisplayLocation[v1] = {}
        end

        if not table.find(v2, a1) then
            table.insert(v2, a1)
        end

        return
    end

    SduiLogger.reportError(
        SduiErrors.SduiErrorType.CodeError,
        {name = a1, message = ("Invalid DisplayLocation %* for surfaceKey %*"):format(v1, a1)},
        a1
    )
end

local function resolveSurfaceKeys(a1)
    -- Line: 86
    -- upvalues: resolveSurfaceKey (val), SduiLogger (val), SduiErrors (val)
    -- types: a1: table
    local v1 = {displayLocationNumbers = {}, uniqueDisplayLocationNumbers = {}, surfaceKeysByDisplayLocation = {}}

    for i, j in a1 do
        resolveSurfaceKey(j, v1)
    end

    if #v1.displayLocationNumbers ~= 0 then
        table.sort(v1.displayLocationNumbers)
        return v1
    end

    if #a1 == 0 then
        SduiLogger.reportError(
            SduiErrors.SduiErrorType.CodeError,
            {name = "SduiTemplateApi", message = "At least one surfaceKey is required"},
            "Unknown"
        )
    end

    return nil
end

local function getDisplayLocationValues(a1) -- Line: 110; types: a1: table
    local v1 = table.create(#a1)

    for i, j in a1 do
        table.insert(v1, (tostring(j)))
    end

    return v1
end

local function buildCachedComponentMappings(a1, a2)
    -- Line: 118
    -- upvalues: getSduiTemplateStore (val), DisplayLocation (val), template_api_messages (val)
    -- types: a1: table, a2: table
    local v1, v2, v3, v4
    local v5 = {}
    local v6 = getSduiTemplateStore()
    local v7 = nil
    local v8 = nil

    for i, j in a1, v7, v8 do
        v1 = {}
        v2 = a2[(DisplayLocation.fromNumber(j))] or {}
        v3 = nil
        v4 = nil

        for k, n in v2, v3, v4 do
            for m, i5 in v6.getCachedRobloxComponentToTemplateId(n) do
                v1[m] = i5
            end
        end

        if next(v1) then
            table.insert(
                v5,
                (template_api_messages.DisplayLocationTemplateMapping.new({display_location = j, roblox_component_to_template_id = v1}))
            )
        end
    end

    return v5
end

local function buildPostConfigWithRuntimeSupport(a1, a2, a3)
    -- Line: 146
    -- upvalues: template_api_messages (val), buildCachedComponentMappings (val), SduiApiStorePostConfig (val)
    -- types: a1: table, a2: string
    return {
        contentType = SduiApiStorePostConfig.SduiApiStorePostConfigContentType.Proto,
        protoMessage = template_api_messages.GetTemplatesRequest,
        body = template_api_messages.GetTemplatesRequest.new({
            display_locations = a1.displayLocationNumbers,
            client_capabilities = a3,
            cached_component_mappings = buildCachedComponentMappings(a1.displayLocationNumbers, a1.surfaceKeysByDisplayLocation),
            locale = a2,
        }),
    }
end

local function getDisplayLocationName(a1) -- Line: 190; upvalues: DisplayLocation (val)
    if type(a1) ~= "number" then
        return a1
    end

    local success, err = pcall(DisplayLocation.fromNumber, a1)

    if success then
        return err
    end

    return nil
end

local function extractTemplates(a1) -- Line: 199
    local v1 = {}

    if a1.templates then
        for i, j in a1.templates do
            if j.template then
                v1[i] = j.template
            end
        end
    end

    return v1
end

return {
    createRequest = function(a1)
        -- Line: 169
        -- upvalues: resolveSurfaceKeys (val), LocalizationService (val), SduiCapabilities (val), UrlBuilder (val)
        -- upvalues: buildPostConfigWithRuntimeSupport (val), template_api_messages (val)
        -- types: a1: table
        local v1 = resolveSurfaceKeys(a1.surfaceKeys)

        if v1 == nil then
            return nil
        end

        local locale = a1.locale or LocalizationService.RobloxLocaleId
        local v2 = table.clone(SduiCapabilities.getEnabledCapabilities())

        table.sort(v2)

        local v3 = SduiCapabilities.buildClientCapabilities()
        local v4 = {url = ("%*/landing-page-api/v1/templates"):format(UrlBuilder.UrlBase.APIS)}
        local concat = table.concat
        local displayLocationNumbers = v1.displayLocationNumbers
        local v5 = table.create(#displayLocationNumbers)

        for i, j in displayLocationNumbers do
            table.insert(v5, (tostring(j)))
        end

        v4.cacheKey = ("sdui-template-api:%*:%*:%*"):format(concat(v5, ","), locale, (table.concat(v2, ",")))
        v4.postConfig = buildPostConfigWithRuntimeSupport(v1, locale, v3)
        v4.responseProto = template_api_messages.GetTemplatesResponse
        v4.surfaceKeysByDisplayLocation = v1.surfaceKeysByDisplayLocation

        return v4
    end,
    parseResponseForSurface = function(a1, a2)
        -- Line: 211
        -- upvalues: SduiSurfaceToDisplayLocation (val), extractTemplates (val), DisplayLocation (val)
        -- upvalues: getSduiTemplateStore (val)
        -- types: a2: string
        local v1, v2
        local v3 = SduiSurfaceToDisplayLocation[a2]
        local v4 = extractTemplates(a1)
        local roblox_component_to_template_id = {}

        if a1.component_mappings then
            local display_location, err, success, v5
            v2 = nil
            local v6 = nil

            for i, j in a1.component_mappings, v2, v6 do
                display_location = j.display_location

                if type(display_location) ~= "number" then
                    v5 = display_location
                else
                    success, err = pcall(DisplayLocation.fromNumber, display_location)
                    v5 = if not success then nil else err
                end

                if v5 == v3 then
                    roblox_component_to_template_id = j.roblox_component_to_template_id
                    break
                end
            end
        end

        local v7 = {}
        v2 = getSduiTemplateStore()
        local v8 = nil
        local v9 = nil

        for k, n in roblox_component_to_template_id, v8, v9 do
            v1 = v4[n] or v2.getTemplate(n)

            if v1 then
                v7[k] = v1
            end
        end

        return v4, v7, roblox_component_to_template_id
    end,
    storeResponse = function(a1, a2)
        -- Line: 240
        -- upvalues: getSduiTemplateStore (val), extractTemplates (val), DisplayLocation (val), SduiLogger (val)
        -- upvalues: SduiErrors (val)
        -- types: a2: table
        local v1 = getSduiTemplateStore()
        v1.addTemplates((extractTemplates(a1)))

        if a1.component_mappings then
            local display_location, err, success, v2, v3, v4, v5
            local v6 = nil
            local v7 = nil

            for i, j in a1.component_mappings, v6, v7 do
                display_location = j.display_location

                if type(display_location) ~= "number" then
                    v4 = display_location
                else
                    success, err = pcall(DisplayLocation.fromNumber, display_location)
                    v4 = if not success then nil else err
                end

                if v4 ~= nil then
                    v5 = v8.surfaceKeysByDisplayLocation[v4]

                    if v5 then
                        for k, n in v5 do
                            v1.recordSurfaceTemplates(n, j.roblox_component_to_template_id)
                        end
                    end
                else
                    _, v2 = next(v8.surfaceKeysByDisplayLocation)
                    v3 = if not v2 then "Unknown" else v2[1]

                    SduiLogger.reportError(
                        SduiErrors.SduiErrorType.FailedToMapRobloxComponentToTemplate,
                        {
                            name = tostring(j.display_location),
                            message = ("Unknown DisplayLocation %*"):format(j.display_location),
                        },
                        v3
                    )
                end
            end
        end

        v1.addLocalizedLiterals(
            a1.localized_literals or {}
        )

        return a1
    end,
}