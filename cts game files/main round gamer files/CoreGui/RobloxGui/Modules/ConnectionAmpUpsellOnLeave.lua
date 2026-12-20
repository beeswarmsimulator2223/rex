-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ConnectionAmpUpsellOnLeave
-- Decompile time: 10.50 ms

local u66, u81
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local TelemetryService = game:GetService("TelemetryService")
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FStringLuaAppPlayButtonAgeCheckAmpFeatureName = SharedFlags.FStringLuaAppPlayButtonAgeCheckAmpFeatureName
local FStringLuaAppPlayButtonAgeCheckAmpNameSpace = SharedFlags.FStringLuaAppPlayButtonAgeCheckAmpNameSpace
local FFlagConnectionUpsellAnalytics = SharedFlags.FFlagConnectionUpsellAnalytics
local FFlagPioneerLeaveOnInExpFaeDownAge = SharedFlags.FFlagPioneerLeaveOnInExpFaeDownAge
local Url = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Url
local maybeLeavePioneerOnFaeDownAge = require(CorePackages.Workspace.Packages.PioneerUtils.maybeLeavePioneerOnFaeDownAge)
local u46 = nil
local u47 = nil

pcall(function() -- Line: 35; upvalues: u46 (ref), u47 (ref)
    u46 = Enum.ConnectionError.PlacelaunchAgeVerificationRequired
    u47 = Enum.ConnectionError.PlacelaunchParentalApprovalRequired
end)

local function logTelemetry(a1, a2) -- Line: 40; upvalues: TelemetryService (val)
    TelemetryService:LogCounter(
        a1,
        {customFields = {selectedItem = a2}},
        1
    )
end

local function fetchUniverseIdFromPlaceIdYielding(a1)
    -- Line: 47
    -- upvalues: Url (val), HttpRbxApiService (val), HttpService (val)
    -- types: a1: number
    local success, err = pcall(HttpRbxApiService.GetAsyncFullUrl, HttpRbxApiService, (string.format("%suniverses/v1/places/%d/universe", Url.APIS_URL, a1)))

    if success and type(err) == "string" then
        local success_2, err_2 = pcall(HttpService.JSONDecode, HttpService, err)

        if success_2 and type(err_2) == "table" then
            local universeId = err_2.universeId

            if type(universeId) == "number" and not (universeId <= 0) then
                return universeId
            end

            return nil
        end

        return nil
    end

    return nil
end

if not FFlagConnectionUpsellAnalytics then
    u66 = nil
else
    u66 = {
        eventName = "unlockPlayIntent",
        description = "Fired when a user clicks Continue on an AMP age check / parental approval upsell from a game-join flow.",
        backends = {"EventIngest"},
    }
    u66.throttlingPercentage = game:DefineFastInt("ConnectionAmpUnlockPlayIntentThrottleHundredthsPercent", 10000)
    u66.lastUpdated = {2026, 5, 11}
end

if not FFlagConnectionUpsellAnalytics then
    u81 = nil
else
    u81 = {
        eventName = "gameJoinUpsellImpression",
        description = "Fired when an AMP age check / parental approval upsell is shown during a game-join flow.",
        backends = {"EventIngest"},
    }
    u81.throttlingPercentage = game:DefineFastInt("ConnectionAmpGameJoinUpsellImpressionThrottleHundredthsPercent", 10000)
    u81.lastUpdated = {2026, 5, 11}
end

local u86 = if not FFlagConnectionUpsellAnalytics then
    nil
else
    {
        Enum.TelemetryStandardizedField.AddSessionInfo,
        Enum.TelemetryStandardizedField.AddOsInfo,
    }
local u89 = if not FFlagConnectionUpsellAnalytics then
    nil
else
    {
        upsellName = "AgeCheckRequired",
        playabilityStatus = "ContextualPlayabilityAgeCheckRequired",
        missingPlaceIdItem = "AmpAgeCheckMissingPlaceId",
        universeIdLookupFailedItem = "AgeCheckImpressionUniverseIdLookupFailed",
    }
local u92 = if not FFlagConnectionUpsellAnalytics then
    nil
else
    {
        upsellName = "ParentApprovalRequired",
        playabilityStatus = "ContextualPlayabilityRequireParentApproval",
        missingPlaceIdItem = "AmpParentApprovalMissingPlaceId",
        universeIdLookupFailedItem = "ParentApprovalImpressionUniverseIdLookupFailed",
    }
local u95 = if not FFlagConnectionUpsellAnalytics then nil else {}
local u108 = if not FFlagConnectionUpsellAnalytics then
    nil
else
    function(a1, a2, a3, a4)
        -- Line: 123
        -- upvalues: TelemetryService (val), u86 (val)
        -- types: a1: table, a2: string, a4: string
        TelemetryService:LogEvent(
            a3,
            {
                eventContext = a2,
                standardizedFields = u86,
                customFields = {
                    universeId = a4,
                    upsellName = a1.upsellName,
                    playabilityStatus = a1.playabilityStatus,
                },
            }
        )
    end
local u121 = if not FFlagConnectionUpsellAnalytics then
    nil
else
    function(a1, a2, a3)
        -- Line: 142
        -- upvalues: u95 (val), u108 (val), u66 (val)
        -- types: a1: table, a2: number, a3: string
        local v1 = not (a3 == "") and a3 or u95[a2] or ""

        if a3 and a3 ~= "" then
            u95[a2] = a3
        end

        u108(a1, "GameJoin", u66, v1)
    end
local u149 = if not FFlagConnectionUpsellAnalytics then
    nil
else
    function(a1, a2, a3)
        -- Line: 153
        -- upvalues: logTelemetry (val), u95 (val), u108 (val), u81 (val), fetchUniverseIdFromPlaceIdYielding (val)
        -- types: a2: table, a3: number
        if a3 and a3 ~= 0 then
            local v1 = u95[a3]

            if v1 then
                u108(a2, a2.upsellName, u81, v1)
                return
            end

            task.spawn(function()
                -- Line: 163
                -- upvalues: fetchUniverseIdFromPlaceIdYielding (upval), a3 (val), u95 (upval), logTelemetry (upval)
                -- upvalues: a1 (val), a2 (val), u108 (upval), u81 (upval)
                local v1 = fetchUniverseIdFromPlaceIdYielding(a3)
                local v2 = if not v1 then "" else tostring(v1)

                if not v1 then
                    logTelemetry(a1, a2.universeIdLookupFailedItem)
                else
                    u95[a3] = v2
                end

                u108(a2, a2.upsellName, u81, v2)
            end)

            return
        end

        logTelemetry(a1, a2.missingPlaceIdItem)
    end
local v1 = if not FFlagConnectionUpsellAnalytics then
    nil
else
    function(a1, a2) -- Line: 177; upvalues: u149 (val), u89 (val); types: a2: number
        u149(a1, u89, a2)
    end
local v2 = if not FFlagConnectionUpsellAnalytics then
    nil
else
    function(a1, a2) -- Line: 183; upvalues: u149 (val), u92 (val); types: a2: number
        u149(a1, u92, a2)
    end

local function loadAmpUpsell() -- Line: 189; upvalues: CorePackages (val)
    local success, err = pcall(require, CorePackages.Workspace.Packages.AmpUpsell)

    if success then
        return err
    end

    return nil
end

local function loadCoreScriptsApolloClient() -- Line: 196; upvalues: CoreGui (val)
    local success, err = pcall(require, CoreGui.RobloxGui.Modules.ApolloClient)

    if success then
        return err
    end

    return nil
end

local function openWizardThenReconnect(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 201
    -- upvalues: logTelemetry (val), CorePackages (val), CoreGui (val), FFlagPioneerLeaveOnInExpFaeDownAge (val)
    -- upvalues: maybeLeavePioneerOnFaeDownAge (val)
    logTelemetry(a1, a9)

    local success, err = pcall(require, CorePackages.Workspace.Packages.AmpUpsell)
    local u22 = if not success then nil else err

    if not u22 then
        logTelemetry(a1, "AmpWizardLoadFailed")
        return
    end

    local success_2, err_2 = pcall(require, CoreGui.RobloxGui.Modules.ApolloClient)
    local u38 = if not success_2 then nil else err_2

    if not u38 then
        logTelemetry(a1, "AmpWizardApolloLoadFailed")
        return
    end

    if not pcall(function()
        -- Line: 227
        -- upvalues: u22 (val), a4 (val), logTelemetry (upval), a1 (val), FFlagPioneerLeaveOnInExpFaeDownAge (upval)
        -- upvalues: a2 (val), maybeLeavePioneerOnFaeDownAge (upval), a7 (val), a6 (val), a8 (val), a5 (val), u38 (val)
        -- upvalues: a3 (val)
        u22.InExpAmpWizardController.OpenAmpWizardContainerInExp(
            a4,
            function(a1_2, a2_2)
                -- Line: 230
                -- upvalues: u22 (upval), logTelemetry (upval), a1 (upval), FFlagPioneerLeaveOnInExpFaeDownAge (upval)
                -- upvalues: a2 (upval), maybeLeavePioneerOnFaeDownAge (upval)
                local u7

                if a1_2 == u22.AmpEnums.AccessResponseEnum.Granted then
                    u7 = true
                else
                    u7 = false
                end

                if not u7 then
                    logTelemetry(a1, "AmpWizardNotGranted")
                else
                    logTelemetry(a1, "AmpWizardGrantedReconnect")

                    if not FFlagPioneerLeaveOnInExpFaeDownAge then
                        a2()
                    end
                end

                if FFlagPioneerLeaveOnInExpFaeDownAge then
                    local AmpEnums = u22.AmpEnums
                    local v1 = false

                    if a2_2 ~= nil then
                        if a2_2[AmpEnums.ActionTypeEnum.AgeEstimation]
                            == AmpEnums.ActionStatusEnum.Success then
                            v1 = true
                        else
                            v1 = false
                        end
                    end

                    maybeLeavePioneerOnFaeDownAge(
                        v1,
                        function() -- Line: 245; upvalues: u7 (val), a2 (upval)
                            if u7 then
                                a2()
                            end
                        end
                    )
                end
            end,
            a7,
            a6,
            a8,
            a5,
            u38,
            a3,
            true
        )
    end) then
        logTelemetry(a1, "AmpWizardOpenError")
    end
end

return {
    PrimaryButtonText = "Continue",
    PrimaryButtonLocalizationKey = "InGame.ConnectionError.Action.Continue",
    AgeVerificationRequiredEnum = u46,
    ParentalApprovalRequiredEnum = u47,
    createAgeCheckCallback = function(a1, a2, a3)
        -- Line: 267
        -- upvalues: FFlagConnectionUpsellAnalytics (val), u121 (val), u89 (val), openWizardThenReconnect (val)
        -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpFeatureName (val)
        -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpNameSpace (val)
        -- types: a3: number
        local u3 = a3 + 1
        return function()
            -- Line: 269
            -- upvalues: FFlagConnectionUpsellAnalytics (upval), u121 (upval), u89 (upval)
            -- upvalues: openWizardThenReconnect (upval), a1 (val), a2 (val), u3 (val)
            -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpFeatureName (upval)
            -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpNameSpace (upval)
            if FFlagConnectionUpsellAnalytics then
                u121(u89, game.PlaceId, "")
            end

            openWizardThenReconnect(a1, a2, u3, FStringLuaAppPlayButtonAgeCheckAmpFeatureName, FStringLuaAppPlayButtonAgeCheckAmpNameSpace, "gameJoinAgeCheckRequired", nil, nil, "AmpAgeCheckOpened")
        end
    end,
    createParentalApprovalCallback = function(a1, a2, a3)
        -- Line: 287
        -- upvalues: logTelemetry (val), fetchUniverseIdFromPlaceIdYielding (val), FFlagConnectionUpsellAnalytics (val)
        -- upvalues: u121 (val), u92 (val), openWizardThenReconnect (val)
        -- types: a3: number
        local u3 = a3 + 1
        return function()
            -- Line: 289
            -- upvalues: logTelemetry (upval), a1 (val), fetchUniverseIdFromPlaceIdYielding (upval)
            -- upvalues: FFlagConnectionUpsellAnalytics (upval), u121 (upval), u92 (upval)
            -- upvalues: openWizardThenReconnect (upval), a2 (val), u3 (val)
            local PlaceId = game.PlaceId

            if PlaceId and PlaceId ~= 0 then
                task.spawn(function()
                    -- Line: 297
                    -- upvalues: fetchUniverseIdFromPlaceIdYielding (upval), PlaceId (val)
                    -- upvalues: FFlagConnectionUpsellAnalytics (upval), u121 (upval), u92 (upval), logTelemetry (upval)
                    -- upvalues: a1 (upval), openWizardThenReconnect (upval), a2 (upval), u3 (upval)
                    local v1
                    local v2 = fetchUniverseIdFromPlaceIdYielding(PlaceId)

                    if FFlagConnectionUpsellAnalytics then
                        v1 = if not v2 then "" else tostring(v2)
                        u121(u92, PlaceId, v1)
                    end

                    if not v2 then
                        logTelemetry(a1, "AmpParentApprovalUniverseIdLookupFailed")
                        return
                    end

                    v1 = tostring(v2)
                    openWizardThenReconnect(
                        a1,
                        a2,
                        u3,
                        "CanApproveExperience",
                        nil,
                        "gameJoinContentMaturityLock",
                        {experienceManagementAction = "Approve", universeId = v1},
                        nil,
                        "AmpParentApprovalOpened"
                    )
                end)
                return
            end

            logTelemetry(a1, "AmpParentApprovalMissingPlaceId")
        end
    end,
    fireImpressionAgeCheck = v1,
    fireImpressionParentalApproval = v2,
}