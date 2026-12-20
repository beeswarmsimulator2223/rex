-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PromptAgeCheckHandler
-- Decompile time: 4.02 ms

local Players = game:GetService("Players")
local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FStringLuaAppPlayButtonAgeCheckAmpFeatureName = SharedFlags.FStringLuaAppPlayButtonAgeCheckAmpFeatureName
local FStringLuaAppPlayButtonAgeCheckAmpNameSpace = SharedFlags.FStringLuaAppPlayButtonAgeCheckAmpNameSpace
local FFlagPioneerLeaveOnInExpFaeDownAge = SharedFlags.FFlagPioneerLeaveOnInExpFaeDownAge
local Logging = require(CorePackages.Workspace.Packages.AppCommonLib).Logging
local maybeLeavePioneerOnFaeDownAge = require(CorePackages.Workspace.Packages.PioneerUtils.maybeLeavePioneerOnFaeDownAge)
local v1 = {}

local function onPromptAgeCheckRequested(a1)
    -- Line: 25
    -- upvalues: Players (val), CorePackages (val), CoreGui (val), FStringLuaAppPlayButtonAgeCheckAmpFeatureName (val)
    -- upvalues: Logging (val), FFlagPioneerLeaveOnInExpFaeDownAge (val), maybeLeavePioneerOnFaeDownAge (val)
    -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpNameSpace (val)
    local LocalPlayer = Players.LocalPlayer

    if a1 ~= LocalPlayer then
        return
    end

    local success, err = pcall(require, CorePackages.Workspace.Packages.AmpUpsell)

    if success and err and err.InExpAmpWizardController then
        local success_2, err_2 = pcall(require, CoreGui.RobloxGui.Modules.ApolloClient)

        if success_2 and err_2 then
            err.InExpAmpWizardController.OpenAmpWizardContainerInExp(
                FStringLuaAppPlayButtonAgeCheckAmpFeatureName,
                function(a1, a2)
                    -- Line: 43
                    -- upvalues: LocalPlayer (val), Logging (upval), FFlagPioneerLeaveOnInExpFaeDownAge (upval)
                    -- upvalues: err (val), maybeLeavePioneerOnFaeDownAge (upval)
                    if not FFlagPioneerLeaveOnInExpFaeDownAge then
                        if a1 == "Granted" then
                            local success, err_2 = pcall(function() -- Line: 46; upvalues: LocalPlayer (upval)
                                LocalPlayer:NotifyAgeCheckPassed()
                            end)

                            if not success then
                                Logging.warn("PromptAgeCheckRequested: NotifyAgeCheckPassed failed: " .. tostring(err_2))
                            end
                        end

                        return
                    end

                    local AmpEnums = err.AmpEnums
                    local v1 = false

                    if a2 ~= nil then
                        v1 = a2[AmpEnums.ActionTypeEnum.AgeEstimation]
                            == AmpEnums.ActionStatusEnum.Success
                    end

                    maybeLeavePioneerOnFaeDownAge(
                        v1,
                        function() -- Line: 44; upvalues: a1 (val), LocalPlayer (upval), Logging (upval)
                            if a1 == "Granted" then
                                local success, err = pcall(function() -- Line: 46; upvalues: LocalPlayer (upval)
                                    LocalPlayer:NotifyAgeCheckPassed()
                                end)

                                if not success then
                                    Logging.warn("PromptAgeCheckRequested: NotifyAgeCheckPassed failed: " .. tostring(err))
                                end
                            end
                        end
                    )
                end,
                nil,
                "PromptAgeCheckRequested",
                nil,
                FStringLuaAppPlayButtonAgeCheckAmpNameSpace,
                err_2
            )
        end
    end
end

function v1.init() -- Line: 72; upvalues: Players (val), onPromptAgeCheckRequested (val)
    Players.PromptAgeCheckRequested:Connect(onPromptAgeCheckRequested)
end

return v1