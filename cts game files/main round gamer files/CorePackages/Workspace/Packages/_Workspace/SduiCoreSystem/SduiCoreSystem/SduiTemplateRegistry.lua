-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.SduiTemplateRegistry
-- Decompile time: 18.43 ms

local deepJoin
local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local Cryo = require(Parent.Cryo)
local tutils = require(Parent.tutils)

require(SduiCoreSystem.SduiBuilderTypes)

local SduiConfigTypes = require(SduiCoreSystem.SduiConfigTypes)
local SduiErrors = require(SduiCoreSystem.SduiErrors)
local validateInterface = require(SduiCoreSystem.validateInterface)
local SduiTemplateInterface = SduiConfigTypes.SduiTemplateInterface
local u25 = {}

local function deepJoinArrays(a1, a2) -- Line: 26; upvalues: tutils (val)
    local v1 = a2 or {}

    for i, j in (tutils.deepCopy(a1)) do
        table.insert(v1, j)
    end

    return v1
end

function deepJoin(a1, a2) -- Line: 36; upvalues: u25 (val), tutils (val), deepJoin (val)
    if not a1 then
        return a2
    end

    local v1 = tutils.deepCopy(a1)

    for i, j in a2 or u25 do
        if typeof(j) ~= "table" then
            v1[i] = j
        else
            v1[i] = (deepJoin(v1[i], j))
        end
    end

    return v1
end

local u28 = {}
u28.__index = u28

function u28.new(a1) -- Line: 60; upvalues: u28 (val); types: a1: table?
    local v1 = {_registeredTemplates = a1 or {}}
    setmetatable(v1, u28)

    return v1
end

function u28.getTemplate(a1, a2) -- Line: 69; types: a2: string
    return a1._registeredTemplates[a2]
end

function u28.shouldResolveTemplate(a1, a2) -- Line: 73
    local v1 = false

    if a2.templateKey ~= nil then
        v1 = a2.templateKey ~= "NONE"
    end

    return v1
end

function u28.resolveTemplateForConfig(a1, a2, a3, a4)
    -- Line: 80
    -- upvalues: SduiErrors (val), validateInterface (val), SduiTemplateInterface (val), u28 (val), Cryo (val)
    -- upvalues: u25 (val), deepJoin (val), tutils (val)
    -- types: a4: table?
    local templateKey = a2.templateKey

    if templateKey and templateKey ~= "NONE" then
        local children, conditionalProps, err, success, v1
        assert(templateKey, "templateKey must exist")

        local v2 = a4 or {}
        assert(v2, "seen exists")

        if v2[a2] then
            a3.dependencies.logger.reportError(
                SduiErrors.SduiErrorType.DetectedCycleInTemplates,
                {
                    componentType = a2.componentType,
                    value = templateKey,
                    message = ("Found cycle in template with key %*"):format(templateKey),
                },
                a3.appPage
            )

            a2.templateKey = "NONE"

            return false
        end

        v2[a2] = true
        local u41 = a1._registeredTemplates[templateKey]

        if u41 == nil then
            a3.dependencies.logger.reportError(
                SduiErrors.SduiErrorType.FailedToFindTemplate,
                {
                    componentType = a2.componentType,
                    value = templateKey,
                    message = ("Failed to find template for key %*"):format(templateKey),
                },
                a3.appPage
            )

            a2.templateKey = "NONE"

            return false
        end

        assert(u41, "template exists")

        local v3, v4 = validateInterface(u41, SduiTemplateInterface, false)

        if not v3 then
            local reportError_3 = a3.dependencies.logger.reportError
            local InvalidComponentConfig = SduiErrors.SduiErrorType.InvalidComponentConfig
            local v5 = {message = ("Invalid Template for templateKey %*. err: %*"):format(templateKey, v4)}
            local componentType = a2.componentType or u41.componentType
            v5.componentType = componentType
            v5.name = templateKey

            reportError_3(InvalidComponentConfig, v5, a3.appPage)
        end

        u28.resolveTemplateForConfig(a1, u41, a3, v2)

        a2.templateKey = "NONE"

        if not a2.componentType then
            a2.componentType = u41.componentType

            if u41.analyticsData then
                a2.analyticsData = Cryo.Dictionary.join(u41.analyticsData, a2.analyticsData or u25)
            end

            if u41.props then
                success, err = pcall(function() -- Line: 158; upvalues: deepJoin (upval), u41 (val), a2 (val)
                    return (deepJoin(u41.props, a2.props))
                end)

                if success then
                    a2.props = err
                else
                    a3.dependencies.logger.reportError(
                        SduiErrors.SduiErrorType.FailedToJoinTemplateProps,
                        {
                            componentType = a2.componentType,
                            value = templateKey,
                            message = err,
                        },
                        a3.appPage
                    )
                end
            end

            if u41.children then
                children = u41.children
                v1 = a2.children or {}

                for m, i5 in (tutils.deepCopy(children)) do
                    table.insert(v1, i5)
                end

                a2.children = v1
            end

            if u41.conditionalProps then
                conditionalProps = u41.conditionalProps
                v1 = a2.conditionalProps or {}

                for i6, i7 in (tutils.deepCopy(conditionalProps)) do
                    table.insert(v1, i7)
                end

                a2.conditionalProps = v1
            end

            return true
        end

        if a2.componentType
            and u41.componentType
            and a2.componentType ~= u41.componentType then
            a3.dependencies.logger.reportError(
                SduiErrors.SduiErrorType.ComponentTypeMismatchWithTemplate,
                {
                    componentType = a2.componentType,
                    value = templateKey,
                    message = ("Mismatch in componentType for template %*. Component %* and template %*"):format(templateKey, a2.componentType, u41.componentType),
                },
                a3.appPage
            )
            return false
        end

        if u41.analyticsData then
            a2.analyticsData = Cryo.Dictionary.join(u41.analyticsData, a2.analyticsData or u25)
        end

        if u41.props then
            success, err = pcall(function() -- Line: 158; upvalues: deepJoin (upval), u41 (val), a2 (val)
                return (deepJoin(u41.props, a2.props))
            end)

            if success then
                a2.props = err
            else
                a3.dependencies.logger.reportError(
                    SduiErrors.SduiErrorType.FailedToJoinTemplateProps,
                    {componentType = a2.componentType, value = templateKey, message = err},
                    a3.appPage
                )
            end
        end

        if u41.children then
            children = u41.children
            v1 = a2.children or {}

            for i, j in (tutils.deepCopy(children)) do
                table.insert(v1, j)
            end

            a2.children = v1
        end

        if u41.conditionalProps then
            conditionalProps = u41.conditionalProps
            v1 = a2.conditionalProps or {}

            for k, n in (tutils.deepCopy(conditionalProps)) do
                table.insert(v1, n)
            end

            a2.conditionalProps = v1
        end

        return true
    end

    return true
end

return u28