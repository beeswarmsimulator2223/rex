-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.PreGameLoadingScreen
-- Decompile time: 22.21 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local ColorMode = require(Parent.Foundation).Enums.ColorMode
local MarketplaceService = game:GetService("MarketplaceService")
local RunService = game:GetService("RunService")
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Rodux = require(Parent.Rodux)
local RoactRodux = require(Parent.RoactRodux)
local Constants = require(Parent.UIBlox).App.Style.Constants
local UiModeStyleProvider = require(Parent.Style).UiModeStyleProvider
local Responsive = require(Parent.Responsive)
local CachedPolicyService = require(Parent.CachedPolicyService)
local LoadingScreenView = require(script.Parent.LoadingScreenView)
local isTiltLoadingScreenEnabled = require(script.Parent.TiltLoadingScreen.isTiltLoadingScreenEnabled)
local getIsPregameLoading = require(script.Parent.Stores.getIsPregameLoading)
local PregameOverride = require(script.Parent.Stores.PregameOverride)
local getJoiningPlace = require(script.Parent.getJoiningPlace)
local createNetworking = require(script.Parent.createNetworking)
local Url = require(Parent.Http).Url
local EngineFeatureEnableDeferredAssetManagerService = require(ProgressLoading.Flags.EngineFeatureEnableDeferredAssetManagerService)
local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary
local EngineFeatureDeferredRbxmLuaControlledSwap = require(ProgressLoading.Flags.EngineFeatureDeferredRbxmLuaControlledSwap)
local FFlagPregameHoldSwitchToGame = require(ProgressLoading.Flags.FFlagPregameHoldSwitchToGame)
local useHoldSwitchToGame = require(ProgressLoading.Hooks.useHoldSwitchToGame)
local DeferredAssetManagerService = if not EngineFeatureEnableDeferredAssetManagerService then
    nil
else
    game:GetService("DeferredAssetManagerService")
local u117 = Rodux.Store.new(
    function(a1) -- Line: 47
        return a1 or {}
    end,
    {}
)

local function onCancel() -- Line: 54; upvalues: DeferredAssetManagerService (val)
    if DeferredAssetManagerService then
        DeferredAssetManagerService:CancelPrefetch()
    end
end

local function PregameOverrideScreen(a1)
    -- Line: 62
    -- upvalues: React (val), RunService (val), onCancel (val)
    -- types: a1: table
    React.useEffect(
        function() -- Line: 65; upvalues: RunService (upval)
            RunService:SetRobloxGuiFocused(true)
            return function() -- Line: 67; upvalues: RunService (upval)
                RunService:SetRobloxGuiFocused(false)
            end
        end,
        {}
    )
    return a1.override.render({displayOrder = 9999, onCancel = onCancel})
end

return React.memo(function(a1)
    -- Line: 74
    -- upvalues: SignalsReact (val), getIsPregameLoading (val), getJoiningPlace (val)
    -- upvalues: FFlagPregameHoldSwitchToGame (val), EngineFeatureDeferredRbxmLuaControlledSwap (val)
    -- upvalues: useHoldSwitchToGame (val), DeferredAssetManagerService (val), React (val)
    -- upvalues: FFlagBuildExperienceLibrary (val), PregameOverride (val), Responsive (val)
    -- upvalues: isTiltLoadingScreenEnabled (val), MarketplaceService (val), Url (val), createNetworking (val)
    -- upvalues: CachedPolicyService (val), PregameOverrideScreen (val), onCancel (val), RoactRodux (val), u117 (val)
    -- upvalues: UiModeStyleProvider (val), ColorMode (val), Constants (val), LoadingScreenView (val)
    -- types: a1: table
    local u100, u83, v1
    local u4 = SignalsReact.useSignalState(getIsPregameLoading)
    local u8 = if not u4 then 0 else getJoiningPlace.getJoiningPlaceId()
    local u13 = if not u4 then 0 else getJoiningPlace.getJoiningUniverseId()

    if FFlagPregameHoldSwitchToGame and EngineFeatureDeferredRbxmLuaControlledSwap then
        useHoldSwitchToGame(u4 and u8 > 0, DeferredAssetManagerService)
    end

    local v2 = nil
    local v3 = React.useRef(nil)

    if FFlagBuildExperienceLibrary then
        v2 = SignalsReact.useSignalState(PregameOverride.getPregameOverride)

        if not u4 then
            v3.current = nil
        elseif v3.current == nil then
            v3.current = os.clock()
        end

        local u50 = React.useRef(u4)
        v1 = {u4}

        React.useEffect(
            function() -- Line: 93; upvalues: u50 (val), u4 (val), PregameOverride (upval)
                if u50.current and not u4 then
                    PregameOverride.setPregameOverride(nil)
                end

                u50.current = u4
            end,
            v1
        )
    end

    local v4 = React.useRef(nil)
    v4.current = Responsive.usePreferredInput()
    local v5, u68 = React.useState(nil)
    local v6 = {u8}

    React.useEffect(
        function()
            -- Line: 105
            -- upvalues: isTiltLoadingScreenEnabled (upval), u8 (val), u68 (val), MarketplaceService (upval)
            if isTiltLoadingScreenEnabled() then
                return
            end

            if u8 <= 0 then
                u68(nil)
                return
            end

            local u7 = false
            task.spawn(function()
                -- Line: 114
                -- upvalues: MarketplaceService (upval), u8 (upval), u7 (ref), u68 (upval)
                local success, err = pcall(function() -- Line: 115; upvalues: MarketplaceService (upval), u8 (upval)
                    return MarketplaceService:GetProductInfo(u8)
                end)

                if success and err and not u7 then
                    u68(err)
                end
            end)

            return function() -- Line: 122; upvalues: u7 (ref)
                u7 = true
            end
        end,
        v6
    )

    v1, u83 = React.useState(0)
    local v7 = {u8, u13}

    React.useEffect(
        function()
            -- Line: 129
            -- upvalues: isTiltLoadingScreenEnabled (upval), u8 (val), u13 (val), u83 (val), Url (upval)
            -- upvalues: createNetworking (upval)
            if isTiltLoadingScreenEnabled() then
                return
            end

            if not (u8 <= 0) and not (u13 > 0) then
                local u6 = false
                local v1 = string.format("%suniverses/v1/places/%d/universe", Url.APIS_URL, u8)

                ;(createNetworking(v1, "GET")):andThen(
                    function(a1) -- Line: 139; upvalues: u6 (ref), u83 (upval)
                        if not u6 and a1 and a1.responseBody and a1.responseBody.universeId then
                            u83(a1.responseBody.universeId)
                        end
                    end,
                    function() -- Line: 143
                    end
                )

                return function() -- Line: 144; upvalues: u6 (ref)
                    u6 = true
                end
            end

            u83(0)
        end,
        v7
    )

    v6, u100 = React.useState(false)
    React.useEffect(
        function() -- Line: 151; upvalues: isTiltLoadingScreenEnabled (upval), CachedPolicyService (upval), u100 (val)
            if isTiltLoadingScreenEnabled() then
                return
            end

            local u2 = false
            task.spawn(function() -- Line: 156; upvalues: CachedPolicyService (upval), u2 (ref), u100 (upval)
                local v1 = CachedPolicyService:IsSubjectToChinaPolicies()

                if not u2 then
                    u100(v1 == true)
                end
            end)

            return function() -- Line: 162; upvalues: u2 (ref)
                u2 = true
            end
        end,
        {}
    )

    if u4 and not (u8 <= 0) then
        if FFlagBuildExperienceLibrary
            and v2 ~= nil
            and v3.current ~= nil
            and PregameOverride.claims(v2, u8, v3.current) then
            return React.createElement(
                PregameOverrideScreen,
                {override = v2}
            )
        end

        if isTiltLoadingScreenEnabled() then
            return React.createElement(
                require(script.Parent.TiltLoadingScreen.TiltLoadingScreenContainer),
                {
                    key = tostring(u8),
                    placeId = u8,
                    deferredJoin = {
                        displayOrder = 9999,
                        universeId = u13,
                        assetService = DeferredAssetManagerService,
                    },
                    onCancel = onCancel,
                }
            )
        end

        return React.createElement(
            RoactRodux.StoreProvider,
            {store = u117},
            {
                StyleProvider = React.createElement(
                    UiModeStyleProvider,
                    {
                        style = {
                            themeName = ColorMode.Dark,
                            fontName = Constants.FontName.Gotham,
                        },
                    },
                    {
                        LoadingScreen = React.createElement(
                            LoadingScreenView,
                            {
                                displayOrder = 9999,
                                manageRobloxGuiFocus = true,
                                placeId = u8,
                                universeId = if not (u13 > 0) then v1 else u13,
                                productInfo = v5,
                                isSubjectToChinaPolicies = v6,
                                preferredInputRef = v4,
                                onCloseButtonActivated = onCancel,
                                onGamepadCancel = onCancel,
                            }
                        ),
                    }
                ),
            }
        )
    end

    return nil
end)