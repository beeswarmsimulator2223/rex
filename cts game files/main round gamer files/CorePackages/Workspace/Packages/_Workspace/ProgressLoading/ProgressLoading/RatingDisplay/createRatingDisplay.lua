-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.RatingDisplay.createRatingDisplay
-- Decompile time: 25.94 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Signals = require(Parent.Signals)
local Constants = require(ProgressLoading.Constants)
local FIntGameJoinRatingPresentTimeoutMs = require(ProgressLoading.Flags.FIntGameJoinRatingPresentTimeoutMs)
local LoadingScreenTelemetry = require(ProgressLoading.LoadingScreenTelemetry)

require(script.Parent.RatingBadgeView)

local RatingDisplayOverlay = require(script.Parent.RatingDisplayOverlay)
require(script.Parent.RatingDisplayTypes)

local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local u50 = {}

function u50.observeAbsoluteSize(a1, a2) -- Line: 40; types: a1: userdata, a2: function
    a2(a1.AbsoluteSize)

    local u12 = (a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
        -- Line: 42
        -- upvalues: a2 (val), a1 (val)
        a2(a1.AbsoluteSize)
    end)

    return function() -- Line: 45; upvalues: u12 (val)
        u12:Disconnect()
    end
end

function u50.onNextFrame(a1) -- Line: 49; upvalues: RunService (val)
    RunService.Heartbeat:Once(a1)
end

function u50.animate(a1, a2) -- Line: 52; upvalues: RunService (val)
    local u2 = 0
    local u3 = nil
    u3 = (RunService.Heartbeat:Connect(function(a1_2) -- Line: 55; upvalues: u2 (ref), a1 (val), u3 (ref), a2 (val)
        u2 = u2 + a1_2
        local v1 = math.min(u2 / a1, 1)

        if v1 >= 1 then
            u3:Disconnect()
        end

        a2(v1)
    end))
end

local function measure(a1) -- Line: 66; types: a1: userdata
    return {position = a1.AbsolutePosition, size = a1.AbsoluteSize}
end

local function isOverlayPhase(a1) -- Line: 70
    local v1 = true

    if a1 ~= "WaitingForPresentation" then
        v1 = a1 == "Displaying"
    end

    return v1
end

return function(a1, a2)
    -- Line: 74
    -- upvalues: u50 (val), CoreGui (val), Signals (val), ReactRoblox (val), React (val), RatingDisplayOverlay (val)
    -- upvalues: FIntGameJoinRatingPresentTimeoutMs (val), LoadingScreenTelemetry (val), Constants (val)
    -- types: a1: table, a2: table?
    local controller = a1.controller
    local u4 = a2

    if not u4 then
        u4 = u50
    end

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "RatingDisplay"
    ScreenGui.DisplayOrder = a1.displayOrder
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.OnTopOfCoreBlur = true
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    local parent = a1.parent or CoreGui
    ScreenGui.Parent = parent
    local u21, u22 = Signals.createSignal(false)
    local u28 = u4.observeAbsoluteSize(
        ScreenGui,
        function(a1) -- Line: 89; upvalues: u22 (val)
            local v1 = true

            if not (a1.X <= 600) then
                v1 = a1.Y <= 600
            end

            u22(v1)
        end
    )
    local Card, Card_2 = Signals.createSignal("Card")
    local u34 = {}
    local u35 = {}
    local u36 = nil
    local u37 = false
    local u38 = false
    local u39 = nil
    local u40 = {}
    local u44, u45 = Signals.createSignal(false)
    local u46 = nil
    local u47 = nil
    local u48 = nil
    local u52, u53 = Signals.createSignal(0)
    local u54 = false
    local u55 = 0
    local u56 = false

    local function placeHolder() -- Line: 114; upvalues: u46 (ref), u37 (ref), u39 (ref), ScreenGui (val), u44 (val)
        local v1 = u46

        if not u37 and v1 then
            local v2

            if u39 then
                local instance = u39.instance
                v2 = {position = instance.AbsolutePosition, size = instance.AbsoluteSize}
                local v3 = v2.position - ScreenGui.AbsolutePosition + v2.size / 2
                v1.Position = UDim2.fromOffset(v3.X, v3.Y)
            end

            v2 = true

            if u39 == nil then
                v2 = u44(false)
            end

            v1.Visible = v2
        end
    end

    local function disconnectSlot() -- Line: 129; upvalues: u40 (val)
        for i, j in u40 do
            j:Disconnect()
        end

        table.clear(u40)
    end

    local function setHolder(a1) -- Line: 136; upvalues: u46 (ref), placeHolder (val); types: a1: userdata?
        u46 = a1
        placeHolder()
    end

    local function mountOverlay()
        -- Line: 141
        -- upvalues: u38 (ref), u37 (ref), u47 (ref), controller (val), u53 (val), ReactRoblox (upval), ScreenGui (val)
        -- upvalues: React (upval), RatingDisplayOverlay (upval), Card (val), u21 (val), u44 (val), u52 (val)
        -- upvalues: setHolder (val), u48 (ref), FIntGameJoinRatingPresentTimeoutMs (upval)
        -- upvalues: LoadingScreenTelemetry (upval)
        u38 = false

        if not u37 and not u47 then
            local v1 = controller.getPhase(false)
            local v2 = true

            if v1 ~= "WaitingForPresentation" then
                v2 = v1 == "Displaying"
            end

            if v2 then
                u53(0)

                local u17 = ReactRoblox.createRoot(ScreenGui)
                u17:render(
                    (React.createElement(
                        RatingDisplayOverlay,
                        {
                            controller = controller,
                            getVariant = Card,
                            getCompact = u21,
                            getCarried = u44,
                            getFade = u52,
                            holderRef = setHolder,
                        }
                    ))
                )

                function u47() -- Line: 156; upvalues: u17 (val)
                    u17:unmount()
                end

                u48 = task.delay(
                    FIntGameJoinRatingPresentTimeoutMs / 1000,
                    function() -- Line: 161; upvalues: u48 (upval), controller (upval), LoadingScreenTelemetry (upval)
                        u48 = nil

                        if controller.getPhase(false) == "WaitingForPresentation" then
                            LoadingScreenTelemetry.countRatingBadgePresentTimedOut()
                            controller.reportPresented()
                        end
                    end
                )
            end
        end
    end

    local function unmount() -- Line: 170; upvalues: u48 (ref), u55 (ref), u54 (ref), u47 (ref)
        if u48 then
            task.cancel(u48)

            u48 = nil
        end

        u55 = u55 + 1
        u54 = false

        if u47 then
            u47()

            u47 = nil
        end
    end

    local function finishDestroy()
        -- Line: 183
        -- upvalues: u48 (ref), u55 (ref), u54 (ref), u47 (ref), u28 (val), ScreenGui (val)
        if u48 then
            task.cancel(u48)

            u48 = nil
        end

        u55 = u55 + 1
        u54 = false

        if u47 then
            u47()

            u47 = nil
        end

        u28()
        ScreenGui:Destroy()
    end

    local function shouldFadeOut() -- Line: 190; upvalues: u47 (ref), u56 (ref), u44 (val), controller (val)
        local v1 = false

        if u47 ~= nil then
            v1 = if u56 then
                controller.getPhase(false) == "Complete"
            else
                u44(false) and controller.getPhase(false) == "Complete"
        end

        return v1
    end

    local function fadeOut()
        -- Line: 196
        -- upvalues: u54 (ref), u55 (ref), u4 (val), Constants (upval), u53 (val), u37 (ref), u48 (ref), u47 (ref)
        -- upvalues: u28 (val), ScreenGui (val)
        if u54 then
            return
        end

        u54 = true
        local u2 = u55

        u4.animate(
            Constants.LOADING_SCREEN_FADE_OUT_SECONDS,
            function(a1)
                -- Line: 202
                -- upvalues: u2 (val), u55 (upval), u53 (upval), u54 (upval), u37 (upval), u48 (upval), u47 (upval)
                -- upvalues: u28 (upval), ScreenGui (upval)
                if u2 ~= u55 then
                    return
                end

                u53(a1)

                if a1 < 1 then
                    return
                end

                u54 = false

                if not u37 then
                    if u48 then
                        task.cancel(u48)

                        u48 = nil
                    end

                    u55 = u55 + 1
                    u54 = false

                    if u47 then
                        u47()

                        u47 = nil
                    end

                    return
                end

                if u48 then
                    task.cancel(u48)

                    u48 = nil
                end

                u55 = u55 + 1
                u54 = false

                if u47 then
                    u47()

                    u47 = nil
                end

                u28()
                ScreenGui:Destroy()
            end
        )
    end

    local u70 = Signals.createEffect(function(a1)
        -- Line: 220
        -- upvalues: controller (val), u47 (ref), u38 (ref), u4 (val), mountOverlay (val), u56 (ref), u44 (val)
        -- upvalues: u54 (ref), u55 (ref), Constants (upval), u53 (val), u37 (ref), u48 (ref), u28 (val)
        -- upvalues: ScreenGui (val), u39 (ref)
        local v1 = controller.getPhase(a1)
        local v2 = true

        if v1 ~= "WaitingForPresentation" then
            v2 = v1 == "Displaying"
        end

        if v2 then
            if not u47 and not u38 then
                u38 = true
                u4.onNextFrame(mountOverlay)

                return
            end

            return
        end

        v2 = false

        if u47 ~= nil then
            v2 = if u56 then
                controller.getPhase(false) == "Complete"
            else
                u44(false) and controller.getPhase(false) == "Complete"
        end

        if v2 then
            if u54 then
                return
            end

            u54 = true
            local u31 = u55

            u4.animate(
                Constants.LOADING_SCREEN_FADE_OUT_SECONDS,
                function(a1)
                    -- Line: 202
                    -- upvalues: u31 (val), u55 (upval), u53 (upval), u54 (upval), u37 (upval), u48 (upval), u47 (upval)
                    -- upvalues: u28 (upval), ScreenGui (upval)
                    if u31 ~= u55 then
                        return
                    end

                    u53(a1)

                    if a1 < 1 then
                        return
                    end

                    u54 = false

                    if not u37 then
                        if u48 then
                            task.cancel(u48)

                            u48 = nil
                        end

                        u55 = u55 + 1
                        u54 = false

                        if u47 then
                            u47()

                            u47 = nil
                        end

                        return
                    end

                    if u48 then
                        task.cancel(u48)

                        u48 = nil
                    end

                    u55 = u55 + 1
                    u54 = false

                    if u47 then
                        u47()

                        u47 = nil
                    end

                    u28()
                    ScreenGui:Destroy()
                end
            )

            return
        end

        if v1 ~= "Complete" or not u39 then
            if u48 then
                task.cancel(u48)

                u48 = nil
            end

            u55 = u55 + 1
            u54 = false

            if u47 then
                u47()

                u47 = nil
            end
        end
    end)

    local function flushPending()
        -- Line: 236
        -- upvalues: u36 (ref), u35 (ref), u37 (ref), u56 (ref), u47 (ref), u44 (val), controller (val), u54 (ref)
        -- upvalues: u55 (ref), u4 (val), Constants (upval), u53 (val), u48 (ref), u28 (val), ScreenGui (val)
        if u36 then
            u36()

            u36 = nil
        end

        local v1 = u35
        u35 = {}
        local v2 = v1

        for i, j in v2 do
            j()
        end

        if #v1 > 0 and not u37 then
            u56 = true
            v2 = false

            if u47 ~= nil then
                v2 = if u56 then
                    controller.getPhase(false) == "Complete"
                else
                    u44(false) and controller.getPhase(false) == "Complete"
            end

            if v2 then
                if u54 then
                    return
                end

                u54 = true
                local u36_2 = u55

                u4.animate(
                    Constants.LOADING_SCREEN_FADE_OUT_SECONDS,
                    function(a1)
                        -- Line: 202
                        -- upvalues: u36_2 (val), u55 (upval), u53 (upval), u54 (upval), u37 (upval), u48 (upval)
                        -- upvalues: u47 (upval), u28 (upval), ScreenGui (upval)
                        if u36_2 ~= u55 then
                            return
                        end

                        u53(a1)

                        if a1 < 1 then
                            return
                        end

                        u54 = false

                        if not u37 then
                            if u48 then
                                task.cancel(u48)

                                u48 = nil
                            end

                            u55 = u55 + 1
                            u54 = false

                            if u47 then
                                u47()

                                u47 = nil
                            end

                            return
                        end

                        if u48 then
                            task.cancel(u48)

                            u48 = nil
                        end

                        u55 = u55 + 1
                        u54 = false

                        if u47 then
                            u47()

                            u47 = nil
                        end

                        u28()
                        ScreenGui:Destroy()
                    end
                )
            end
        end
    end

    return {
        controller = controller,
        requestDismiss = function(a1)
            -- Line: 256
            -- upvalues: u34 (val), controller (val), u35 (ref), u37 (ref), flushPending (val), u36 (ref)
            -- upvalues: Signals (upval)
            if u34[a1] then
                return
            end

            u34[a1] = true
            controller.setLoadingReady()
            table.insert(u35, a1)

            if not u37 and not controller.getCanDismiss(false) then
                if not u36 then
                    u36 = Signals.createEffect(function(a1)
                        -- Line: 266
                        -- upvalues: controller (upval), flushPending (upval)
                        if controller.getCanDismiss(a1) then
                            task.spawn(flushPending)
                        end
                    end)
                end

                return
            end

            flushPending()
        end,
        registerSlot = function(a1)
            -- Line: 274
            -- upvalues: u40 (val), u39 (ref), controller (val), u45 (val), Card_2 (val), placeHolder (val)
            for i, j in u40 do
                j:Disconnect()
            end

            table.clear(u40)

            if u39 and not a1 and 0 < controller.getRemainingMs() then
                u45(true)
            end

            u39 = a1

            if a1 then
                u45(false)
                Card_2(a1.variant)

                for k, n in {"AbsolutePosition", "AbsoluteSize"} do
                    table.insert(u40, ((a1.instance:GetPropertyChangedSignal(n)):Connect(placeHolder)))
                end
            end

            placeHolder()
        end,
        getCompact = u21,
        destroy = function()
            -- Line: 293
            -- upvalues: u37 (ref), u40 (val), flushPending (val), u70 (val), u54 (ref), u47 (ref), u56 (ref), u44 (val)
            -- upvalues: controller (val), u55 (ref), u4 (val), Constants (upval), u53 (val), u48 (ref), u28 (val)
            -- upvalues: ScreenGui (val)
            if u37 then
                return
            end

            u37 = true
            local v1 = u40

            for i, j in v1 do
                j:Disconnect()
            end

            table.clear(u40)
            flushPending()
            u70()

            if not u54 then
                v1 = false

                if u47 ~= nil then
                    v1 = if u56 then
                        controller.getPhase(false) == "Complete"
                    else
                        u44(false) and controller.getPhase(false) == "Complete"
                end

                if not v1 then
                    if u48 then
                        task.cancel(u48)

                        u48 = nil
                    end

                    u55 = u55 + 1
                    u54 = false

                    if u47 then
                        u47()

                        u47 = nil
                    end

                    u28()
                    ScreenGui:Destroy()

                    return
                end
            end

            if u54 then
                return
            end

            u54 = true
            local u53_2 = u55

            u4.animate(
                Constants.LOADING_SCREEN_FADE_OUT_SECONDS,
                function(a1)
                    -- Line: 202
                    -- upvalues: u53_2 (val), u55 (upval), u53 (upval), u54 (upval), u37 (upval), u48 (upval)
                    -- upvalues: u47 (upval), u28 (upval), ScreenGui (upval)
                    if u53_2 ~= u55 then
                        return
                    end

                    u53(a1)

                    if a1 < 1 then
                        return
                    end

                    u54 = false

                    if not u37 then
                        if u48 then
                            task.cancel(u48)

                            u48 = nil
                        end

                        u55 = u55 + 1
                        u54 = false

                        if u47 then
                            u47()

                            u47 = nil
                        end

                        return
                    end

                    if u48 then
                        task.cancel(u48)

                        u48 = nil
                    end

                    u55 = u55 + 1
                    u54 = false

                    if u47 then
                        u47()

                        u47 = nil
                    end

                    u28()
                    ScreenGui:Destroy()
                end
            )
        end,
    }
end