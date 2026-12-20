-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.InGameMenuPolicy
-- Decompile time: 1.37 ms

local CorePackages = game:GetService("CorePackages")
local PolicyProvider = require(CorePackages.Packages.InGameMenuDependencies).PolicyProvider
local SharedFlags = CorePackages.Workspace.Packages.SharedFlags
local GetFFlagGateEducationalPopupVisibilityViaGUAC = require(SharedFlags).GetFFlagGateEducationalPopupVisibilityViaGUAC
local v1 = PolicyProvider.withGetPolicyImplementation((PolicyProvider.GetPolicyImplementations.MemStorageService("app-policy")))
local GetFIntEducationalPopupDisplayMaxCount = require(script.Parent.Parent.Flags.GetFIntEducationalPopupDisplayMaxCount)
local isSubjectToDesktopPolicies = require(CorePackages.Workspace.Packages.SharedFlags).isSubjectToDesktopPolicies

function v1.Mapper(a1)
    -- Line: 15
    -- upvalues: isSubjectToDesktopPolicies (val), GetFFlagGateEducationalPopupVisibilityViaGUAC (val)
    -- upvalues: GetFIntEducationalPopupDisplayMaxCount (val)
    return {
        enableInGameHomeIcon = function() -- Line: 17; upvalues: isSubjectToDesktopPolicies (upval)
            return isSubjectToDesktopPolicies()
        end,
        enableEducationalPopup = function()
            -- Line: 21
            -- upvalues: isSubjectToDesktopPolicies (upval), GetFFlagGateEducationalPopupVisibilityViaGUAC (upval)
            -- upvalues: a1 (val)
            local EngineFeature = game:GetEngineFeature("NativeCloseIntercept")

            if isSubjectToDesktopPolicies() and EngineFeature then
                if not GetFFlagGateEducationalPopupVisibilityViaGUAC()
                    or a1.InExperienceCanViewEducationalPopup == nil then
                    return true
                end

                return a1.InExperienceCanViewEducationalPopup
            end

            return false
        end,
        educationalPopupMaxDisplayCount = function()
            -- Line: 34
            -- upvalues: isSubjectToDesktopPolicies (upval), GetFIntEducationalPopupDisplayMaxCount (upval)
            return isSubjectToDesktopPolicies() and GetFIntEducationalPopupDisplayMaxCount() or 0
        end,
        getGameInfoShowChatFeatures = function() -- Line: 38
            return false
        end,
        enableFullscreenTitleBar = function() -- Line: 42; upvalues: a1 (val)
            return a1.FullscreenTitleBarEnabled or false
        end,
        getDisplayCheckboxInVoiceConsent = function() -- Line: 46; upvalues: a1 (val)
            if a1.DisplayCheckboxInVoiceConsent == nil then
                return true
            end

            return a1.DisplayCheckboxInVoiceConsent
        end,
    }
end

return v1