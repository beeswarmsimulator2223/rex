-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.SourceClockPlaybackDriver
-- Decompile time: 13.94 ms

game:DefineFastString("ExperienceStateReplaySourceClockFps", "")
game:DefineFastFlag("ExperienceStateReplayFixedStepSourceClock", false)
game:DefineFastInt("ExperienceStateReplaySourceClockOutputFps", 0)

local u23 = game:DefineFastInt("ExperienceStateReplaySourceClockFirstFrame", -1)
local u29 = game:DefineFastInt("ExperienceStateReplaySourceClockLastFrame", -1)
local FFlagExperienceStateReplayUseRecordedCurrentCamera = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayUseRecordedCurrentCamera)
local u37 = {}

function u37.fixedStepFrameOffset(a1, a2, a3) -- Line: 22
    return (math.floor(a1 * a2 / a3 + 1e-09))
end

function u37.resolveRange(a1, a2, a3, a4) -- Line: 33
    if a1 ~= nil and a2 ~= nil and not (a2 < a1) then
        local v1 = if not (a3 >= 0) then a1 else a3
        local v2 = if not (a4 >= 0) then a2 else a4

        if not (v1 < a1) and not (a2 < v2) and not (v2 < v1) then
            return v1, v2
        end

        return nil
    end

    return nil
end

function u37.start(a1, a2, a3, a4)
    -- Line: 45
    -- upvalues: u23 (val), u29 (val), u37 (val), FFlagExperienceStateReplayUseRecordedCurrentCamera (val)
    local function reportFailure(a1) -- Line: 46; upvalues: a3 (val)
        warn("[SOURCECLOCK] failed: " .. a1)

        if a3 then
            a3(a1)
        end
    end

    local u11 = tonumber((game:GetFastString("ExperienceStateReplaySourceClockFps")))

    if u11 ~= nil and not (u11 <= 0) then
        local FastFlag = game:GetFastFlag("ExperienceStateReplayFixedStepSourceClock")
        local FastInt = if not FastFlag then
            0
        else
            game:GetFastInt("ExperienceStateReplaySourceClockOutputFps")
        local FastInt_2 = if not FastFlag then
            u23
        else
            game:GetFastInt("ExperienceStateReplaySourceClockFirstFrame")
        local FastInt_3 = if not FastFlag then
            u29
        else
            game:GetFastInt("ExperienceStateReplaySourceClockLastFrame")

        if FastFlag and FastInt <= 0 then
            warn("[SOURCECLOCK] failed: missing or invalid output fps")

            if a3 then
                a3("missing or invalid output fps")
            end

            return
        end

        local ExperienceStateRecordingService = game:GetService("ExperienceStateRecordingService")
        local RunService = game:GetService("RunService")

        if FastFlag and a4 then
            ExperienceStateRecordingService = a4.recordingService or ExperienceStateRecordingService
            RunService = a4.runService or RunService
        end

        local function noteFrameApplied() -- Line: 79; upvalues: a1 (val)
            if a1.noteSourceClockFrameApplied then
                a1.noteSourceClockFrameApplied()
            end
        end

        local u77 = false
        local u78 = false
        local u79 = 0
        local u80 = 0
        local u81 = nil
        local u82 = false
        local v1 = Enum.RenderPriority.Camera.Value - 1

        RunService:BindToRenderStep(
            "ReplaySourceClock",
            v1,
            function(a1_2)
                -- Line: 94
                -- upvalues: u82 (ref), a1 (val), u37 (upval), FastInt_2 (val), FastInt_3 (val), RunService (ref)
                -- upvalues: a3 (val), u77 (ref), ExperienceStateRecordingService (ref), FastFlag (val), u11 (val)
                -- upvalues: FastInt (val), u80 (ref), u81 (ref)
                -- upvalues: FFlagExperienceStateReplayUseRecordedCurrentCamera (upval), u78 (ref), u79 (ref), a2 (val)
                if u82 or a1.state.Loading then
                    return
                end

                local minLoadedFrameNumber = a1.minLoadedFrameNumber
                local maxLoadedFrameNumber = a1.maxLoadedFrameNumber

                if minLoadedFrameNumber ~= nil and maxLoadedFrameNumber ~= nil then
                    local u15, v1 = u37.resolveRange(minLoadedFrameNumber, maxLoadedFrameNumber, FastInt_2, FastInt_3)

                    if u15 ~= nil and v1 ~= nil then
                        local u86, v2

                        if not u77 then
                            local success, err = pcall(function()
                                -- Line: 115
                                -- upvalues: ExperienceStateRecordingService (upval), FastFlag (upval), u11 (upval)
                                -- upvalues: FastInt (upval), u15 (val), minLoadedFrameNumber (val), u80 (upval)
                                -- upvalues: u81 (upval), u37 (upval)
                                ExperienceStateRecordingService:SetPlaybackMode(Enum.ExperienceStateRecordingPlaybackMode.Stopped)

                                if not FastFlag then
                                    u81 = minLoadedFrameNumber
                                else
                                    local v1 = u11 / FastInt
                                    u80 = -math.min(math.ceil(4 / (math.min(v1, 1))), (math.floor((u15 - minLoadedFrameNumber) / v1)))
                                    u81 = u15 + u37.fixedStepFrameOffset(u80, u11, FastInt)
                                end

                                ExperienceStateRecordingService:SetPlaybackFrame(u81)
                            end)

                            if not success then
                                RunService:UnbindFromRenderStep("ReplaySourceClock")

                                local v3 = "failed to start: " .. tostring(err)
                                warn("[SOURCECLOCK] failed: " .. v3)

                                if a3 then
                                    a3(v3)
                                end

                                return
                            end

                            if FFlagExperienceStateReplayUseRecordedCurrentCamera
                                and a1.noteSourceClockFrameApplied then
                                a1.noteSourceClockFrameApplied()
                            end

                            u77 = true

                            if u15 <= u81 then
                                u78 = true
                                print(string.format("[SOURCECLOCK] start first=%d last=%d fps=%.6f", u15, v1, u11))
                            end

                            return
                        end

                        if not FastFlag then
                            u79 = u79 + a1_2
                            u86 = math.min(v1, minLoadedFrameNumber + (math.floor(u79 * u11)))
                        else
                            u80 = u80 + 1
                            local v4 = FastInt
                            u86 = math.min(v1, u15 + (u37.fixedStepFrameOffset(u80, u11, v4)))
                        end

                        local u87 = nil
                        local success_2, err_2 = pcall(function()
                            -- Line: 162
                            -- upvalues: ExperienceStateRecordingService (upval), u86 (ref), u87 (ref)
                            ExperienceStateRecordingService:SetPlaybackFrame(u86)

                            u87 = ExperienceStateRecordingService:GetPlaybackCurrentFrame()
                        end)

                        if not success_2 then
                            RunService:UnbindFromRenderStep("ReplaySourceClock")

                            v2 = "at frame " .. (tostring(u86)) .. ": " .. tostring(err_2)
                            warn("[SOURCECLOCK] failed: " .. v2)

                            if a3 then
                                a3(v2)
                            end

                            return
                        end

                        if u87 == nil then
                            RunService:UnbindFromRenderStep("ReplaySourceClock")

                            v2 = "at frame " .. (tostring(u86)) .. ": no applied playback frame"
                            warn("[SOURCECLOCK] failed: " .. v2)

                            if a3 then
                                a3(v2)
                            end

                            return
                        end

                        if FFlagExperienceStateReplayUseRecordedCurrentCamera and a1.noteSourceClockFrameApplied then
                            a1.noteSourceClockFrameApplied()
                        end

                        if not u78 and u15 <= u87 then
                            u78 = true
                            print(string.format("[SOURCECLOCK] start first=%d last=%d fps=%.6f", u15, v1, u11))
                        end

                        if v1 <= u86 then
                            RunService:UnbindFromRenderStep("ReplaySourceClock")

                            local v5 = u86
                            print("[SOURCECLOCK] reached frame=" .. tostring(v5))

                            if u87 ~= v1 then
                                v2 = string.format("final scrub requested=%d applied=%d", v1, u87)
                                warn("[SOURCECLOCK] failed: " .. v2)

                                if a3 then
                                    a3(v2)
                                end
                            else
                                v5 = u87
                                print("[PLAYBACK] complete frame=" .. tostring(v5))

                                if a2 then
                                    a2(u87)
                                end
                            end
                        end

                        return
                    end

                    RunService:UnbindFromRenderStep("ReplaySourceClock")

                    local v6 = string.format("requested range outside loaded %d..%d", minLoadedFrameNumber, maxLoadedFrameNumber)
                    warn("[SOURCECLOCK] failed: " .. v6)

                    if a3 then
                        a3(v6)
                    end
                end
            end
        )

        return function() -- Line: 197; upvalues: u82 (ref), RunService (ref)
            if not u82 then
                u82 = true
                RunService:UnbindFromRenderStep("ReplaySourceClock")
            end
        end
    end

    warn("[SOURCECLOCK] failed: missing or invalid source fps")

    if a3 then
        a3("missing or invalid source fps")
    end
end

return u37