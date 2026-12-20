-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Experiments.useAuthEntryVariant
-- Decompile time: 4.11 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local useBrowserTrackerExperiment = require(Parent.RoactAppExperiment).useBrowserTrackerExperiment
local useIXPService = require(Parent.RoactAppExperiment).useIXPService
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useUiModeInfo = require(Parent.RobloxAppHooks).useUiModeInfo
local UiMode = require(Parent.RobloxAppEnums).UiMode
local isPioneerLaunch = require(Parent.PioneerUtils).isPioneerLaunch
local AppBtidLayers = (require(Parent.ExperimentLayers)).AppBtidLayers
local FFlagGoogleAppleSsoDesktop = require(AuthCommon.Flags.FFlagGoogleAppleSsoDesktop)
local FFlagEnableAccountSwitchSsoLogin = require(Parent.SharedFlags).FFlagEnableAccountSwitchSsoLogin
local u55 = game:DefineFastInt("DebugAuthEntryVariantOverride", -1)
local UniversalAppAuthEntryLayer = AppBtidLayers.UniversalAppAuthEntryLayer
local u57 = {Control = 0, Foundation = 1, FoundationSso = 2}

local function isPlatformInPopulation(a1) -- Line: 37; upvalues: FFlagGoogleAppleSsoDesktop (val)
    if a1 ~= Enum.Platform.Windows and a1 ~= Enum.Platform.OSX then
        local v1 = true

        if a1 ~= Enum.Platform.IOS then
            v1 = a1 == Enum.Platform.Android
        end

        return v1
    end

    return FFlagGoogleAppleSsoDesktop
end

return {
    AuthEntryVariant = u57,
    resolveAuthEntryVariant = function(a1, a2, a3) -- Line: 27; upvalues: u57 (val); types: a2: boolean, a3: number?
        local v1 = if a3 == nil then a1 else if not (a3 >= 0) then a1 else a3

        if not a2 then
            return u57.Control
        end

        if v1 ~= u57.Foundation and v1 ~= u57.FoundationSso then
            return u57.Control
        end

        return v1
    end,
    useAuthEntryVariant = function(a1, a2)
        -- Line: 44
        -- upvalues: useIXPService (val), useBrowserTrackerExperiment (val), UniversalAppAuthEntryLayer (val)
        -- upvalues: useAppPolicy (val), useUiModeInfo (val), React (val), FFlagEnableAccountSwitchSsoLogin (val)
        -- upvalues: UserInputService (val), FFlagGoogleAppleSsoDesktop (val), UiMode (val), isPioneerLaunch (val)
        -- upvalues: u55 (val), u57 (val)
        -- types: a2: boolean?
        local u69
        local u3 = useIXPService()
        local v1 = useBrowserTrackerExperiment(
            {UniversalAppAuthEntryLayer},
            function(a1) -- Line: 46; upvalues: UniversalAppAuthEntryLayer (upval)
                local v1 = a1[UniversalAppAuthEntryLayer] or {}
                return v1.authEntryVariant
            end,
            false
        )
        local u16 = (u3:GetBrowserTrackerStatusForLayer(UniversalAppAuthEntryLayer))
            == Enum.IXPLoadingStatus.Initialized
        local v2 = useAppPolicy(function(a1) -- Line: 53
            return a1.getExcludeExternalIdentityLogin() or a1.getUseVNGUserAgreementPopup()
        end)
        local uiMode = useUiModeInfo().uiMode
        local u26 = React.useRef(false)
        local u30 = if not FFlagEnableAccountSwitchSsoLogin then true else a2 ~= false
        local Platform = a1 or UserInputService:GetPlatform()

        if Platform == Enum.Platform.Windows then
            u69 = FFlagGoogleAppleSsoDesktop
        elseif Platform ~= Enum.Platform.OSX then
            u69 = true

            if Platform ~= Enum.Platform.IOS then
                u69 = Platform == Enum.Platform.Android
            end
        else
            u69 = FFlagGoogleAppleSsoDesktop
        end

        if u69 then
            u69 = false

            if uiMode ~= UiMode.TenFoot then
                u69 = false

                if uiMode ~= UiMode.VR then
                    u69 = not v2

                    if u69 then
                        u69 = not isPioneerLaunch()
                    end
                end
            end
        end

        local v3 = {u3, u69, u16, u30}
        React.useEffect(
            function()
                -- Line: 65
                -- upvalues: u30 (val), u69 (val), u16 (val), u26 (val), u3 (val), UniversalAppAuthEntryLayer (upval)
                if u30 and u69 and u16 and not u26.current then
                    u26.current = true
                    u3:LogBrowserTrackerLayerExposure(UniversalAppAuthEntryLayer)
                end
            end,
            v3
        )

        v3 = if u55 == nil then v1 else if not (u55 >= 0) then v1 else u55

        if not u69 then
            return u57.Control
        end

        if v3 ~= u57.Foundation and v3 ~= u57.FoundationSso then
            return u57.Control
        end

        return v3
    end,
}