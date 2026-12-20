-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ScrollIntervalTracker.ScrollIntervalTracker.createScrollIntervalTracker
-- Decompile time: 7.54 ms

local ScrollIntervalTracker = script:FindFirstAncestor("ScrollIntervalTracker")
local Parent = ScrollIntervalTracker.Parent
local Logger = require(ScrollIntervalTracker.Logger)
local Cryo = require(Parent.Cryo)
local FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels = require(Parent.SharedFlags).FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels
local RunService = game:GetService("RunService")
local u21 = {minDistancePx = 50, stableFramesRequired = 5}

return function(a1, a2, a3, a4, a5)
    -- Line: 81
    -- upvalues: Cryo (val), u21 (val), Logger (val), FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels (val)
    -- upvalues: RunService (val)
    -- types: a1: function, a2: function, a3: userdata, a5: table?
    local u14 = Cryo.Dictionary.join(
        u21,
        a5 or {}
    )
    local u15 = false
    local u16 = nil
    local u17 = 0
    local u18 = 0
    local u19 = nil
    local u20 = nil

    local function startMotion(a1) -- Line: 102; upvalues: u20 (ref); types: a1: number
        local v1 = tick()
        u20 = {
            distanceScreens = 0,
            startTime = v1,
            previousTime = v1,
            previousPositionY = a1,
            lastMovingTime = v1,
        }
    end

    local function recordMotion(a1, a2) -- Line: 113; upvalues: a3 (val); types: a1: table, a2: number
        local distanceScreens
        local v1 = tick()
        local v2 = math.abs(a2 - a1.previousPositionY)
        local v3 = v1 - a1.previousTime
        local lastFrameTime = a1.lastFrameTime

        if lastFrameTime then
            v3 = math.min(v3, (math.max(v1 - lastFrameTime, a1.lastFrameGapSeconds or 0)))
        end

        a1.previousPositionY = a2
        a1.previousTime = v1

        if v2 == 0 then
            return
        end

        local Y = a3.AbsoluteWindowSize.Y

        if Y <= 0 then
            a1.lastMovingTime = v1
            a1.distanceScreens = nil

            return
        end

        local v4 = v2 / Y

        if not (v4 > 2) then
            a1.lastMovingTime = v1
            distanceScreens = a1.distanceScreens

            if distanceScreens then
                a1.distanceScreens = distanceScreens + v4
            end

            return
        end

        if not (v3 <= 0) and not (20 < v4 / v3) then
            a1.lastMovingTime = v1
            distanceScreens = a1.distanceScreens

            if distanceScreens then
                a1.distanceScreens = distanceScreens + v4
            end
        end
    end

    local function takeMotion() -- Line: 149; upvalues: u20 (ref)
        local v1 = u20
        u20 = nil

        if not v1 then
            return nil
        end

        return {
            movingSeconds = v1.lastMovingTime - v1.startTime,
            distanceScreens = v1.distanceScreens,
        }
    end

    local function resetStopDetection() -- Line: 161; upvalues: u18 (ref), u19 (ref)
        u18 = 0
        u19 = nil
    end

    local function resetStartDetection() -- Line: 166; upvalues: u16 (ref), u17 (ref)
        u16 = nil
        u17 = 0
    end

    local function stopInterval(a1)
        -- Line: 171
        -- upvalues: Logger (upval), u14 (val), FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels (upval)
        -- upvalues: u20 (ref), a2 (val), a4 (val), u15 (ref), u18 (ref), u19 (ref), u16 (ref), u17 (ref)
        -- types: a1: string
        Logger:debug("Scroll {} stopping (reason={})", u14.debugName, a1)

        if not FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels then
            a2(a4)
        else
            local v1 = u20
            u20 = nil
            local v2 = if v1 then
                {
                    movingSeconds = v1.lastMovingTime - v1.startTime,
                    distanceScreens = v1.distanceScreens,
                }
            else
                nil

            if not v2 then
                a2(a4)
            else
                a2(a4, v2)
            end
        end

        u15 = false
        u18 = 0
        u19 = nil
        u16 = nil
        u17 = 0
    end

    local function recordCanvasPositionChanged(a1) -- Line: 188; upvalues: u18 (ref), u19 (ref); types: a1: number
        u18 = 0
        u19 = a1
    end

    local function isPastMinScrollDistance(a1)
        -- Line: 194
        -- upvalues: u16 (ref), u17 (ref), u14 (val)
        -- types: a1: number
        if u16 ~= nil then
            u17 = u17 + math.abs(a1 - u16)
        end

        u16 = a1

        return u14.minDistancePx <= u17
    end

    local function tryStartInterval(a1_2)
        -- Line: 202
        -- upvalues: Logger (upval), u14 (val), a1 (val), a4 (val), u15 (ref)
        -- upvalues: FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels (upval), u20 (ref), u16 (ref)
        -- upvalues: u17 (ref), u18 (ref), u19 (ref)
        -- types: a1_2: number
        Logger:debug("Scroll {} starting", u14.debugName)

        if not a1(a4) then
            return
        end

        u15 = true

        if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels and u14.trackMotion then
            local v1 = tick()
            u20 = {
                distanceScreens = 0,
                startTime = v1,
                previousTime = v1,
                previousPositionY = a1_2,
                lastMovingTime = v1,
            }
        end

        u16 = nil
        u17 = 0
        u18 = 0
        u19 = a1_2
    end

    local u39 = RunService.RenderStepped:Connect(function()
        -- Line: 221
        -- upvalues: u15 (ref), a3 (val), u19 (ref), u18 (ref), u20 (ref)
        -- upvalues: FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels (upval), u14 (val), stopInterval (val)
        if not u15 then
            return
        end

        local Y = a3.CanvasPosition.Y

        if u19 == nil then
            u19 = Y
            u18 = 0

            return
        end

        local v1 = u20

        if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels and v1 then
            local v2 = tick()
            local lastFrameTime = v1.lastFrameTime

            if lastFrameTime then
                v1.lastFrameGapSeconds = v2 - lastFrameTime
            end

            v1.lastFrameTime = v2
        end

        u18 = if not ((math.abs(Y - u19)) <= 0.5) then 0 else u18 + 1
        u19 = Y

        if u14.stableFramesRequired <= u18 then
            stopInterval("stableFrames")
        end
    end)

    return {
        onScrollTick = function()
            -- Line: 256
            -- upvalues: a3 (val), u15 (ref), u16 (ref), u17 (ref), u14 (val), Logger (upval), a1 (val), a4 (val)
            -- upvalues: FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels (upval), u20 (ref), u18 (ref)
            -- upvalues: u19 (ref), recordMotion (val)
            local Y = a3.CanvasPosition.Y

            if u15 then
                u18 = 0
                u19 = Y

                if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels and u20 then
                    recordMotion(u20, Y)
                end

                return
            end

            if u16 ~= nil then
                u17 = u17 + math.abs(Y - u16)
            end

            u16 = Y

            if not (u14.minDistancePx <= u17) then
                return
            end

            Logger:debug("Scroll {} starting", u14.debugName)

            if not a1(a4) then
                return
            end

            u15 = true

            if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels and u14.trackMotion then
                local v1 = tick()
                u20 = {
                    distanceScreens = 0,
                    startTime = v1,
                    previousTime = v1,
                    previousPositionY = Y,
                    lastMovingTime = v1,
                }
            end

            u16 = nil
            u17 = 0
            u18 = 0
            u19 = Y
        end,
        cleanup = function() -- Line: 274; upvalues: u39 (val), u15 (ref), Logger (upval), u14 (val), stopInterval (val)
            if u39 then
                u39:Disconnect()
            end

            if u15 then
                Logger:debug("Scroll {} cleanup/unmount", u14.debugName)
                stopInterval("cleanup")
            end
        end,
    }
end