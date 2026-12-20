-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.useMotionJitterMetric
-- Decompile time: 3.24 ms

local Parent = script:FindFirstAncestor("GameDetail").Parent
local RunService = game:GetService("RunService")
local TelemetryService = game:GetService("TelemetryService")
local React = require(Parent.React)
local Logger = require(Parent.Loggers).Logger
local u28 = game:DefineFastInt("ExperienceDetailsMotionJitterHundredthsPercent", 0)
local u29 = {
    eventName = "ExperienceDetailsMotionJitterPercent",
    description = "Reverse movement as a percentage of total experience details surface motion",
    backends = {"RobloxTelemetryStat"},
    throttlingPercentage = u28,
}
u29.lastUpdated = {2026, 6, 18}

local function readPositionY(a1, a2) -- Line: 32; types: a2: string
    return a1[a2].Y
end

local function logMotionJitter(a1, a2, a3)
    -- Line: 36
    -- upvalues: Logger (val), TelemetryService (val), u29 (val)
    -- types: a1: table, a2: string, a3: string
    Logger:info("[useMotionJitterMetric] Logging motion jitter")

    if a3 ~= "settled" then
        Logger:warning("[useMotionJitterMetric] Should only log motion jitter for reason: settled")
        return
    end

    TelemetryService:LogStat(
        u29,
        {
            standardizedFields = {Enum.TelemetryStandardizedField.AddOsInfo},
            customFields = {surface = a2},
        },
        a1.jitterPx * 100 / a1.travelPx
    )
end

return function(a1, a2, a3, a4)
    -- Line: 52
    -- upvalues: React (val), u28 (val), Logger (val), logMotionJitter (val), RunService (val)
    -- types: a2: string, a3: boolean, a4: string
    local v1 = {a1, a2, a3, a4}
    React.useEffect(
        function()
            -- Line: 58
            -- upvalues: u28 (upval), Logger (upval), logMotionJitter (upval), a2 (val), RunService (upval), a1 (val)
            -- upvalues: a4 (val), a3 (val)
            if u28 <= 0 then
                return
            end

            local u2 = nil
            local u3 = nil

            local function flushMotion(a1)
                -- Line: 66
                -- upvalues: Logger (upval), u3 (ref), logMotionJitter (upval), a2 (upval)
                -- types: a1: string
                Logger:info("[useMotionJitterMetric] Flushing motion metric for reason: " .. a1)

                if u3 then
                    logMotionJitter(u3, a2, a1)

                    u3 = nil
                end
            end

            local u5 = nil
            u5 = RunService.RenderStepped:Connect(function()
                -- Line: 75
                -- upvalues: a1 (upval), Logger (upval), u3 (ref), a2 (upval), u2 (ref), a4 (upval)
                -- upvalues: logMotionJitter (upval), u5 (ref), a3 (upval)
                local current = a1.current

                if not current then
                    Logger:info("[useMotionJitterMetric] Flushing motion metric for reason: missingContent")

                    if u3 then
                        Logger:info("[useMotionJitterMetric] Logging motion jitter")
                        Logger:warning("[useMotionJitterMetric] Should only log motion jitter for reason: settled")

                        u3 = nil
                    end

                    u2 = nil

                    return
                end

                local Y = current[a4].Y

                if u2 == nil then
                    if Y >= 0 then
                        u2 = Y
                    end

                    return
                end

                local v1 = Y - u2
                u2 = Y
                local v2 = math.abs(v1)

                if not (v2 <= 0.5) then
                    if not u3 then
                        u3 = {jitterPx = 0, travelPx = 0, settledFrames = 0}
                    end

                    v2 = u3
                    v2.travelPx = v2.travelPx + math.abs(v1)
                    v2.settledFrames = 0

                    if v1 * (if not a3 then -1 else 1) < -0.5 then
                        v2.jitterPx = v2.jitterPx + math.abs(v1)
                    end

                    return
                end

                if u3 then
                    v2 = u3
                    v2.settledFrames = v2.settledFrames + 1

                    if 6 <= u3.settledFrames then
                        Logger:info("[useMotionJitterMetric] Flushing motion metric for reason: settled")

                        if u3 then
                            logMotionJitter(u3, a2, "settled")

                            u3 = nil
                        end

                        if u5 then
                            u5:Disconnect()
                        end
                    end
                end
            end)

            return function() -- Line: 122; upvalues: Logger (upval), u3 (ref), a2 (upval), u5 (ref)
                Logger:info("[useMotionJitterMetric] Flushing motion metric for reason: unmount")

                if u3 then
                    Logger:info("[useMotionJitterMetric] Logging motion jitter")
                    Logger:warning("[useMotionJitterMetric] Should only log motion jitter for reason: settled")

                    u3 = nil
                end

                if u5 then
                    u5:Disconnect()
                end
            end
        end,
        v1
    )
end