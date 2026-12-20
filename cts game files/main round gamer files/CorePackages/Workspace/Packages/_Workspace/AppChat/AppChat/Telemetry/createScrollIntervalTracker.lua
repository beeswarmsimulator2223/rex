-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.createScrollIntervalTracker
-- Decompile time: 8.87 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)

require(AppChat.Telemetry.AppChatPerfEvent)

local u20 = require(AppChat.Logger):new("ScrollIntervalTracker")
local Cryo = require(Parent.Cryo)
local ScrollIntervalTracker = require(Parent.ScrollIntervalTracker)
local RunService = game:GetService("RunService")
local v1 = game:DefineFastInt("AppChatScrollPerfMinDistancePx", 50)
local v2 = game:DefineFastInt("AppChatScrollPerfMinStableFrames", 5)
local v3 = game:DefineFastFlag("AppChatMigrateScrollIntervalTracker2", false)
local u50 = {minDistancePx = v1, stableFramesRequired = v2}

if v3 then
    return function(a1, a2, a3, a4)
        -- Line: 50
        -- upvalues: AppChatPerfTracker (val), Cryo (val), u50 (val), ScrollIntervalTracker (val)
        -- types: a2: userdata, a4: table?
        return ScrollIntervalTracker.createScrollIntervalTracker(
            function(a1_2) -- Line: 56; upvalues: AppChatPerfTracker (upval), a1 (val), a2 (val)
                return AppChatPerfTracker.start(a1, a1_2, a2)
            end,
            function(a1_2) -- Line: 59; upvalues: AppChatPerfTracker (upval), a1 (val)
                AppChatPerfTracker.finish(a1, a1_2)
            end,
            a2,
            a3,
            (Cryo.Dictionary.join(
                u50,
                {debugName = a1},
                a4 or {}
            ))
        )
    end
end

return function(a1, a2, a3, a4)
    -- Line: 71
    -- upvalues: Cryo (val), u50 (val), u20 (val), AppChatPerfTracker (val), RunService (val)
    -- types: a2: userdata, a4: table?
    local u13 = Cryo.Dictionary.join(
        u50,
        a4 or {}
    )
    local u14 = false
    local u15 = nil
    local u16 = 0
    local u17 = 0
    local u18 = nil

    local function resetStopDetection() -- Line: 89; upvalues: u17 (ref), u18 (ref)
        u17 = 0
        u18 = nil
    end

    local function resetStartDetection() -- Line: 94; upvalues: u15 (ref), u16 (ref)
        u15 = nil
        u16 = 0
    end

    local function stopInterval(a1_2)
        -- Line: 99
        -- upvalues: u20 (upval), a1 (val), AppChatPerfTracker (upval), a3 (val), u14 (ref), u17 (ref), u18 (ref)
        -- upvalues: u15 (ref), u16 (ref)
        -- types: a1_2: string
        u20:debug("Scroll: {} stopping (reason={})", a1, a1_2)
        AppChatPerfTracker.finish(a1, a3)

        u14 = false
        u17 = 0
        u18 = nil
        u15 = nil
        u16 = 0
    end

    local function recordCanvasPositionChanged(a1) -- Line: 107; upvalues: u17 (ref), u18 (ref); types: a1: number
        u17 = 0
        u18 = a1
    end

    local function isPastMinScrollDistance(a1)
        -- Line: 113
        -- upvalues: u15 (ref), u16 (ref), u13 (val)
        -- types: a1: number
        if u15 ~= nil then
            u16 = u16 + math.abs(a1 - u15)
        end

        u15 = a1

        return u13.minDistancePx <= u16
    end

    local function tryStartInterval(a1_2)
        -- Line: 121
        -- upvalues: u20 (upval), a1 (val), AppChatPerfTracker (upval), a3 (val), a2 (val), u14 (ref), u15 (ref)
        -- upvalues: u16 (ref), u17 (ref), u18 (ref)
        -- types: a1_2: number
        u20:debug("Scroll: {} starting", a1)

        if not AppChatPerfTracker.start(a1, a3, a2) then
            return
        end

        u14 = true
        u15 = nil
        u16 = 0
        u17 = 0
        u18 = a1_2
    end

    local u33 = RunService.RenderStepped:Connect(function()
        -- Line: 137
        -- upvalues: u14 (ref), a2 (val), u18 (ref), u17 (ref), u13 (val), u20 (upval), a1 (val)
        -- upvalues: AppChatPerfTracker (upval), a3 (val), u15 (ref), u16 (ref)
        if not u14 then
            return
        end

        local Y = a2.CanvasPosition.Y

        if u18 == nil then
            u18 = Y
            u17 = 0

            return
        end

        u17 = if not ((math.abs(Y - u18)) <= 0.5) then 0 else u17 + 1
        u18 = Y

        if u13.stableFramesRequired <= u17 then
            u20:debug("Scroll: {} stopping (reason={})", a1, "stableFrames")
            AppChatPerfTracker.finish(a1, a3)

            u14 = false
            u17 = 0
            u18 = nil
            u15 = nil
            u16 = 0
        end
    end)

    return {
        onScrollTick = function()
            -- Line: 162
            -- upvalues: a2 (val), u14 (ref), u15 (ref), u16 (ref), u13 (val), u20 (upval), a1 (val)
            -- upvalues: AppChatPerfTracker (upval), a3 (val), u17 (ref), u18 (ref)
            local Y = a2.CanvasPosition.Y

            if u14 then
                u17 = 0
                u18 = Y

                return
            end

            if u15 ~= nil then
                u16 = u16 + math.abs(Y - u15)
            end

            u15 = Y

            if not (u13.minDistancePx <= u16) then
                return
            end

            u20:debug("Scroll: {} starting", a1)

            if not AppChatPerfTracker.start(a1, a3, a2) then
                return
            end

            u14 = true
            u15 = nil
            u16 = 0
            u17 = 0
            u18 = Y
        end,
        cleanup = function()
            -- Line: 177
            -- upvalues: u33 (val), u14 (ref), u20 (upval), a1 (val), AppChatPerfTracker (upval), a3 (val), u17 (ref)
            -- upvalues: u18 (ref), u15 (ref), u16 (ref)
            if u33 then
                u33:Disconnect()
            end

            if u14 then
                u20:debug("Scroll: {} cleanup/unmount", a1)
                u20:debug("Scroll: {} stopping (reason={})", a1, "cleanup")
                AppChatPerfTracker.finish(a1, a3)

                u14 = false
                u17 = 0
                u18 = nil
                u15 = nil
                u16 = 0
            end
        end,
    }
end