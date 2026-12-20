-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.TiltLoadingScreen.Hooks.useExperienceLoadingLifecycle
-- Decompile time: 49.46 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local React = require(Parent.React)
local Motion = require(Parent.Motion)
local Constants = require(script.Parent.Parent.Constants)
local shouldHoldForExit = require(script.Parent.Parent.shouldHoldForExit)
local FFlagLoadingScreenMilestones = require(Parent.SharedFlags).FFlagLoadingScreenMilestones
local FFlagTiltLoadingScreenDismissOnLoaded = require(Parent.SharedFlags).FFlagTiltLoadingScreenDismissOnLoaded
local FFlagLoadingScreenRatingBadge = require(Parent.SharedFlags).FFlagLoadingScreenRatingBadge
local Players = require(Parent.MockableProxyServices).Players
local ReplicatedFirst = require(Parent.MockableProxyServices).ReplicatedFirst
local game = require(Parent.MockableProxyServices).game
local UserGameSettings = UserSettings():GetService("UserGameSettings")

require(ProgressLoading.LoadingScreenMilestones.Types)
require(ProgressLoading.RatingDisplay.RatingDisplayTypes)

local ANIMATION = Constants.ANIMATION
local u70 = Motion.createState(
    {reveal = 1},
    {default = Motion.transition({duration = ANIMATION.chromeFadeIn})}
)
local u78 = Motion.createState(
    {reveal = 0},
    {default = Motion.transition({duration = ANIMATION.closeDur})}
)
local Constants_2 = require(ProgressLoading.LoadingScreenMilestones.Constants)
local AbortReason = Constants_2.AbortReason
local Milestone = Constants_2.Milestone
local DismissSource = Constants_2.DismissSource

return function(a1, a2, a3, a4)
    -- Line: 44
    -- upvalues: FFlagLoadingScreenMilestones (val), React (val), FFlagLoadingScreenRatingBadge (val)
    -- upvalues: ReplicatedFirst (val), Motion (val), u70 (val), Milestone (val), u78 (val)
    -- upvalues: FFlagTiltLoadingScreenDismissOnLoaded (val), UserGameSettings (val), ANIMATION (val)
    -- upvalues: shouldHoldForExit (val), Players (val), DismissSource (val), game (val), AbortReason (val)
    -- types: a1: boolean, a3: function?
    local u9 = if not FFlagLoadingScreenMilestones then nil else React.useRef(a2)
    local u16 = if not FFlagLoadingScreenRatingBadge then nil else React.useRef(a4)

    if u16 then
        u16.current = a4
    end

    local u25, u26 = React.useState(function() -- Line: 55; upvalues: a1 (val), ReplicatedFirst (upval)
        if not a1 then
            return true
        end

        return not ReplicatedFirst:IsDefaultLoadingGuiRemoved()
    end)
    local v1, u31 = React.useState(false)
    local v2, v3 = Motion.useMotion(u70)
    local v4 = React.useRef(v2.reveal)
    local u44 = React.useRef(v3)
    u44.current = v3
    local u51 = React.useRef(a3)
    u51.current = a3
    local u55 = React.useRef(nil)
    local v5 = React.useCallback(
        function() -- Line: 69; upvalues: u55 (val)
            if u55.current then
                u55.current()
            end
        end,
        {}
    )
    local v6 = {a1}

    React.useEffect(
        function()
            -- Line: 75
            -- upvalues: a1 (val), u9 (val), FFlagLoadingScreenMilestones (upval), Milestone (upval), u25 (val)
            -- upvalues: FFlagLoadingScreenRatingBadge (upval), u31 (val), u44 (val), u78 (upval)
            -- upvalues: FFlagTiltLoadingScreenDismissOnLoaded (upval), ReplicatedFirst (upval), u26 (val), u51 (val)
            -- upvalues: UserGameSettings (upval), ANIMATION (upval), u16 (val), u55 (val), shouldHoldForExit (upval)
            -- upvalues: Players (upval), DismissSource (upval), game (upval), AbortReason (upval)
            if not a1 then
                return
            end

            local current = if not u9 then nil else u9.current

            if FFlagLoadingScreenMilestones and current then
                current.record(Milestone.ScreenVisible)
            end

            local u11 = {}
            local u12 = false
            local u13 = false
            local u14 = nil
            local u124 = nil
            local u16_2 = nil
            local u17 = false
            local u18 = false
            local u19 = u25

            local function startDismiss()
                -- Line: 94
                -- upvalues: FFlagLoadingScreenRatingBadge (upval), u13 (ref), u12 (ref)
                -- upvalues: FFlagLoadingScreenMilestones (upval), current (val), Milestone (upval), u31 (upval)
                -- upvalues: u14 (ref), u44 (upval), u78 (upval), FFlagTiltLoadingScreenDismissOnLoaded (upval)
                -- upvalues: ReplicatedFirst (upval), u26 (upval), u51 (upval), UserGameSettings (upval)
                -- upvalues: ANIMATION (upval)
                local fadeChrome

                if not FFlagLoadingScreenRatingBadge then
                    if FFlagLoadingScreenMilestones and current then
                        current.record(Milestone.DismissStarted)
                    end

                    u12 = true
                    u31(true)

                    function fadeChrome()
                        -- Line: 104
                        -- upvalues: u14 (upval), u13 (upval), u44 (upval), u78 (upval)
                        -- upvalues: FFlagLoadingScreenMilestones (upval), current (upval), Milestone (upval)
                        -- upvalues: FFlagTiltLoadingScreenDismissOnLoaded (upval), ReplicatedFirst (upval), u26 (upval)
                        -- upvalues: u51 (upval)
                        u14 = nil

                        if u13 then
                            return
                        end

                        u44.current(
                            u78,
                            {
                                onAnimationComplete = function(a1)
                                    -- Line: 110
                                    -- upvalues: u13 (upval), FFlagLoadingScreenMilestones (upval), current (upval)
                                    -- upvalues: Milestone (upval), FFlagTiltLoadingScreenDismissOnLoaded (upval)
                                    -- upvalues: ReplicatedFirst (upval), u26 (upval), u51 (upval)
                                    if a1 == true and not u13 then
                                        if FFlagLoadingScreenMilestones and current then
                                            current.record(Milestone.ScreenHidden)
                                        end

                                        if not FFlagTiltLoadingScreenDismissOnLoaded then
                                            ReplicatedFirst:SetDefaultLoadingGuiRemoved()
                                        end

                                        u26(false)

                                        if u51.current then
                                            u51.current()
                                        end
                                    end
                                end,
                            }
                        )
                    end

                    if UserGameSettings.ReducedMotion then
                        fadeChrome()
                        return
                    end

                    u14 = task.delay(ANIMATION.closeDur, fadeChrome)

                    return
                end

                if not u13 and not u12 then
                    if FFlagLoadingScreenMilestones and current then
                        current.record(Milestone.DismissStarted)
                    end

                    u12 = true
                    u31(true)

                    function fadeChrome()
                        -- Line: 104
                        -- upvalues: u14 (upval), u13 (upval), u44 (upval), u78 (upval)
                        -- upvalues: FFlagLoadingScreenMilestones (upval), current (upval), Milestone (upval)
                        -- upvalues: FFlagTiltLoadingScreenDismissOnLoaded (upval), ReplicatedFirst (upval), u26 (upval)
                        -- upvalues: u51 (upval)
                        u14 = nil

                        if u13 then
                            return
                        end

                        u44.current(
                            u78,
                            {
                                onAnimationComplete = function(a1)
                                    -- Line: 110
                                    -- upvalues: u13 (upval), FFlagLoadingScreenMilestones (upval), current (upval)
                                    -- upvalues: Milestone (upval), FFlagTiltLoadingScreenDismissOnLoaded (upval)
                                    -- upvalues: ReplicatedFirst (upval), u26 (upval), u51 (upval)
                                    if a1 == true and not u13 then
                                        if FFlagLoadingScreenMilestones and current then
                                            current.record(Milestone.ScreenHidden)
                                        end

                                        if not FFlagTiltLoadingScreenDismissOnLoaded then
                                            ReplicatedFirst:SetDefaultLoadingGuiRemoved()
                                        end

                                        u26(false)

                                        if u51.current then
                                            u51.current()
                                        end
                                    end
                                end,
                            }
                        )
                    end

                    if UserGameSettings.ReducedMotion then
                        fadeChrome()
                        return
                    end

                    u14 = task.delay(ANIMATION.closeDur, fadeChrome)
                end
            end

            local function doDismiss()
                -- Line: 135
                -- upvalues: u16 (upval), FFlagLoadingScreenRatingBadge (upval), u19 (val), startDismiss (val)
                local current = if not u16 then nil else u16.current

                if FFlagLoadingScreenRatingBadge and u19 and current then
                    current.requestDismiss(startDismiss)
                    return
                end

                startDismiss()
            end

            function u55.current()
                -- Line: 144
                -- upvalues: u13 (ref), u12 (ref), shouldHoldForExit (upval), UserGameSettings (upval), u17 (ref)
                -- upvalues: u18 (ref), u16 (upval), FFlagLoadingScreenRatingBadge (upval), u19 (val)
                -- upvalues: startDismiss (val), u16_2 (ref), ANIMATION (upval), FFlagLoadingScreenMilestones (upval)
                -- upvalues: current (val), Milestone (upval)
                if not u13 and not u12 then
                    if shouldHoldForExit(UserGameSettings.ReducedMotion) then
                        u16_2 = task.delay(
                            ANIMATION.enterExitHold,
                            function()
                                -- Line: 155
                                -- upvalues: u16_2 (upval), u13 (upval), u12 (upval), u17 (upval)
                                -- upvalues: FFlagLoadingScreenMilestones (upval), current (upval), Milestone (upval)
                                -- upvalues: u18 (upval), u16 (upval), FFlagLoadingScreenRatingBadge (upval)
                                -- upvalues: u19 (upval), startDismiss (upval)
                                u16_2 = nil

                                if not u13 and not u12 then
                                    u17 = true

                                    if FFlagLoadingScreenMilestones and current then
                                        current.record(Milestone.DismissGateReleased)
                                    end

                                    if u18 then
                                        local current_2 = if not u16 then nil else u16.current

                                        if FFlagLoadingScreenRatingBadge and u19 and current_2 then
                                            current_2.requestDismiss(startDismiss)
                                            return
                                        end

                                        startDismiss()
                                    end
                                end
                            end
                        )
                        return
                    end

                    u17 = true

                    if u18 then
                        local current_2 = if not u16 then nil else u16.current

                        if FFlagLoadingScreenRatingBadge and u19 and current_2 then
                            current_2.requestDismiss(startDismiss)
                            return
                        end

                        startDismiss()
                    end
                end
            end

            local function dismiss()
                -- Line: 170
                -- upvalues: u12 (ref), shouldHoldForExit (upval), UserGameSettings (upval), u16 (upval)
                -- upvalues: FFlagLoadingScreenRatingBadge (upval), u19 (val), startDismiss (val), u17 (ref), u18 (ref)
                if u12 then
                    return
                end

                if not shouldHoldForExit(UserGameSettings.ReducedMotion) then
                    local current = if not u16 then nil else u16.current

                    if FFlagLoadingScreenRatingBadge and u19 and current then
                        current.requestDismiss(startDismiss)
                        return
                    end

                    startDismiss()

                    return
                end

                if not u17 then
                    u18 = true
                    return
                end

                local current_2 = if not u16 then nil else u16.current

                if FFlagLoadingScreenRatingBadge and u19 and current_2 then
                    current_2.requestDismiss(startDismiss)
                    return
                end

                startDismiss()
            end

            local function waitForCharacterAndDismiss()
                -- Line: 187
                -- upvalues: u124 (ref), Players (upval), u13 (ref), FFlagLoadingScreenMilestones (upval), current (val)
                -- upvalues: DismissSource (upval), u12 (ref), shouldHoldForExit (upval), UserGameSettings (upval)
                -- upvalues: u16 (upval), FFlagLoadingScreenRatingBadge (upval), u19 (val), startDismiss (val)
                -- upvalues: u17 (ref), u18 (ref)
                if u124 then
                    return
                end

                u124 = task.spawn(function()
                    -- Line: 191
                    -- upvalues: Players (upval), u124 (upval), u13 (upval), FFlagLoadingScreenMilestones (upval)
                    -- upvalues: current (upval), DismissSource (upval), u12 (upval), shouldHoldForExit (upval)
                    -- upvalues: UserGameSettings (upval), u16 (upval), FFlagLoadingScreenRatingBadge (upval)
                    -- upvalues: u19 (upval), startDismiss (upval), u17 (upval), u18 (upval)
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

                    u124 = nil

                    if u13 then
                        return
                    end

                    if FFlagLoadingScreenMilestones and current then
                        current.dismissRequested(DismissSource.NormalReady)
                    end

                    if u12 then
                        return
                    end

                    if not shouldHoldForExit(UserGameSettings.ReducedMotion) then
                        local current_2 = if not u16 then nil else u16.current

                        if FFlagLoadingScreenRatingBadge and u19 and current_2 then
                            current_2.requestDismiss(startDismiss)
                            return
                        end

                        startDismiss()

                        return
                    end

                    if not u17 then
                        u18 = true
                        return
                    end

                    local current_3 = if not u16 then nil else u16.current

                    if FFlagLoadingScreenRatingBadge and u19 and current_3 then
                        current_3.requestDismiss(startDismiss)
                        return
                    end

                    startDismiss()
                end)
            end

            if not FFlagTiltLoadingScreenDismissOnLoaded then
                table.insert(
                    u11,
                    (ReplicatedFirst.FinishedReplicating:Connect(function()
                        -- Line: 213
                        -- upvalues: game (upval), u124 (ref), Players (upval), u13 (ref)
                        -- upvalues: FFlagLoadingScreenMilestones (upval), current (val), DismissSource (upval)
                        -- upvalues: u12 (ref), shouldHoldForExit (upval), UserGameSettings (upval), u16 (upval)
                        -- upvalues: FFlagLoadingScreenRatingBadge (upval), u19 (val), startDismiss (val), u17 (ref)
                        -- upvalues: u18 (ref), u11 (val)
                        if game:IsLoaded() then
                            if u124 then
                                return
                            end

                            u124 = task.spawn(function()
                                -- Line: 191
                                -- upvalues: Players (upval), u124 (upval), u13 (upval)
                                -- upvalues: FFlagLoadingScreenMilestones (upval), current (upval)
                                -- upvalues: DismissSource (upval), u12 (upval), shouldHoldForExit (upval)
                                -- upvalues: UserGameSettings (upval), u16 (upval)
                                -- upvalues: FFlagLoadingScreenRatingBadge (upval), u19 (upval), startDismiss (upval)
                                -- upvalues: u17 (upval), u18 (upval)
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

                                u124 = nil

                                if u13 then
                                    return
                                end

                                if FFlagLoadingScreenMilestones and current then
                                    current.dismissRequested(DismissSource.NormalReady)
                                end

                                if u12 then
                                    return
                                end

                                if not shouldHoldForExit(UserGameSettings.ReducedMotion) then
                                    local current_2 = if not u16 then nil else u16.current

                                    if FFlagLoadingScreenRatingBadge and u19 and current_2 then
                                        current_2.requestDismiss(startDismiss)
                                        return
                                    end

                                    startDismiss()

                                    return
                                end

                                if not u17 then
                                    u18 = true
                                    return
                                end

                                local current_3 = if not u16 then nil else u16.current

                                if FFlagLoadingScreenRatingBadge and u19 and current_3 then
                                    current_3.requestDismiss(startDismiss)
                                    return
                                end

                                startDismiss()
                            end)

                            return
                        end

                        local u8 = nil
                        u8 = (game.Loaded:Connect(function()
                            -- Line: 218
                            -- upvalues: u8 (ref), u124 (upval), Players (upval), u13 (upval)
                            -- upvalues: FFlagLoadingScreenMilestones (upval), current (upval), DismissSource (upval)
                            -- upvalues: u12 (upval), shouldHoldForExit (upval), UserGameSettings (upval), u16 (upval)
                            -- upvalues: FFlagLoadingScreenRatingBadge (upval), u19 (upval), startDismiss (upval)
                            -- upvalues: u17 (upval), u18 (upval)
                            u8:Disconnect()

                            if u124 then
                                return
                            end

                            u124 = task.spawn(function()
                                -- Line: 191
                                -- upvalues: Players (upval), u124 (upval), u13 (upval)
                                -- upvalues: FFlagLoadingScreenMilestones (upval), current (upval)
                                -- upvalues: DismissSource (upval), u12 (upval), shouldHoldForExit (upval)
                                -- upvalues: UserGameSettings (upval), u16 (upval)
                                -- upvalues: FFlagLoadingScreenRatingBadge (upval), u19 (upval), startDismiss (upval)
                                -- upvalues: u17 (upval), u18 (upval)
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

                                u124 = nil

                                if u13 then
                                    return
                                end

                                if FFlagLoadingScreenMilestones and current then
                                    current.dismissRequested(DismissSource.NormalReady)
                                end

                                if u12 then
                                    return
                                end

                                if not shouldHoldForExit(UserGameSettings.ReducedMotion) then
                                    local current_2 = if not u16 then nil else u16.current

                                    if FFlagLoadingScreenRatingBadge and u19 and current_2 then
                                        current_2.requestDismiss(startDismiss)
                                        return
                                    end

                                    startDismiss()

                                    return
                                end

                                if not u17 then
                                    u18 = true
                                    return
                                end

                                local current_3 = if not u16 then nil else u16.current

                                if FFlagLoadingScreenRatingBadge and u19 and current_3 then
                                    current_3.requestDismiss(startDismiss)
                                    return
                                end

                                startDismiss()
                            end)
                        end))

                        table.insert(u11, u8)
                    end))
                )
            else
                table.insert(
                    u11,
                    (game.Loaded:Connect(function()
                        -- Line: 226
                        -- upvalues: FFlagLoadingScreenMilestones (upval), current (val), DismissSource (upval)
                        -- upvalues: u12 (ref), shouldHoldForExit (upval), UserGameSettings (upval), u16 (upval)
                        -- upvalues: FFlagLoadingScreenRatingBadge (upval), u19 (val), startDismiss (val), u17 (ref)
                        -- upvalues: u18 (ref)
                        if FFlagLoadingScreenMilestones and current then
                            current.dismissRequested(DismissSource.NormalReady)
                        end

                        if u12 then
                            return
                        end

                        if not shouldHoldForExit(UserGameSettings.ReducedMotion) then
                            local current_2 = if not u16 then nil else u16.current

                            if FFlagLoadingScreenRatingBadge and u19 and current_2 then
                                current_2.requestDismiss(startDismiss)
                                return
                            end

                            startDismiss()

                            return
                        end

                        if not u17 then
                            u18 = true
                            return
                        end

                        local current_3 = if not u16 then nil else u16.current

                        if FFlagLoadingScreenRatingBadge and u19 and current_3 then
                            current_3.requestDismiss(startDismiss)
                            return
                        end

                        startDismiss()
                    end))
                )
            end

            table.insert(
                u11,
                (ReplicatedFirst.RemoveDefaultLoadingGuiSignal:Connect(function()
                    -- Line: 240
                    -- upvalues: FFlagLoadingScreenMilestones (upval), current (val), DismissSource (upval), u12 (ref)
                    -- upvalues: shouldHoldForExit (upval), UserGameSettings (upval), u16 (upval)
                    -- upvalues: FFlagLoadingScreenRatingBadge (upval), u19 (val), startDismiss (val), u17 (ref)
                    -- upvalues: u18 (ref)
                    if FFlagLoadingScreenMilestones and current then
                        current.dismissRequested(DismissSource.DeveloperOverride)
                    end

                    if u12 then
                        return
                    end

                    if not shouldHoldForExit(UserGameSettings.ReducedMotion) then
                        local current_2 = if not u16 then nil else u16.current

                        if FFlagLoadingScreenRatingBadge and u19 and current_2 then
                            current_2.requestDismiss(startDismiss)
                            return
                        end

                        startDismiss()

                        return
                    end

                    if not u17 then
                        u18 = true
                        return
                    end

                    local current_3 = if not u16 then nil else u16.current

                    if FFlagLoadingScreenRatingBadge and u19 and current_3 then
                        current_3.requestDismiss(startDismiss)
                        return
                    end

                    startDismiss()
                end))
            )

            if not FFlagTiltLoadingScreenDismissOnLoaded then
                if ReplicatedFirst:IsFinishedReplicating() then
                    if not game:IsLoaded() then
                        local u125 = nil
                        u125 = (game.Loaded:Connect(function()
                            -- Line: 218
                            -- upvalues: u125 (ref), u124 (ref), Players (upval), u13 (ref)
                            -- upvalues: FFlagLoadingScreenMilestones (upval), current (val), DismissSource (upval)
                            -- upvalues: u12 (ref), shouldHoldForExit (upval), UserGameSettings (upval), u16 (upval)
                            -- upvalues: FFlagLoadingScreenRatingBadge (upval), u19 (val), startDismiss (val), u17 (ref)
                            -- upvalues: u18 (ref)
                            u125:Disconnect()

                            if u124 then
                                return
                            end

                            u124 = task.spawn(function()
                                -- Line: 191
                                -- upvalues: Players (upval), u124 (upval), u13 (upval)
                                -- upvalues: FFlagLoadingScreenMilestones (upval), current (upval)
                                -- upvalues: DismissSource (upval), u12 (upval), shouldHoldForExit (upval)
                                -- upvalues: UserGameSettings (upval), u16 (upval)
                                -- upvalues: FFlagLoadingScreenRatingBadge (upval), u19 (upval), startDismiss (upval)
                                -- upvalues: u17 (upval), u18 (upval)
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

                                u124 = nil

                                if u13 then
                                    return
                                end

                                if FFlagLoadingScreenMilestones and current then
                                    current.dismissRequested(DismissSource.NormalReady)
                                end

                                if u12 then
                                    return
                                end

                                if not shouldHoldForExit(UserGameSettings.ReducedMotion) then
                                    local current_2 = if not u16 then nil else u16.current

                                    if FFlagLoadingScreenRatingBadge and u19 and current_2 then
                                        current_2.requestDismiss(startDismiss)
                                        return
                                    end

                                    startDismiss()

                                    return
                                end

                                if not u17 then
                                    u18 = true
                                    return
                                end

                                local current_3 = if not u16 then nil else u16.current

                                if FFlagLoadingScreenRatingBadge and u19 and current_3 then
                                    current_3.requestDismiss(startDismiss)
                                    return
                                end

                                startDismiss()
                            end)
                        end))

                        table.insert(u11, u125)
                    elseif not u124 then
                        u124 = task.spawn(function()
                            -- Line: 191
                            -- upvalues: Players (upval), u124 (ref), u13 (ref), FFlagLoadingScreenMilestones (upval)
                            -- upvalues: current (val), DismissSource (upval), u12 (ref), shouldHoldForExit (upval)
                            -- upvalues: UserGameSettings (upval), u16 (upval), FFlagLoadingScreenRatingBadge (upval)
                            -- upvalues: u19 (val), startDismiss (val), u17 (ref), u18 (ref)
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

                            u124 = nil

                            if u13 then
                                return
                            end

                            if FFlagLoadingScreenMilestones and current then
                                current.dismissRequested(DismissSource.NormalReady)
                            end

                            if u12 then
                                return
                            end

                            if not shouldHoldForExit(UserGameSettings.ReducedMotion) then
                                local current_2 = if not u16 then nil else u16.current

                                if FFlagLoadingScreenRatingBadge and u19 and current_2 then
                                    current_2.requestDismiss(startDismiss)
                                    return
                                end

                                startDismiss()

                                return
                            end

                            if not u17 then
                                u18 = true
                                return
                            end

                            local current_3 = if not u16 then nil else u16.current

                            if FFlagLoadingScreenRatingBadge and u19 and current_3 then
                                current_3.requestDismiss(startDismiss)
                                return
                            end

                            startDismiss()
                        end)
                    end
                end
            elseif game:IsLoaded() then
                if FFlagLoadingScreenMilestones and current then
                    current.dismissRequested(DismissSource.NormalReady)
                end

                if not u12 then
                    if not shouldHoldForExit(UserGameSettings.ReducedMotion) then
                        local current_2 = if not u16 then nil else u16.current

                        if not FFlagLoadingScreenRatingBadge or not u19 or not current_2 then
                            startDismiss()
                        else
                            current_2.requestDismiss(startDismiss)
                        end
                    elseif not u17 then
                        u18 = true
                    else
                        local current_3 = if not u16 then nil else u16.current

                        if not FFlagLoadingScreenRatingBadge or not u19 or not current_3 then
                            startDismiss()
                        else
                            current_3.requestDismiss(startDismiss)
                        end
                    end
                end
            end

            if ReplicatedFirst:IsDefaultLoadingGuiRemoved() then
                if FFlagLoadingScreenMilestones and current then
                    current.dismissRequested(DismissSource.DeveloperOverride)
                end

                if not u12 then
                    if not shouldHoldForExit(UserGameSettings.ReducedMotion) then
                        local current_4 = if not u16 then nil else u16.current

                        if not FFlagLoadingScreenRatingBadge or not u19 or not current_4 then
                            startDismiss()
                        else
                            current_4.requestDismiss(startDismiss)
                        end
                    elseif not u17 then
                        u18 = true
                    else
                        local current_5 = if not u16 then nil else u16.current

                        if not FFlagLoadingScreenRatingBadge or not u19 or not current_5 then
                            startDismiss()
                        else
                            current_5.requestDismiss(startDismiss)
                        end
                    end
                end
            end

            return function()
                -- Line: 263
                -- upvalues: u13 (ref), FFlagLoadingScreenMilestones (upval), current (val), AbortReason (upval)
                -- upvalues: u55 (upval), u16_2 (ref), u14 (ref), u124 (ref), u11 (val)
                u13 = true

                if FFlagLoadingScreenMilestones and current then
                    current.abort(AbortReason.Unmounted)
                end

                u55.current = nil

                if u16_2 then
                    task.cancel(u16_2)
                end

                if u14 then
                    task.cancel(u14)
                end

                if u124 and coroutine.status(u124) ~= "dead" then
                    task.cancel(u124)
                end

                for i, j in u11 do
                    j:Disconnect()
                end
            end
        end,
        v6
    )

    return {
        isVisible = u25,
        isDismissing = v1,
        chromeReveal = v4.current,
        onEnterComplete = v5,
        milestones = if not u9 then nil else u9.current,
    }
end