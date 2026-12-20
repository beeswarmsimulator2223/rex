-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading
-- Decompile time: 5.92 ms

local Parent = script.Parent
local createLazyComponent = require(Parent.RoactUtils).Components.createLazyComponent

require(script.TiltLoadingScreen.Types)

return {
    Components = {
        Footer = createLazyComponent(function() -- Line: 11
            return require(script.Components.Footer)
        end),
        TiltKeyart = createLazyComponent(function() -- Line: 14
            return require(script.TiltLoadingScreen.Components.TiltKeyart)
        end),
        TiltLockup = createLazyComponent(function() -- Line: 17
            return require(script.TiltLoadingScreen.Components.TiltLockup)
        end),
    },
    ProgressLoadingAssetsScreenGui = createLazyComponent(function() -- Line: 21
        return require(script.ProgressLoadingAssetsScreenGui)
    end),
    PreGameLoadingScreen = createLazyComponent(function() -- Line: 24
        return require(script.PreGameLoadingScreen)
    end),
    GetDeferredAssetStore = require(script.Stores.GetDeferredAssetStore),
    PregameOverride = require(script.Stores.PregameOverride),
    PregameSwitchBlockers = require(script.Stores.PregameSwitchBlockers),
    TiltLoadingScreen = createLazyComponent(function() -- Line: 30
        return require(script.TiltLoadingScreen)
    end),
    useLoadingScreenAnimation = require(script.TiltLoadingScreen.Hooks.useLoadingScreenAnimation),
    isTiltLoadingScreenEnabled = require(script.TiltLoadingScreen.isTiltLoadingScreenEnabled),
    LoadingScreenView = createLazyComponent(function() -- Line: 36
        return require(script.LoadingScreenView)
    end),
    AutoTranslateBadge = createLazyComponent(function() -- Line: 40
        return require(script.Components.AutoTranslateBadge)
    end),
    PolicyContainer = createLazyComponent(function() -- Line: 43
        return require(script.Components.PolicyContainer)
    end),
    ServerStatus = createLazyComponent(function() -- Line: 46
        return require(script.Components.ServerStatus)
    end),
    ServerStatusWithCountdown = createLazyComponent(function() -- Line: 49
        return require(script.Components.ServerStatusWithCountdown)
    end),
    PlaceLauncherState = require(script.Enums.PlaceLauncherState),
    createNetworking = require(script.createNetworking),
    ["jest.config"] = script["jest.config"],
}