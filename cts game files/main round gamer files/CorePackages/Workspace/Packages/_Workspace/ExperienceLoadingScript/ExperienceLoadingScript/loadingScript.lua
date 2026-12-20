-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceLoadingScript.ExperienceLoadingScript.loadingScript
-- Decompile time: 70.87 ms

local u156
local ExperienceLoadingScript = script:FindFirstAncestor("ExperienceLoadingScript")
local Parent = ExperienceLoadingScript.Parent
local ColorMode = require(Parent.Foundation).Enums.ColorMode
local Players = require(Parent.MockableProxyServices).Players
local ReplicatedFirst = require(Parent.MockableProxyServices).ReplicatedFirst
local RunService = require(Parent.MockableProxyServices).RunService
local VRService = require(Parent.MockableProxyServices).VRService
local SplashScreenManager = require(Parent.SplashScreenManager).SplashScreenManager
local IsVRAppBuild = require(Parent.AppCommonLib).IsVRAppBuild
local LoadingScreenMilestones = require(Parent.ProgressLoading.LoadingScreenMilestones)
local AbortReason = LoadingScreenMilestones.AbortReason
local FFlagLoadingScreenMilestones = require(Parent.SharedFlags).FFlagLoadingScreenMilestones
local FFlagLoadingScreenControlMilestones = require(Parent.SharedFlags).FFlagLoadingScreenControlMilestones
local FFlagTiltLoadingScreenEnterExitHold = require(Parent.SharedFlags).FFlagTiltLoadingScreenEnterExitHold
local FFlagTiltLoadingScreenDismissOnLoaded = require(Parent.SharedFlags).FFlagTiltLoadingScreenDismissOnLoaded
local isTiltLoadingScreenEnabled = require(Parent.ProgressLoading).isTiltLoadingScreenEnabled
local FFlagLoadingScreenSharedUniverseId = require(Parent.SharedFlags).FFlagLoadingScreenSharedUniverseId
local FFlagLoadingScreenRatingBadge = require(Parent.SharedFlags).FFlagLoadingScreenRatingBadge
local createJoiningUniverseId = require(Parent.ProgressLoading.createJoiningUniverseId)
local createRatingDisplay = require(Parent.ProgressLoading.createRatingDisplay)
local createRatingDisplayController = require(Parent.ProgressLoading.createRatingDisplayController)

require(Parent.ProgressLoading.RatingDisplayTypes)

local Signals = require(Parent.Signals)
local FFlagGameJoinRatingDisplayController = require(Parent.ProgressLoading.FFlagGameJoinRatingDisplayController)
local FFlagExperienceGuidelinesRatingDisplayStore = require(Parent.DataHydration.FFlagExperienceGuidelinesRatingDisplayStore)
local CoreGui = game:GetService("CoreGui")
local game_2 = require(Parent.MockableProxyServices).game
local waitProxy = require(Parent.MockableProxyServices).waitProxy
local settingsProxy = require(Parent.MockableProxyServices).settingsProxy

game:DefineFastInt("FPSAwareSplashScreenTimeout", 30)

local UIBlox = require(Parent.UIBlox)
UIBlox.init((require(Parent.CoreScriptsInitializer)).UIBloxInGameConfig)

local Constants = UIBlox.App.Style.Constants
local UiModeStyleProvider = require(Parent.Style).UiModeStyleProvider
local Create = require(Parent.AppCommonLib).Create
local LoadingScreen = require(ExperienceLoadingScript.LoadingScreen)
local LoadingScreenReducer = require(ExperienceLoadingScript.Reducers.LoadingScreenReducer)
local LoggingProtocol = require(Parent.LoggingProtocol)
local Constants_2 = require(Parent.ProgressLoading.Constants)

local function GenerateDevGUIBlackoutCurtain() -- Line: 60; upvalues: Create (val), CoreGui (val)
    local v1 = Create("ScreenGui")({Name = "DevGUIBlackoutCurtain", DisplayOrder = 8, IgnoreGuiInset = true})
    Create("Frame")({
        Name = "BlackFrame",
        BackgroundTransparency = 0,
        Active = true,
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        Size = UDim2.fromScale(10, 10),
        Position = UDim2.fromOffset(0, 0),
        Parent = v1,
    })

    v1.Parent = CoreGui

    return v1
end

local function mountTiltLoadingScreen(a1, a2, a3, a4)
    -- Line: 81
    -- upvalues: Parent (val), CoreGui (val), FFlagLoadingScreenMilestones (val), AbortReason (val), game_2 (val)
    -- upvalues: LoggingProtocol (val), FFlagTiltLoadingScreenDismissOnLoaded (val)
    -- types: a2: function
    local React = require(Parent.React)
    local ReactRoblox = require(Parent.ReactRoblox)
    local TiltLoadingScreen = (require(Parent.ProgressLoading)).TiltLoadingScreen
    local Folder = Instance.new("Folder")
    Folder.Name = "RobloxLoadingGUI"
    Folder.Parent = CoreGui
    local u24 = ReactRoblox.createRoot(Folder)
    local u25 = false

    u24:render(
        (React.createElement(
            TiltLoadingScreen,
            {
                milestones = if not FFlagLoadingScreenMilestones then nil else a3,
                placeId = a1,
                getJoiningUniverseId = a4,
                onCancel = function(a1, a2)
                    -- Line: 104
                    -- upvalues: u25 (ref), game_2 (upval), FFlagLoadingScreenMilestones (upval), a3 (val)
                    -- upvalues: AbortReason (upval), LoggingProtocol (upval)
                    -- types: a1: boolean?, a2: boolean?
                    if u25 then
                        return
                    end

                    if a2 and game_2:IsLoaded() then
                        return
                    end

                    u25 = true

                    if FFlagLoadingScreenMilestones and a3 then
                        a3.abort(AbortReason.Cancelled)
                    end

                    if a1 then
                        LoggingProtocol.default:logEventOnce("first_experience_cancelled")
                    end

                    game_2:Shutdown()
                end,
                onDismissComplete = function()
                    -- Line: 123
                    -- upvalues: FFlagTiltLoadingScreenDismissOnLoaded (upval), a2 (val)
                    -- upvalues: FFlagLoadingScreenMilestones (upval), a3 (val), AbortReason (upval), u24 (val)
                    -- upvalues: Folder (val), LoggingProtocol (upval)
                    if FFlagTiltLoadingScreenDismissOnLoaded then
                        a2()
                        return
                    end

                    if FFlagLoadingScreenMilestones and a3 then
                        a3.complete()
                    end

                    if FFlagLoadingScreenMilestones and a3 then
                        a3.abort(AbortReason.Unmounted)
                    end

                    u24:unmount()
                    Folder:Destroy()
                    a2()
                    LoggingProtocol.default:logEventOnce("first_experience_interactive")
                end,
            }
        ))
    )

    return function()
        -- Line: 97
        -- upvalues: FFlagLoadingScreenMilestones (upval), a3 (val), AbortReason (upval), u24 (val), Folder (val)
        if FFlagLoadingScreenMilestones and a3 then
            a3.abort(AbortReason.Unmounted)
        end

        u24:unmount()
        Folder:Destroy()
    end
end

function u156(a1, a2, a3, a4)
    -- Line: 144
    -- upvalues: FFlagLoadingScreenSharedUniverseId (val), VRService (val), IsVRAppBuild (val)
    -- upvalues: createJoiningUniverseId (val), FFlagGameJoinRatingDisplayController (val)
    -- upvalues: FFlagExperienceGuidelinesRatingDisplayStore (val), createRatingDisplayController (val)
    -- upvalues: FFlagLoadingScreenRatingBadge (val), isTiltLoadingScreenEnabled (val), createRatingDisplay (val)
    -- upvalues: Constants_2 (val), Signals (val), GenerateDevGUIBlackoutCurtain (val), Parent (val)
    -- upvalues: LoadingScreenReducer (val), LoadingScreen (val), FFlagLoadingScreenControlMilestones (val)
    -- upvalues: UiModeStyleProvider (val), ColorMode (val), Constants (val), CoreGui (val), RunService (val)
    -- upvalues: FFlagTiltLoadingScreenDismissOnLoaded (val), waitProxy (val), LoadingScreenMilestones (val)
    -- upvalues: SplashScreenManager (val), ExperienceLoadingScript (val), Players (val), game_2 (val)
    -- upvalues: ReplicatedFirst (val), LoggingProtocol (val), FFlagLoadingScreenMilestones (val)
    -- upvalues: FFlagTiltLoadingScreenEnterExitHold (val), mountTiltLoadingScreen (val), AbortReason (val), u156 (ref)
    -- upvalues: settingsProxy (val)
    -- types: a3: number?, a4: boolean?
    local allowRatingDismiss, u320
    local u241 = nil

    if FFlagLoadingScreenSharedUniverseId and not VRService.VREnabled and not IsVRAppBuild() then
        u241 = createJoiningUniverseId(a1, a3)
    end

    local u234 = nil

    local function destroyJoiningUniverseId() -- Line: 150; upvalues: u234 (ref), u241 (ref)
        if u234 then
            u234.destroy()

            u234 = nil
        end

        if u241 then
            u241.destroy()

            u241 = nil
        end
    end

    if FFlagGameJoinRatingDisplayController and FFlagExperienceGuidelinesRatingDisplayStore and u241 then
        u234 = createRatingDisplayController({showedMaturityRating = a4 == true, getUniverseId = u241.getUniverseId})
    end

    local u42 = nil

    if FFlagLoadingScreenRatingBadge and u234 and not isTiltLoadingScreenEnabled() then
        u42 = createRatingDisplay({controller = u234, displayOrder = Constants_2.RATING_DISPLAY_ORDER})
    end

    local u43 = nil

    local function destroyRatingDisplay(a1)
        -- Line: 176
        -- upvalues: u42 (ref), u234 (ref), u43 (ref), u241 (ref), Signals (upval)
        -- types: a1: boolean
        local u1 = u42
        u42 = nil

        if not u1 then
            return
        end

        u234 = nil
        local u4 = nil

        local function destroy() -- Line: 185; upvalues: u43 (upval), a1 (val), u1 (val), u4 (ref)
            if u43 then
                u43()

                u43 = nil
            end

            if not a1 then
                u1.controller.destroy()
            else
                u1.controller.abort()
            end

            u1.destroy()

            if u4 then
                u4.destroy()
            end
        end

        local function isCarried(a1) -- Line: 200
            local v1 = true

            if a1 ~= "WaitingForPresentation" then
                v1 = a1 == "Displaying"
            end

            return v1
        end

        if not a1 then
            local v1 = u1.controller.getPhase(false)
            local v2 = true

            if v1 ~= "WaitingForPresentation" then
                v2 = v1 == "Displaying"
            end

            if v2 then
                u4 = u241
                u241 = nil
                u43 = Signals.createEffect(function(a1) -- Line: 211; upvalues: u1 (val), destroy (val)
                    local v1 = u1.controller.getPhase(a1)
                    local v2 = true

                    if v1 ~= "WaitingForPresentation" then
                        v2 = v1 == "Displaying"
                    end

                    if not v2 then
                        task.spawn(destroy)
                    end
                end)

                return
            end
        end

        if u43 then
            u43()

            u43 = nil
        end

        if not a1 then
            u1.controller.destroy()
        else
            u1.controller.abort()
        end

        u1.destroy()

        if u4 then
            u4.destroy()
        end
    end

    local u49 = true
    local u50 = false
    local u51 = false
    local u244 = nil
    local u314 = nil
    local u243 = nil
    local u55 = false
    local u308 = nil
    local u222 = GenerateDevGUIBlackoutCurtain()
    local u59 = nil

    local function v1() -- Line: 233; upvalues: u222 (ref)
        if u222 then
            u222.Enabled = false
            u222:Destroy()

            u222 = nil
        end
    end

    local function v2(a1)
        -- Line: 241
        -- upvalues: u59 (ref), Parent (upval), LoadingScreenReducer (upval), LoadingScreen (upval)
        -- upvalues: FFlagLoadingScreenControlMilestones (upval), u308 (ref), u42 (ref), UiModeStyleProvider (upval)
        -- upvalues: ColorMode (upval), Constants (upval), CoreGui (upval), RunService (upval), u222 (ref)
        u59 = require(Parent.Roact)
        local Rodux = require(Parent.Rodux)
        local RoactRodux = require(Parent.RoactRodux)
        local v1 = Rodux.Store.new(
            LoadingScreenReducer,
            {},
            {Rodux.thunkMiddleware}
        )
        local v2 = u59.createElement(
            LoadingScreen,
            {
                placeId = a1,
                milestones = if not FFlagLoadingScreenControlMilestones then nil else u308,
                ratingDisplay = u42,
            }
        )
        local v3 = u59.createElement(
            RoactRodux.StoreProvider,
            {store = v1},
            {
                u59.createElement(
                    UiModeStyleProvider,
                    {
                        style = {
                            themeName = ColorMode.Dark,
                            fontName = Constants.FontName.Gotham,
                        },
                    },
                    {loadingScreenUI = v2}
                ),
            }
        )
        v3 = u59.createElement("Folder", nil, v3)
        local v4 = u59.mount(v3, CoreGui, "RobloxLoadingGUI")

        RunService.Heartbeat:Wait()

        u222.Enabled = false

        return v4
    end

    local function u62()
        -- Line: 272
        -- upvalues: FFlagTiltLoadingScreenDismissOnLoaded (upval), u243 (ref), u59 (ref), waitProxy (upval), u314 (ref)
        -- upvalues: FFlagLoadingScreenControlMilestones (upval), u308 (ref), LoadingScreenMilestones (upval)
        if FFlagTiltLoadingScreenDismissOnLoaded and u243 then
            u243()

            u243 = nil

            return
        end

        if u59 then
            waitProxy(0.6)

            if u314 ~= nil then
                if FFlagLoadingScreenControlMilestones and u308 then
                    u308.record(LoadingScreenMilestones.Milestone.ScreenHidden)
                    u308.complete()
                end

                u59.unmount(u314)

                u314 = nil
            end
        end
    end

    local function u63(a1)
        -- Line: 293
        -- upvalues: u49 (ref), u62 (val), SplashScreenManager (upval), u244 (ref), u222 (ref)
        -- upvalues: ExperienceLoadingScript (upval)
        -- types: a1: number
        u49 = false
        u62()
        SplashScreenManager.initialize(a1 / 2, game:GetFastInt("FPSAwareSplashScreenTimeout"), a1)

        SplashScreenManager.addStatusChangeListener(function(a1) -- Line: 299; upvalues: u49 (upval), u244 (upval)
            if a1 and u244 then
                u244()
            end
        end)

        u222.Enabled = true
        local LoadingScreen3D = require(ExperienceLoadingScript.LoadingScreen3D)
        LoadingScreen3D.Parent = u222
    end

    local function v3() -- Line: 312; upvalues: Players (upval)
        if Players.CharacterAutoLoads then
            local LocalPlayer = Players.LocalPlayer

            if not LocalPlayer then
                Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

                LocalPlayer = Players.LocalPlayer
            end

            if not LocalPlayer.Character then
                LocalPlayer.CharacterAdded:Wait()
            end
        end
    end

    local function v4()
        -- Line: 325
        -- upvalues: game_2 (upval), FFlagLoadingScreenControlMilestones (upval), u308 (ref)
        -- upvalues: LoadingScreenMilestones (upval), FFlagLoadingScreenRatingBadge (upval), u42 (ref), Players (upval)
        -- upvalues: u50 (ref), u244 (ref)
        if not game_2:IsLoaded() then
            local u42_2 = nil
            u42_2 = (game_2.Loaded:Connect(function()
                -- Line: 340
                -- upvalues: u42_2 (ref), FFlagLoadingScreenControlMilestones (upval), u308 (upval)
                -- upvalues: LoadingScreenMilestones (upval), FFlagLoadingScreenRatingBadge (upval), u42 (upval)
                -- upvalues: Players (upval), u50 (upval), u244 (upval)
                u42_2:Disconnect()

                u42_2 = nil

                if FFlagLoadingScreenControlMilestones and u308 then
                    u308.dismissRequested(LoadingScreenMilestones.DismissSource.NormalReady)
                end

                if FFlagLoadingScreenRatingBadge and u42 then
                    u42.controller.setLoadingReady()
                end

                if Players.CharacterAutoLoads then
                    local LocalPlayer = Players.LocalPlayer

                    if not LocalPlayer then
                        Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

                        LocalPlayer = Players.LocalPlayer
                    end

                    if not LocalPlayer.Character then
                        LocalPlayer.CharacterAdded:Wait()
                    end
                end

                u50 = true

                if u244 then
                    u244()
                end
            end))

            return
        end

        if FFlagLoadingScreenControlMilestones and u308 then
            u308.dismissRequested(LoadingScreenMilestones.DismissSource.NormalReady)
        end

        if FFlagLoadingScreenRatingBadge and u42 then
            u42.controller.setLoadingReady()
        end

        if Players.CharacterAutoLoads then
            local LocalPlayer = Players.LocalPlayer

            if not LocalPlayer then
                Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

                LocalPlayer = Players.LocalPlayer
            end

            if not LocalPlayer.Character then
                LocalPlayer.CharacterAdded:Wait()
            end
        end

        u50 = true

        if not u244 then
            return
        end

        u244()
    end

    if not VRService.VREnabled and not IsVRAppBuild() then
        if not isTiltLoadingScreenEnabled() then
            (VRService:GetPropertyChangedSignal("VREnabled")):Connect(function()
                -- Line: 456
                -- upvalues: VRService (upval), FFlagLoadingScreenControlMilestones (upval), u308 (ref)
                -- upvalues: AbortReason (upval), FFlagLoadingScreenRatingBadge (upval), u42 (ref), u234 (ref)
                -- upvalues: u43 (ref), u63 (val), a2 (val)
                if VRService.VREnabled then
                    if FFlagLoadingScreenControlMilestones and u308 then
                        u308.abort(AbortReason.VRHandoff)
                    end

                    if FFlagLoadingScreenRatingBadge then
                        local u10 = u42
                        u42 = nil

                        if u10 then
                            u234 = nil
                            local u13 = nil
                            local u14 = true

                            local function destroy()
                                -- Line: 185
                                -- upvalues: u43 (upval), u14 (val), u10 (val), u13 (ref)
                                if u43 then
                                    u43()

                                    u43 = nil
                                end

                                if not u14 then
                                    u10.controller.destroy()
                                else
                                    u10.controller.abort()
                                end

                                u10.destroy()

                                if u13 then
                                    u13.destroy()
                                end
                            end

                            local function isCarried(a1) -- Line: 200
                                local v1 = true

                                if a1 ~= "WaitingForPresentation" then
                                    v1 = a1 == "Displaying"
                                end

                                return v1
                            end

                            if u43 then
                                u43()

                                u43 = nil
                            end

                            u10.controller.abort()
                            u10.destroy()

                            if u13 then
                                u13.destroy()
                            end
                        end
                    end

                    u63(a2)
                end
            end)

            if FFlagLoadingScreenControlMilestones and not ReplicatedFirst:IsDefaultLoadingGuiRemoved() then
                u308 = LoadingScreenMilestones.start({
                    holdEnabled = false,
                    page = LoadingScreenMilestones.Page.LoadingScreenView,
                    reducedMotion = UserSettings():GetService("UserGameSettings").ReducedMotion,
                })
            end

            u314 = v2(a1)
            u320 = false

            function allowRatingDismiss() -- Line: 480; upvalues: u42 (ref), u320 (ref), u244 (ref)
                if not u42 then
                    return
                end

                u320 = true
                task.spawn(function() -- Line: 486; upvalues: u244 (upval)
                    if u244 then
                        u244()
                    end
                end)
            end

            function u244()
                -- Line: 494
                -- upvalues: VRService (upval), u49 (ref), settingsProxy (upval)
                -- upvalues: FFlagLoadingScreenSharedUniverseId (upval), u234 (ref), u241 (ref), u222 (ref)
                -- upvalues: ReplicatedFirst (upval), LoggingProtocol (upval), u50 (ref), u51 (ref)
                -- upvalues: FFlagTiltLoadingScreenDismissOnLoaded (upval), u243 (ref), u55 (ref)
                -- upvalues: FFlagLoadingScreenRatingBadge (upval), u42 (ref), u314 (ref), u320 (ref)
                -- upvalues: allowRatingDismiss (val), u62 (val), destroyRatingDisplay (val)
                if VRService.VREnabled then
                    if not u49
                        and settingsProxy().Rendering.QualityLevel
                            == Enum.QualityLevel.Automatic then
                        return
                    end

                    if FFlagLoadingScreenSharedUniverseId then
                        if u234 then
                            u234.destroy()

                            u234 = nil
                        end

                        if u241 then
                            u241.destroy()

                            u241 = nil
                        end
                    end

                    if u222 then
                        u222.Enabled = false
                        u222:Destroy()

                        u222 = nil
                    end

                    ReplicatedFirst:SetDefaultLoadingGuiRemoved()
                    LoggingProtocol.default:logEventOnce("first_experience_interactive")

                    return
                end

                if not u50 and not u51 then
                    return
                end

                if FFlagTiltLoadingScreenDismissOnLoaded and u243 and not u55 then
                    return
                end

                if FFlagLoadingScreenRatingBadge and u42 and u314 and not u320 then
                    u42.requestDismiss(allowRatingDismiss)
                    return
                end

                u62()

                if FFlagLoadingScreenRatingBadge then
                    destroyRatingDisplay(false)
                end

                if FFlagLoadingScreenSharedUniverseId then
                    if u234 then
                        u234.destroy()

                        u234 = nil
                    end

                    if u241 then
                        u241.destroy()

                        u241 = nil
                    end
                end

                if u222 then
                    u222.Enabled = false
                    u222:Destroy()

                    u222 = nil
                end

                ReplicatedFirst:SetDefaultLoadingGuiRemoved()
                LoggingProtocol.default:logEventOnce("first_experience_interactive")
            end

            ReplicatedFirst.FinishedReplicating:Connect(v4)

            if ReplicatedFirst:IsFinishedReplicating() then
                v4()
            end

            ReplicatedFirst.RemoveDefaultLoadingGuiSignal:Connect(function()
                -- Line: 546
                -- upvalues: FFlagLoadingScreenControlMilestones (upval), u308 (ref), LoadingScreenMilestones (upval)
                -- upvalues: u51 (ref), u244 (ref)
                if FFlagLoadingScreenControlMilestones and u308 then
                    u308.dismissRequested(LoadingScreenMilestones.DismissSource.DeveloperOverride)
                end

                u51 = true

                if u244 then
                    u244()
                end
            end)

            if ReplicatedFirst:IsDefaultLoadingGuiRemoved() then
                if FFlagLoadingScreenControlMilestones and u308 then
                    u308.dismissRequested(LoadingScreenMilestones.DismissSource.DeveloperOverride)
                end

                u51 = true

                if u244 then
                    u244()
                end
            end

            return
        end

        if ReplicatedFirst:IsDefaultLoadingGuiRemoved() then
            if FFlagLoadingScreenSharedUniverseId then
                if u234 then
                    u234.destroy()

                    u234 = nil
                end

                if u241 then
                    u241.destroy()

                    u241 = nil
                end
            end

            if u222 then
                u222.Enabled = false
                u222:Destroy()

                u222 = nil
            end

            ReplicatedFirst:SetDefaultLoadingGuiRemoved()
            LoggingProtocol.default:logEventOnce("first_experience_interactive")

            return
        end

        local u101 = nil
        local u210 = true

        local function cleanUpTilt() -- Line: 372; upvalues: u210 (ref), u101 (ref), u222 (ref)
            u210 = false

            if u101 then
                u101:Disconnect()

                u101 = nil
            end

            if u222 then
                u222.Enabled = false
                u222:Destroy()

                u222 = nil
            end
        end

        local u121 = nil

        if FFlagLoadingScreenMilestones then
            u121 = LoadingScreenMilestones.start({
                page = LoadingScreenMilestones.Page.TiltLoadingScreen,
                holdEnabled = FFlagTiltLoadingScreenEnterExitHold,
                reducedMotion = UserSettings():GetService("UserGameSettings").ReducedMotion,
            })
        end

        local function v5()
            -- Line: 388
            -- upvalues: FFlagTiltLoadingScreenDismissOnLoaded (upval), u55 (ref), u244 (ref), u210 (ref), u101 (ref)
            -- upvalues: u222 (ref)
            if FFlagTiltLoadingScreenDismissOnLoaded then
                u55 = true

                if not u244 then
                    return
                end

                u244()

                return
            end

            u210 = false

            if u101 then
                u101:Disconnect()

                u101 = nil
            end

            if u222 then
                u222.Enabled = false
                u222:Destroy()

                u222 = nil
            end
        end

        local getUniverseId = if not FFlagLoadingScreenSharedUniverseId then
            nil
        else
            if not u241 then nil else u241.getUniverseId
        local u151 = mountTiltLoadingScreen(a1, v5, u121, getUniverseId)

        if FFlagTiltLoadingScreenDismissOnLoaded then
            function u243()
                -- Line: 405
                -- upvalues: FFlagLoadingScreenMilestones (upval), u121 (ref), u151 (val), u210 (ref), u101 (ref)
                -- upvalues: u222 (ref)
                if FFlagLoadingScreenMilestones and u121 then
                    u121.complete()
                end

                u151()

                u210 = false

                if u101 then
                    u101:Disconnect()

                    u101 = nil
                end

                if u222 then
                    u222.Enabled = false
                    u222:Destroy()

                    u222 = nil
                end
            end
        end

        local function transitionToVR()
            -- Line: 415
            -- upvalues: u210 (ref), FFlagLoadingScreenMilestones (upval), u121 (ref), AbortReason (upval), u101 (ref)
            -- upvalues: u222 (ref), u151 (val), FFlagLoadingScreenSharedUniverseId (upval), u234 (ref), u241 (ref)
            -- upvalues: FFlagTiltLoadingScreenDismissOnLoaded (upval), u243 (ref), u244 (ref), u156 (upval), a1 (val)
            -- upvalues: a2 (val)
            if not u210 then
                return
            end

            if FFlagLoadingScreenMilestones and u121 then
                u121.abort(AbortReason.VRHandoff)
            end

            u210 = false

            if u101 then
                u101:Disconnect()

                u101 = nil
            end

            if u222 then
                u222.Enabled = false
                u222:Destroy()

                u222 = nil
            end

            u151()

            if FFlagLoadingScreenSharedUniverseId then
                if u234 then
                    u234.destroy()

                    u234 = nil
                end

                if u241 then
                    u241.destroy()

                    u241 = nil
                end
            end

            if FFlagTiltLoadingScreenDismissOnLoaded then
                u243 = nil
                u244 = nil
            end

            u156(a1, a2)
        end

        u101 = (VRService:GetPropertyChangedSignal("VREnabled")):Connect(function()
            -- Line: 434
            -- upvalues: VRService (upval), u210 (ref), FFlagLoadingScreenMilestones (upval), u121 (ref)
            -- upvalues: AbortReason (upval), u101 (ref), u222 (ref), u151 (val)
            -- upvalues: FFlagLoadingScreenSharedUniverseId (upval), u234 (ref), u241 (ref)
            -- upvalues: FFlagTiltLoadingScreenDismissOnLoaded (upval), u243 (ref), u244 (ref), u156 (upval), a1 (val)
            -- upvalues: a2 (val)
            if VRService.VREnabled then
                if not u210 then
                    return
                end

                if FFlagLoadingScreenMilestones and u121 then
                    u121.abort(AbortReason.VRHandoff)
                end

                u210 = false

                if u101 then
                    u101:Disconnect()

                    u101 = nil
                end

                if u222 then
                    u222.Enabled = false
                    u222:Destroy()

                    u222 = nil
                end

                u151()

                if FFlagLoadingScreenSharedUniverseId then
                    if u234 then
                        u234.destroy()

                        u234 = nil
                    end

                    if u241 then
                        u241.destroy()

                        u241 = nil
                    end
                end

                if FFlagTiltLoadingScreenDismissOnLoaded then
                    u243 = nil
                    u244 = nil
                end

                u156(a1, a2)
            end
        end)

        if VRService.VREnabled and u210 then
            if FFlagLoadingScreenMilestones and u121 then
                u121.abort(AbortReason.VRHandoff)
            end

            u210 = false

            if u101 then
                u101:Disconnect()

                u101 = nil
            end

            if u222 then
                u222.Enabled = false
                u222:Destroy()

                u222 = nil
            end

            u151()

            if FFlagLoadingScreenSharedUniverseId then
                if u234 then
                    u234.destroy()

                    u234 = nil
                end

                if u241 then
                    u241.destroy()

                    u241 = nil
                end
            end

            if FFlagTiltLoadingScreenDismissOnLoaded then
                u243 = nil
                u244 = nil
            end

            u156(a1, a2)
        end

        if u210 then
            RunService.Heartbeat:Wait()

            if u210 then
                u222.Enabled = false
            end
        end

        if FFlagTiltLoadingScreenDismissOnLoaded and u210 then
            u320 = false

            function allowRatingDismiss() -- Line: 480; upvalues: u42 (ref), u320 (ref), u244 (ref)
                if not u42 then
                    return
                end

                u320 = true
                task.spawn(function() -- Line: 486; upvalues: u244 (upval)
                    if u244 then
                        u244()
                    end
                end)
            end

            function u244()
                -- Line: 494
                -- upvalues: VRService (upval), u49 (ref), settingsProxy (upval)
                -- upvalues: FFlagLoadingScreenSharedUniverseId (upval), u234 (ref), u241 (ref), u222 (ref)
                -- upvalues: ReplicatedFirst (upval), LoggingProtocol (upval), u50 (ref), u51 (ref)
                -- upvalues: FFlagTiltLoadingScreenDismissOnLoaded (upval), u243 (ref), u55 (ref)
                -- upvalues: FFlagLoadingScreenRatingBadge (upval), u42 (ref), u314 (ref), u320 (ref)
                -- upvalues: allowRatingDismiss (val), u62 (val), destroyRatingDisplay (val)
                if VRService.VREnabled then
                    if not u49
                        and settingsProxy().Rendering.QualityLevel
                            == Enum.QualityLevel.Automatic then
                        return
                    end

                    if FFlagLoadingScreenSharedUniverseId then
                        if u234 then
                            u234.destroy()

                            u234 = nil
                        end

                        if u241 then
                            u241.destroy()

                            u241 = nil
                        end
                    end

                    if u222 then
                        u222.Enabled = false
                        u222:Destroy()

                        u222 = nil
                    end

                    ReplicatedFirst:SetDefaultLoadingGuiRemoved()
                    LoggingProtocol.default:logEventOnce("first_experience_interactive")

                    return
                end

                if not u50 and not u51 then
                    return
                end

                if FFlagTiltLoadingScreenDismissOnLoaded and u243 and not u55 then
                    return
                end

                if FFlagLoadingScreenRatingBadge and u42 and u314 and not u320 then
                    u42.requestDismiss(allowRatingDismiss)
                    return
                end

                u62()

                if FFlagLoadingScreenRatingBadge then
                    destroyRatingDisplay(false)
                end

                if FFlagLoadingScreenSharedUniverseId then
                    if u234 then
                        u234.destroy()

                        u234 = nil
                    end

                    if u241 then
                        u241.destroy()

                        u241 = nil
                    end
                end

                if u222 then
                    u222.Enabled = false
                    u222:Destroy()

                    u222 = nil
                end

                ReplicatedFirst:SetDefaultLoadingGuiRemoved()
                LoggingProtocol.default:logEventOnce("first_experience_interactive")
            end

            ReplicatedFirst.FinishedReplicating:Connect(v4)

            if ReplicatedFirst:IsFinishedReplicating() then
                v4()
            end

            ReplicatedFirst.RemoveDefaultLoadingGuiSignal:Connect(function()
                -- Line: 546
                -- upvalues: FFlagLoadingScreenControlMilestones (upval), u308 (ref), LoadingScreenMilestones (upval)
                -- upvalues: u51 (ref), u244 (ref)
                if FFlagLoadingScreenControlMilestones and u308 then
                    u308.dismissRequested(LoadingScreenMilestones.DismissSource.DeveloperOverride)
                end

                u51 = true

                if u244 then
                    u244()
                end
            end)

            if ReplicatedFirst:IsDefaultLoadingGuiRemoved() then
                if FFlagLoadingScreenControlMilestones and u308 then
                    u308.dismissRequested(LoadingScreenMilestones.DismissSource.DeveloperOverride)
                end

                u51 = true

                if u244 then
                    u244()
                end
            end

            return
        end

        return
    end

    u63(a2)

    u320 = false

    function allowRatingDismiss() -- Line: 480; upvalues: u42 (ref), u320 (ref), u244 (ref)
        if not u42 then
            return
        end

        u320 = true
        task.spawn(function() -- Line: 486; upvalues: u244 (upval)
            if u244 then
                u244()
            end
        end)
    end

    function u244()
        -- Line: 494
        -- upvalues: VRService (upval), u49 (ref), settingsProxy (upval), FFlagLoadingScreenSharedUniverseId (upval)
        -- upvalues: u234 (ref), u241 (ref), u222 (ref), ReplicatedFirst (upval), LoggingProtocol (upval), u50 (ref)
        -- upvalues: u51 (ref), FFlagTiltLoadingScreenDismissOnLoaded (upval), u243 (ref), u55 (ref)
        -- upvalues: FFlagLoadingScreenRatingBadge (upval), u42 (ref), u314 (ref), u320 (ref), allowRatingDismiss (val)
        -- upvalues: u62 (val), destroyRatingDisplay (val)
        if VRService.VREnabled then
            if not u49
                and settingsProxy().Rendering.QualityLevel == Enum.QualityLevel.Automatic then
                return
            end

            if FFlagLoadingScreenSharedUniverseId then
                if u234 then
                    u234.destroy()

                    u234 = nil
                end

                if u241 then
                    u241.destroy()

                    u241 = nil
                end
            end

            if u222 then
                u222.Enabled = false
                u222:Destroy()

                u222 = nil
            end

            ReplicatedFirst:SetDefaultLoadingGuiRemoved()
            LoggingProtocol.default:logEventOnce("first_experience_interactive")

            return
        end

        if not u50 and not u51 then
            return
        end

        if FFlagTiltLoadingScreenDismissOnLoaded and u243 and not u55 then
            return
        end

        if FFlagLoadingScreenRatingBadge and u42 and u314 and not u320 then
            u42.requestDismiss(allowRatingDismiss)
            return
        end

        u62()

        if FFlagLoadingScreenRatingBadge then
            destroyRatingDisplay(false)
        end

        if FFlagLoadingScreenSharedUniverseId then
            if u234 then
                u234.destroy()

                u234 = nil
            end

            if u241 then
                u241.destroy()

                u241 = nil
            end
        end

        if u222 then
            u222.Enabled = false
            u222:Destroy()

            u222 = nil
        end

        ReplicatedFirst:SetDefaultLoadingGuiRemoved()
        LoggingProtocol.default:logEventOnce("first_experience_interactive")
    end

    ReplicatedFirst.FinishedReplicating:Connect(v4)

    if ReplicatedFirst:IsFinishedReplicating() then
        v4()
    end

    ReplicatedFirst.RemoveDefaultLoadingGuiSignal:Connect(function()
        -- Line: 546
        -- upvalues: FFlagLoadingScreenControlMilestones (upval), u308 (ref), LoadingScreenMilestones (upval), u51 (ref)
        -- upvalues: u244 (ref)
        if FFlagLoadingScreenControlMilestones and u308 then
            u308.dismissRequested(LoadingScreenMilestones.DismissSource.DeveloperOverride)
        end

        u51 = true

        if u244 then
            u244()
        end
    end)

    if ReplicatedFirst:IsDefaultLoadingGuiRemoved() then
        if FFlagLoadingScreenControlMilestones and u308 then
            u308.dismissRequested(LoadingScreenMilestones.DismissSource.DeveloperOverride)
        end

        u51 = true

        if u244 then
            u244()
        end
    end
end

return u156