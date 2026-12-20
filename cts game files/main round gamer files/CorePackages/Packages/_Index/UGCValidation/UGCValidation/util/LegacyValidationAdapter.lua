-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.LegacyValidationAdapter
-- Decompile time: 8.56 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local ValidationManager = require(Parent.validationSystem.ValidationManager)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local u15 = {LegacyValidator = "LegacyValidator"}

local function fallbackLocalizationFunction(a1, a2)
    -- Line: 12
    -- upvalues: ErrorSourceStrings (val)
    -- types: a2: table?
    local v1, v2, v3
    local v4 = if not a2 then nil else a2[a1.key]

    if v4 == nil then
        v1 = a1.key:split(".")
        v4 = ErrorSourceStrings.Values[v1[#v1]]
    end

    if v4 == nil then
        return a1.key
    end

    v1 = {}
    local v5 = nil
    local v6 = #v4
    local v7 = a1

    for i = 1, v6 do
        v2 = string.sub(v4, i, i)

        if v2 == "{" then
            v5 = {}
        elseif v2 ~= "}" then
            if v5 == nil then
                table.insert(v1, v2)
            else
                table.insert(v5, v2)
            end
        elseif v5 ~= nil then
            v3 = table.concat(v5)

            if v7.params[v3] ~= nil then
                table.insert(v1, (tostring(v7.params[v3])))
            end

            v5 = nil
        end
    end

    return table.concat(v1)
end

function u15.getPrecomputedEditables(a1, a2) -- Line: 56
    local v1, v2
    local u45 = {{}, {}}
    local v3 = {a1, a2}
    local v4 = nil
    local v5 = nil

    for i, j in v3, v4, v5 do
        v1 = nil
        v2 = nil

        for k, n in j, v1, v2 do
            for m, i5 in n do
                pcall(function() -- Line: 65; upvalues: k (val), m (val), u45 (val), i (val), i5 (val)
                    local v1 = k[m]

                    if v1 ~= nil and v1 ~= "" then
                        local v2 = u45[i]
                        v2[v1] = i5.instance
                    end
                end)
            end
        end
    end

    return u45[1], u45[2]
end

local function fetchString(a1, a2, a3)
    -- Line: 78
    -- upvalues: u15 (val), fallbackLocalizationFunction (val)
    -- types: a1: function?, a3: table?
    if a2.key == u15.LegacyValidator then
        return a2.params.Message or ""
    end

    local v1 = nil
    local v2 = nil

    if a1 then
        local success, err = pcall(function() -- Line: 89; upvalues: a1 (val), a2 (val)
            return a1(a2)
        end)
        v1 = success
        v2 = err
    end

    if v1 and v2 ~= a2.key then
        return v2
    end

    return fallbackLocalizationFunction(a2, a3)
end

function u15.combineResultsIntoLegacy(a1, a2, a3, a4)
    -- Line: 102
    -- upvalues: fetchString (val), ErrorSourceStrings (val)
    -- types: a1: boolean, a2: table?, a4: function?
    local v1, v2
    local v3 = a2
    local v4 = a1 and a3.pass

    if next(a3.failureMap) ~= nil then
        if v3 == nil then
            v3 = {}
        end

        local failureMap = a3.failureMap
        local v5 = nil
        local v6 = nil
        v1, v2 = a3, a4

        for i, j in failureMap, v5, v6 do
            for k, n in j do
                table.insert(
                    v3,
                    (fetchString(
                        v2,
                        {key = n.failureStringKey, params = n.failureStringParams},
                        v1.relevantSourceStrings
                    ))
                )
            end
        end
    end

    if not v4 then
        if v3 == nil or #v3 == 0 then
            if v3 == nil then
                v3 = {}
            end

            table.insert(
                v3,
                (fetchString(
                    v2,
                    {
                        key = ErrorSourceStrings.Keys.InternalError,
                        params = {ValidationJobId = v1.validationJobId},
                    },
                    v1.relevantSourceStrings
                ))
            )
        end
    end

    return v4, v3
end

function u15.mergeLegacyIntoModern(a1, a2, a3) -- Line: 146; upvalues: u15 (val); types: a1: boolean, a2: table?
    a3.pass = a3.pass and a1

    if a2 and #a2 > 0 then
        local v1 = {}

        for i, j in a2 do
            if j ~= "" then
                table.insert(
                    v1,
                    {
                        instancePath = "",
                        failureStringKey = u15.LegacyValidator,
                        failureStringParams = {Message = j},
                    }
                )
            end
        end

        if #v1 > 0 then
            a3.failureMap[u15.LegacyValidator] = v1
            a3.numFailures = a3.numFailures + #v1
        end
    end
end

function u15.studioRFUAssetValidation(a1, a2, a3, a4)
    -- Line: 173
    -- upvalues: u15 (val), ValidationManager (val)
    -- types: a2: string, a3: boolean, a4: table?
    local studioPluginName = "Toolbox"
    local enforceShadowValidations = a1.bypassFlags and a1.bypassFlags.enforceShadowValidations
        or false

    if a1.bypassFlags and a1.bypassFlags.studioPluginName then
        studioPluginName = a1.bypassFlags.studioPluginName
    end

    local v1, v2 = u15.getPrecomputedEditables(
        a1.editableMeshes or {},
        a1.editableImages or {}
    )

    return u15.combineResultsIntoLegacy(
        a3,
        a4,
        ValidationManager.ValidateAsset(
            a1.instances,
            a1.assetTypeEnum,
            {
                source = studioPluginName,
                enforceR15FolderStructure = a1.requireAllFolders or false,
                enforceShadowValidations = enforceShadowValidations,
                telemetryBundleId = a2,
                preloadedEditableMeshes = v1,
                preloadedEditableImages = v2,
                backendConfigs = if not a1.restrictedUserIds then nil else {restrictedUserIds = a1.restrictedUserIds},
                iecConfigs = if not a1.token then nil else {token = a1.token, universeId = a1.universeId},
            }
        ),
        if a1.bypassFlags == nil then nil else a1.bypassFlags.localizationCallback
    )
end

function u15.studioRFUBundleValidation(a1, a2, a3, a4, a5, a6)
    -- Line: 222
    -- upvalues: u15 (val), ValidationManager (val)
    -- types: a4: string, a5: boolean, a6: table?
    local studioPluginName = "Toolbox"

    if a3.bypassFlags and a3.bypassFlags.studioPluginName then
        studioPluginName = a3.bypassFlags.studioPluginName
    end

    local enforceShadowValidations = a3.bypassFlags and a3.bypassFlags.enforceShadowValidations
        or false
    local v1, v2 = u15.getPrecomputedEditables(
        a3.editableMeshes or {},
        a3.editableImages or {}
    )
    local v3 = ValidationManager.ValidateFinalizedBundle(
        a1,
        a2,
        {
            source = studioPluginName,
            enforceR15FolderStructure = a3.requireAllFolders or false,
            enforceShadowValidations = enforceShadowValidations,
            telemetryBundleId = a4,
            preloadedEditableMeshes = v1,
            preloadedEditableImages = v2,
            backendConfigs = if not a3.restrictedUserIds then nil else {restrictedUserIds = a3.restrictedUserIds},
            iecConfigs = if not a3.token then nil else {token = a3.token, universeId = a3.universeId},
        }
    )

    assert(a3.bypassFlags)
    assert(a3.bypassFlags.localizationCallback)

    return u15.combineResultsIntoLegacy(a5, a6, v3, if a3.bypassFlags == nil then nil else a3.bypassFlags.localizationCallback)
end

return u15