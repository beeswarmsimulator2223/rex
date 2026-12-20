-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.Stores.GetPlaytestModeStore.createPlaytestModeStore
-- Decompile time: 5.33 ms

local AppStorageService = game:GetService("AppStorageService")
local RunService = game:GetService("RunService")
local CoreScriptsRoactCommon = script:FindFirstAncestor("CoreScriptsRoactCommon")
local Parent = CoreScriptsRoactCommon.Parent
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local getIsPrivatePlaytesterStore = (require(Parent.DataHydration.IsPrivatePlaytester)).getIsPrivatePlaytesterStore
local UniverseConfiguration = require(Parent.DataHydration.UniverseConfiguration)
local getUniverseConfigurationStore = UniverseConfiguration.getUniverseConfigurationStore
local PrivacyType = UniverseConfiguration.PrivacyType
local PlaytestModeAnalytics = require(CoreScriptsRoactCommon.Analytics.PlaytestModeAnalytics)
local BuildModeLaunch = require(Parent.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local u44 = game:DefineFastFlag("DebugEnablePlaytestMode", false)
local FFlagPlaytestModeExcludeBuildMode = require(CoreScriptsRoactCommon.Flags.FFlagPlaytestModeExcludeBuildMode)
local FFlagPlaytestModeExcludeStudio = require(CoreScriptsRoactCommon.Flags.FFlagPlaytestModeExcludeStudio)
local FFlagPlaytestModeIncludeTeamTest = require(CoreScriptsRoactCommon.Flags.FFlagPlaytestModeIncludeTeamTest)
local FFlagPlaytestModeTooltipOncePerWeek = require(Parent.SharedFlags).FFlagPlaytestModeTooltipOncePerWeek
local FFlagPlaytestModeTooltipOnlyPrivateTesters = (require(Parent.SharedFlags)).FFlagPlaytestModeTooltipOnlyPrivateTesters

return function()
    -- Line: 43
    -- upvalues: createSignal (val), AppStorageService (val), Signals (val), getIsPrivatePlaytesterStore (val)
    -- upvalues: getUniverseConfigurationStore (val), PrivacyType (val), u44 (val)
    -- upvalues: FFlagPlaytestModeExcludeBuildMode (val), BuildModeLaunch (val), FFlagPlaytestModeIncludeTeamTest (val)
    -- upvalues: RunService (val), PlaytestModeAnalytics (val), FFlagPlaytestModeExcludeStudio (val)
    -- upvalues: FFlagPlaytestModeTooltipOnlyPrivateTesters (val), FFlagPlaytestModeTooltipOncePerWeek (val)
    local u2, v1 = createSignal(false)
    local u9 = Signals.createComputed(function(a1) -- Line: 67; upvalues: getIsPrivatePlaytesterStore (upval)
        local v1 = getIsPrivatePlaytesterStore(a1).getAndFetch(game.GameId).data(a1)
        local v2 = false

        if v1 ~= nil then
            v2 = v1.isPlaytester == true
        end

        return v2
    end)
    local u13 = Signals.createComputed(function(a1)
        -- Line: 73
        -- upvalues: getUniverseConfigurationStore (upval), PrivacyType (upval)
        local v1 = getUniverseConfigurationStore(a1).getAndFetchSummary(game.GameId).data(a1)
        local v2 = false

        if v1 ~= nil then
            v2 = v1.privacyType == PrivacyType.Private
        end

        return v2
    end)

    return {
        getIsPlaytestMode = Signals.createComputed(function(a1)
            -- Line: 79
            -- upvalues: u44 (upval), FFlagPlaytestModeExcludeBuildMode (upval), BuildModeLaunch (upval)
            -- upvalues: FFlagPlaytestModeIncludeTeamTest (upval), RunService (upval), PlaytestModeAnalytics (upval)
            -- upvalues: u9 (val), u2 (val), u13 (val), FFlagPlaytestModeExcludeStudio (upval)
            if u44 then
                return true
            end

            if FFlagPlaytestModeExcludeBuildMode and BuildModeLaunch:hasBuildMode() then
                return false
            end

            if FFlagPlaytestModeIncludeTeamTest and RunService:IsTeamTest() then
                if not RunService:IsStudio() then
                    PlaytestModeAnalytics.logPlaytestModeEnabled("team_test_server")
                else
                    PlaytestModeAnalytics.logPlaytestModeEnabled("studio_team_test")
                end

                return true
            end

            if u9(a1) then
                PlaytestModeAnalytics.logPlaytestModeEnabled("private_playtester")
                return true
            end

            if u2(a1) and u13(a1) then
                if FFlagPlaytestModeExcludeStudio and RunService:IsStudio() then
                    return false
                end

                PlaytestModeAnalytics.logPlaytestModeEnabled("private_game")

                return true
            end

            return false
        end),
        getIsPrivatePlaytester = if not FFlagPlaytestModeTooltipOnlyPrivateTesters then nil else u9,
        setHasEditAccess = v1,
        getHasTooltipCooldownExpired = if not FFlagPlaytestModeTooltipOncePerWeek then
            nil
        else
            function() -- Line: 46; upvalues: AppStorageService (upval)
                local success, err = pcall(function() -- Line: 47; upvalues: AppStorageService (upval)
                    return AppStorageService:GetItem("PlaytestModeTooltipSeenAt")
                end)

                if success and type(err) == "string" then
                    local v1 = tonumber(err)

                    if v1 == nil then
                        return true
                    end

                    return 604800 <= os.time() - v1
                end

                return true
            end,
        markTooltipSeen = if not FFlagPlaytestModeTooltipOncePerWeek then
            nil
        else
            function() -- Line: 60; upvalues: AppStorageService (upval)
                pcall(function() -- Line: 61; upvalues: AppStorageService (upval)
                    AppStorageService:SetItem("PlaytestModeTooltipSeenAt", (tostring((os.time()))))
                    AppStorageService:Flush()
                end)
            end,
    }
end