-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Helpers.showVoiceRestrictionEndedSnackbar
-- Decompile time: 5.18 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local Foundation = require(CorePackages.Packages.Foundation)
local LuauPolyfill = require(CorePackages.Packages.LuauPolyfill)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local CoreScriptsRootProvider = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).CoreScriptsRootProvider
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local useSnackbarSlideMotionFromBottom = require(script.Parent.useSnackbarSlideMotionFromBottom)
local setTimeout = LuauPolyfill.setTimeout
local clearTimeout = LuauPolyfill.clearTimeout
local u57 = game:DefineFastInt("VoiceRestrictionEndedSnackbarDismissSeconds", 4)
local u58 = nil
local u59 = nil
local u62, u63 = Signals.createSignal(0)

local function unmountSnackbar() -- Line: 23; upvalues: u59 (ref), u58 (ref)
    if u59 then
        u59:unmount()

        u59 = nil
    end

    if u58 then
        u58:Destroy()

        u58 = nil
    end
end

local function dismissSnackbar(a1) -- Line: 34; upvalues: u62 (val), u59 (ref), u58 (ref); types: a1: number
    if u62(false) ~= a1 then
        return
    end

    if u59 then
        u59:unmount()

        u59 = nil
    end

    if u58 then
        u58:Destroy()

        u58 = nil
    end
end

local function VoiceRestrictionEndedSnackbar(a1)
    -- Line: 46
    -- upvalues: SignalsReact (val), u62 (val), useSnackbarSlideMotionFromBottom (val), React (val), setTimeout (val)
    -- upvalues: u57 (val), clearTimeout (val), Foundation (val), RobloxTranslator (val)
    -- types: a1: table
    local u4 = SignalsReact.useSignalState(u62)
    local v1 = useSnackbarSlideMotionFromBottom()
    local enter = v1.enter
    local exit = v1.exit
    local useEffect = React.useEffect
    local v2 = {u4, enter, exit, a1.onDismiss}

    useEffect(
        function()
            -- Line: 53
            -- upvalues: enter (val), setTimeout (upval), exit (val), a1 (val), u4 (val), u57 (upval)
            -- upvalues: clearTimeout (upval)
            enter()

            local u6 = setTimeout(
                function() -- Line: 55; upvalues: exit (upval), a1 (upval), u4 (upval)
                    exit(function() -- Line: 56; upvalues: a1 (upval), u4 (upval)
                        a1.onDismiss(u4)
                    end)
                end,
                u57 * 1000
            )

            return function() -- Line: 60; upvalues: clearTimeout (upval), u6 (val)
                clearTimeout(u6)
            end
        end,
        v2
    )

    return React.createElement(
        Foundation.Snackbar_DEPRECATED,
        {
            title = RobloxTranslator:FormatByKey("Feature.InExperienceIntervention.Description.StartNewGameToTurnOnVoiceChat"),
            AnchorPoint = v1.anchorPoint,
            Position = v1.position,
        }
    )
end

local function mountHost() -- Line: 74; upvalues: CoreGui (val), u58 (ref), ReactRoblox (val), u59 (ref)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "VoiceRestrictionEndedSnackbar"
    ScreenGui.DisplayOrder = 10
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    ScreenGui.ClipToDeviceSafeArea = false
    ScreenGui.Parent = CoreGui
    u58 = ScreenGui
    local v1 = ReactRoblox.createRoot(ScreenGui)
    u59 = v1

    return v1
end

return function()
    -- Line: 98
    -- upvalues: u63 (val), u62 (val), u59 (ref), CoreGui (val), u58 (ref), ReactRoblox (val), React (val)
    -- upvalues: CoreScriptsRootProvider (val), VoiceRestrictionEndedSnackbar (val), dismissSnackbar (val)
    u63(u62(false) + 1)

    if u59 then
        return
    end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "VoiceRestrictionEndedSnackbar"
    ScreenGui.DisplayOrder = 10
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    ScreenGui.ClipToDeviceSafeArea = false
    ScreenGui.Parent = CoreGui
    u58 = ScreenGui
    local v1 = ReactRoblox.createRoot(ScreenGui)
    u59 = v1

    v1:render(
        (React.createElement(
            CoreScriptsRootProvider,
            {},
            {
                Snackbar = React.createElement(
                    VoiceRestrictionEndedSnackbar,
                    {onDismiss = dismissSnackbar}
                ),
            }
        ))
    )
end