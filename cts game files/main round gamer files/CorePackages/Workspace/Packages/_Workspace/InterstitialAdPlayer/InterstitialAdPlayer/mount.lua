-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterstitialAdPlayer.InterstitialAdPlayer.mount
-- Decompile time: 7.55 ms

local CoreGui = game:GetService("CoreGui")
local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local AdSession = require(InterstitialAdPlayer.AdSession)
local Environment = require(InterstitialAdPlayer.Environment)
local InterstitialAdPlayerContainer = require(InterstitialAdPlayer.Player.InterstitialAdPlayerContainer)
local Providers = require(InterstitialAdPlayer.Providers)

require(InterstitialAdPlayer.types)

local FFlagLuaAppInterstitialAdCreativeFields = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdCreativeFields)
local FFlagLuaAppInterstitialAdPlayerR5 = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR5)
local FFlagLuaAppStudioPrerollAdSimulation = require(InterstitialAdPlayer.Flags.FFlagLuaAppStudioPrerollAdSimulation)

local function screenGui(a1, a2, a3) -- Line: 24; upvalues: CoreGui (val); types: a1: string, a2: number
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = a1
    ScreenGui.DisplayOrder = a2
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ScreenInsets = a3
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = CoreGui

    return ScreenGui
end

local function OverlayStyleLink(a1)
    -- Line: 39
    -- upvalues: Foundation (val), ReactRoblox (val), React (val)
    -- types: a1: table
    return ReactRoblox.createPortal(
        React.createElement(
            "StyleLink",
            {StyleSheet = Foundation.Hooks.useStyleSheet()}
        ),
        a1.overlayGui
    )
end

local function missingField(a1) -- Line: 46
    if type(a1.video) == "string" and a1.video ~= "" then
        if type(a1.creativeAssetId) == "string" and a1.creativeAssetId ~= "" then
            local trackingData = a1.trackingData

            if type(trackingData) == "table"
                and type(trackingData.encryptedAdTrackingData) == "string"
                and trackingData.encryptedAdTrackingData ~= ""
                and type(trackingData.encryptionMetadata) == "string"
                and trackingData.encryptionMetadata ~= "" then
                return nil
            end

            return "trackingData"
        end

        return "creativeAssetId"
    end

    return "video"
end

local u51 = {}

if FFlagLuaAppInterstitialAdPlayerR5 then
    table.insert(u51, "advertiserLogo")
end

if FFlagLuaAppInterstitialAdCreativeFields then
    table.insert(u51, "endCardTitle")
    table.insert(u51, "displayUrl")
end

local function withShownStringsChecked(a1) -- Line: 81; upvalues: u51 (val)
    local v1, v2
    local config = a1.config
    local v3 = nil
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in u51, v4, v5 do
        v1 = config[j]

        if v1 ~= nil then
            if type(v1) ~= "string" or v1 == "" then
                v2 = v3 or table.clone(config)
                v2[j] = nil
                v3 = v2
            end
        end
    end

    if v3 == nil then
        return v6
    end

    local v7 = table.clone(v6)
    v7.config = v3

    return v7
end

return {
    mount = function(a1, a2)
        -- Line: 100
        -- upvalues: missingField (val), AdSession (val), u51 (val), withShownStringsChecked (val), CoreGui (val)
        -- upvalues: ReactRoblox (val), React (val), Foundation (val), OverlayStyleLink (val), Providers (val)
        -- upvalues: InterstitialAdPlayerContainer (val), FFlagLuaAppStudioPrerollAdSimulation (val), Environment (val)
        local v1 = missingField(a1.config)

        if v1 then
            warn((("InterstitialAdPlayer: the ad has no valid %*, so it doesn't play"):format(v1)))
            a1.reportResult(AdSession.Result.Failed, 0)
            a1.reportReadyToEnter()

            return function() -- Line: 107
            end
        end

        local v2 = if not (#u51 > 0) then a1 else withShownStringsChecked(a1)
        local DeviceSafeInsets = Enum.ScreenInsets.DeviceSafeInsets
        local u32 = Instance.new("ScreenGui")
        u32.Name = "InterstitialAdPlayer"
        u32.DisplayOrder = 1
        u32.IgnoreGuiInset = true
        u32.ResetOnSpawn = false
        u32.ScreenInsets = DeviceSafeInsets
        u32.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        u32.Parent = CoreGui
        local None = Enum.ScreenInsets.None
        local u43 = Instance.new("ScreenGui")
        u43.Name = "InterstitialAdOverlay"
        u43.DisplayOrder = 2
        u43.IgnoreGuiInset = true
        u43.ResetOnSpawn = false
        u43.ScreenInsets = None
        u43.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        u43.Parent = CoreGui
        local u53 = ReactRoblox.createRoot(u32)
        local createElement = React.createElement
        local FoundationProvider = Foundation.FoundationProvider
        local v3 = {
            OverlayStyleLink = React.createElement(
                OverlayStyleLink,
                {overlayGui = u43}
            ),
        }
        local createElement_3 = React.createElement
        local v4 = {}
        local createElement_4 = React.createElement
        local v5 = {host = v2}
        v5.environment = if not FFlagLuaAppStudioPrerollAdSimulation then
            Environment.default()
        else
            if not a2 then Environment.default() else a2
        v4.Player = createElement_4(InterstitialAdPlayerContainer, v5)
        v3.Providers = createElement_3(Providers, nil, v4)

        u53:render(
            (createElement(
                FoundationProvider,
                {overlayGui = u43},
                v3
            ))
        )

        return function() -- Line: 131; upvalues: u53 (val), u32 (val), u43 (val)
            u53:unmount()
            u32:Destroy()
            u43:Destroy()
        end
    end,
}