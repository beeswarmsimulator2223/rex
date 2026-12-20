-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.VideoCapturePlaybackController
-- Decompile time: 31.82 ms

local Parent = script.Parent
local LoadSlices = require(Parent.LoadSlices)
local ExperienceStateRecordingService = game:GetService("ExperienceStateRecordingService")
local Players = game:GetService("Players")
local u20 = game:DefineFastFlag("ExperienceStateReplayResumeNearSliceBoundary", false)
local u26 = game:DefineFastFlag("ExperienceStateReplayClothingProbe", false)
local FFlagExperienceStateReplayRestoreRecordedClothing = require(Parent.Parent.Flags.FFlagExperienceStateReplayRestoreRecordedClothing)
local FFlagExperienceStateReplaySourceClockPlayback = require(Parent.Parent.Flags.FFlagExperienceStateReplaySourceClockPlayback)
local v1 = {}

local function reportRecordedClothing(a1) -- Line: 39; types: a1: number
    local HumanoidDescription, Pants, Parent, Shirt, err, success
    local v1 = 0
    local v2 = a1

    for i, j in workspace:GetDescendants() do
        if j:IsA("Humanoid") then
            Parent = j.Parent

            if Parent and Parent:IsA("Model") then
                Shirt = Parent:FindFirstChildOfClass("Shirt")
                Pants = Parent:FindFirstChildOfClass("Pants")
                HumanoidDescription = j:FindFirstChildOfClass("HumanoidDescription")
                success, err = pcall(function() -- Line: 48; upvalues: j (val)
                    return j:GetAppliedDescription()
                end)

                print("[CLOTHINGPROBE] frame=" .. (tostring(v2)) .. " shirtId=" .. (tostring(if not success then "error" else if not err then "error" else err.Shirt)) .. " pantsId=" .. (tostring(if not success then "error" else if not err then "error" else err.Pants)) .. " recordedShirtId=" .. (tostring(if not HumanoidDescription then "missing" else HumanoidDescription.Shirt)) .. " recordedPantsId=" .. (tostring(if not HumanoidDescription then "missing" else HumanoidDescription.Pants)) .. " shirtTemplate=" .. (tostring(if not Shirt then "missing" else Shirt.ShirtTemplate)) .. " pantsTemplate=" .. tostring(if not Pants then "missing" else Pants.PantsTemplate))

                v1 = v1 + 1

                if v1 >= 8 then
                    break
                end
            end
        end
    end

    print("[CLOTHINGPROBE] frame=" .. (tostring(v2)) .. " humanoids=" .. tostring(v1))
end

local function isLocalCharacter(a1) -- Line: 77; upvalues: Players (val); types: a1: userdata
    local LocalPlayer = Players.LocalPlayer
    local v1 = false

    if LocalPlayer ~= nil then
        v1 = LocalPlayer.Character == a1
    end

    return v1
end

local function restoreRecordedClothing(a1) -- Line: 82; upvalues: Players (val); types: a1: table
    local LocalPlayer, Pants, Parent, Shirt, success, v1, v2, v3
    local v4 = a1

    for i, j in workspace:GetDescendants() do
        if j:IsA("Humanoid") then
            Parent = j.Parent

            if not v4[j] and Parent and Parent:IsA("Model") then
                LocalPlayer = Players.LocalPlayer
                v3 = false

                if LocalPlayer ~= nil then
                    v3 = LocalPlayer.Character == Parent
                end

                if not v3 then
                    success, err = pcall(function() -- Line: 92; upvalues: j (val)
                        return j:GetAppliedDescription()
                    end)

                    if success and err then
                        Shirt = Parent:FindFirstChildOfClass("Shirt")
                        Pants = Parent:FindFirstChildOfClass("Pants")
                        v1 = false

                        if 0 < err.Shirt then
                            v1 = true

                            if Shirt ~= nil then
                                v1 = Shirt.ShirtTemplate == ""
                            end
                        end

                        v2 = false

                        if 0 < err.Pants then
                            v2 = true

                            if Pants ~= nil then
                                v2 = Pants.PantsTemplate == ""
                            end
                        end

                        if v1 or v2 then
                            v4[j] = true
                            task.spawn(function() -- Line: 102; upvalues: j (val), err (val)
                                local success, err_2 = pcall(function() -- Line: 105; upvalues: j (upval), err (upval)
                                    j:ApplyDescriptionResetAsync(err)
                                end)
                                local v1 = if not success then err_2 else "none"

                                print("[CLOTHINGRESTORE] applied=" .. (tostring(success)) .. " mode=reset-with-camera-visibility" .. " shirtId=" .. (tostring(err.Shirt)) .. " pantsId=" .. (tostring(err.Pants)) .. " error=" .. tostring(v1))
                            end)
                        end
                    end
                else
                    v4[j] = true
                    print("[CLOTHINGSKIP] reason=local-player")
                end
            end
        end
    end
end

function v1.start(a1, a2, a3)
    -- Line: 128
    -- upvalues: FFlagExperienceStateReplaySourceClockPlayback (val), LoadSlices (val)
    -- upvalues: ExperienceStateRecordingService (val), restoreRecordedClothing (val), u20 (val)
    -- upvalues: FFlagExperienceStateReplayRestoreRecordedClothing (val), u26 (val), reportRecordedClothing (val)
    -- upvalues: Parent (val)
    -- types: a1: table, a2: string, a3: table?
    local v1
    local u10 = FFlagExperienceStateReplaySourceClockPlayback

    if u10 then
        u10 = string.sub(a2, 1, 4) == "RWS;"
    end

    local loadForCapture = if not a3 then
        LoadSlices.loadForCapture
    else
        if not a3.loadForCapture then LoadSlices.loadForCapture else a3.loadForCapture
    local connectPlaybackStatusUpdated = if not a3 then
        function(a1) -- Line: 137; upvalues: ExperienceStateRecordingService (upval)
            local u6 = ExperienceStateRecordingService.PlaybackStatusUpdated:Connect(a1)
            return function() -- Line: 139; upvalues: u6 (val)
                u6:Disconnect()
            end
        end
    else
        if not a3.connectPlaybackStatusUpdated then
            function(a1) -- Line: 137; upvalues: ExperienceStateRecordingService (upval)
                local u6 = ExperienceStateRecordingService.PlaybackStatusUpdated:Connect(a1)
                return function() -- Line: 139; upvalues: u6 (val)
                    u6:Disconnect()
                end
            end
        else
            a3.connectPlaybackStatusUpdated
    local screenGui = a1.screenGui

    if screenGui == nil then
        warn("[VIDEOCAPTURE] failed reason=replay GUI is unavailable")
        return
    end

    local u110 = false
    local u31 = false
    local u32 = false
    local u33 = 0
    local u34 = 0
    local u35 = nil
    local u36 = -600
    local u37 = -1
    local u38 = 0
    local u39 = {}
    local restoreRecordedClothing_2 = if not a3 then
        function() -- Line: 162; upvalues: restoreRecordedClothing (upval), u39 (val)
            restoreRecordedClothing(u39)
        end
    else
        if not a3.restoreRecordedClothing then
            function() -- Line: 162; upvalues: restoreRecordedClothing (upval), u39 (val)
                restoreRecordedClothing(u39)
            end
        else
            a3.restoreRecordedClothing

    local function u46() -- Line: 165
    end

    local u47 = nil
    local anonymizationFailure = if not a3 then
        function() -- Line: 169
            return nil
        end
    else
        if not a3.anonymizationFailure then
            function() -- Line: 169
                return nil
            end
        else
            a3.anonymizationFailure

    local function fail(a1) -- Line: 172; upvalues: u110 (ref), u46 (ref), u47 (ref)
        if u110 then
            return
        end

        u110 = true
        u46()

        if u47 ~= nil then
            u47()
        end

        warn("[VIDEOCAPTURE] failed reason=" .. tostring(a1))
    end

    local function failIfAnonymizationFailed()
        -- Line: 183
        -- upvalues: anonymizationFailure (val), u110 (ref), u46 (ref), u47 (ref)
        local v1 = anonymizationFailure()

        if v1 == nil then
            return false
        end

        local v2 = "playback anonymization failed: " .. v1

        if not u110 then
            u110 = true
            u46()

            if u47 ~= nil then
                u47()
            end

            warn("[VIDEOCAPTURE] failed reason=" .. tostring(v2))
        end

        return true
    end

    local function finishIfComplete()
        -- Line: 191
        -- upvalues: u110 (ref), u31 (ref), u32 (ref), a1 (val), u10 (val), u35 (ref), u34 (ref), u33 (ref)
        -- upvalues: anonymizationFailure (val), u46 (ref), u47 (ref)
        if not u110 and u31 and u32 then
            local v1, v2
            local maxLoadedFrameNumber = a1.maxLoadedFrameNumber

            if not u10 then
                v1 = false

                if maxLoadedFrameNumber ~= nil then
                    v1 = true

                    if not (maxLoadedFrameNumber <= u34) then
                        v1 = false

                        if u33 >= 1 then
                            v2 = u34
                            v1 = maxLoadedFrameNumber - 1 <= v2
                        end
                    end
                end
            else
                v1 = u35 ~= nil
            end

            if not v1 then
                return
            end

            local v3 = anonymizationFailure()

            if v3 ~= nil then
                local v4 = "playback anonymization failed: " .. v3

                if not u110 then
                    u110 = true
                    u46()

                    if u47 ~= nil then
                        u47()
                    end

                    warn("[VIDEOCAPTURE] failed reason=" .. tostring(v4))
                end

                v2 = true
            else
                v2 = false
            end

            if v2 then
                return
            end

            if a1.hasSyncedRecordedCamera ~= nil and a1.hasSyncedRecordedCamera() then
                u110 = true
                u46()
                print("[VIDEOCAPTURE] finished frame=" .. tostring((math.floor(u34))))

                return
            end

            if u110 then
                return
            end

            u110 = true
            u46()

            if u47 ~= nil then
                u47()
            end

            warn("[VIDEOCAPTURE] failed reason=" .. tostring("recorded playback camera was never synchronized"))
        end
    end

    local function resumeIfStalled()
        -- Line: 214
        -- upvalues: u110 (ref), u10 (val), a1 (val), u31 (ref), u33 (ref), u20 (upval), u34 (ref)
        if not u110 and not u10 then
            local maxLoadedFrameNumber = a1.maxLoadedFrameNumber

            if u31 then
                if u33 >= 1 then
                    if maxLoadedFrameNumber ~= nil
                        and u34 < maxLoadedFrameNumber
                        and a1.SetPlaying ~= nil then
                        u33 = 0
                        a1.SetPlaying()
                    end
                elseif u20
                    and u33 >= 0.99
                    and maxLoadedFrameNumber ~= nil
                    and u34 < maxLoadedFrameNumber
                    and a1.SetPlaying ~= nil then
                    u33 = 0
                    a1.SetPlaying()
                end
            end
        end
    end

    screenGui.Enabled = false
    local v2 = anonymizationFailure()

    if v2 ~= nil then
        local v3 = "playback anonymization failed: " .. v2

        if not u110 then
            u110 = true
            u46()

            if u47 ~= nil then
                u47()
            end

            warn("[VIDEOCAPTURE] failed reason=" .. tostring(v3))
        end

        v1 = true
    else
        v1 = false
    end

    if v1 then
        return
    end

    local success, err = pcall(function()
        -- Line: 236
        -- upvalues: loadForCapture (val), a1 (val), a2 (val), u110 (ref), anonymizationFailure (val), u46 (ref)
        -- upvalues: u47 (ref), u10 (val), connectPlaybackStatusUpdated (val), u33 (ref), u34 (ref)
        -- upvalues: FFlagExperienceStateReplayRestoreRecordedClothing (upval), u31 (ref), u38 (ref)
        -- upvalues: restoreRecordedClothing_2 (val), u26 (upval), u37 (ref), reportRecordedClothing (upval), u36 (ref)
        -- upvalues: finishIfComplete (val), u20 (upval), a3 (val), Parent (upval), u35 (ref), fail (val), u32 (ref)
        local v1 = fail
        loadForCapture(
            a1,
            a2,
            function()
                -- Line: 240
                -- upvalues: u110 (upval), anonymizationFailure (upval), u46 (upval), u47 (upval), a1 (upval)
                -- upvalues: u10 (upval), connectPlaybackStatusUpdated (upval), u33 (upval), u34 (upval)
                -- upvalues: FFlagExperienceStateReplayRestoreRecordedClothing (upval), u31 (upval), u38 (upval)
                -- upvalues: restoreRecordedClothing_2 (upval), u26 (upval), u37 (upval), reportRecordedClothing (upval)
                -- upvalues: u36 (upval), finishIfComplete (upval), u20 (upval), a3 (upval), Parent (upval), u35 (upval)
                -- upvalues: fail (upval)
                if not u110 then
                    local v1
                    local v2 = anonymizationFailure()

                    if v2 ~= nil then
                        local v3 = "playback anonymization failed: " .. v2

                        if not u110 then
                            u110 = true
                            u46()

                            if u47 ~= nil then
                                u47()
                            end

                            warn("[VIDEOCAPTURE] failed reason=" .. tostring(v3))
                        end

                        v1 = true
                    else
                        v1 = false
                    end

                    if not v1 then
                        if a1.activateFollowRecordedCamera then
                            a1.activateFollowRecordedCamera(u10)
                        end

                        local maxLoadedFrameNumber = a1.maxLoadedFrameNumber

                        if maxLoadedFrameNumber ~= nil and not (maxLoadedFrameNumber <= 0) then
                            if not u10 and a1.SetPlaying == nil then
                                if u110 then
                                    return
                                end

                                u110 = true
                                u46()

                                if u47 ~= nil then
                                    u47()
                                end

                                warn("[VIDEOCAPTURE] failed reason=" .. tostring("replay controls are unavailable after loading the capture"))

                                return
                            end

                            u46 = connectPlaybackStatusUpdated(function(a1_2, a2)
                                -- Line: 259
                                -- upvalues: u110 (upval), anonymizationFailure (upval), u46 (upval), u47 (upval)
                                -- upvalues: u33 (upval), u34 (upval)
                                -- upvalues: FFlagExperienceStateReplayRestoreRecordedClothing (upval), u31 (upval)
                                -- upvalues: u38 (upval), restoreRecordedClothing_2 (upval), u26 (upval), u37 (upval)
                                -- upvalues: reportRecordedClothing (upval), u36 (upval), finishIfComplete (upval)
                                -- upvalues: a1 (upval), u10 (upval), u20 (upval)
                                if not u110 then
                                    local v1
                                    local v2 = anonymizationFailure()

                                    if v2 ~= nil then
                                        local v3 = "playback anonymization failed: " .. v2

                                        if not u110 then
                                            u110 = true
                                            u46()

                                            if u47 ~= nil then
                                                u47()
                                            end

                                            warn("[VIDEOCAPTURE] failed reason=" .. tostring(v3))
                                        end

                                        v1 = true
                                    else
                                        v1 = false
                                    end

                                    if not v1 then
                                        u33 = a1_2
                                        u34 = a2

                                        if FFlagExperienceStateReplayRestoreRecordedClothing
                                            and u31
                                            and u38 + 60 <= a2 then
                                            u38 = a2
                                            restoreRecordedClothing_2()
                                        end

                                        if u26 and u37 < 600 and a2 >= 600 then
                                            u37 = a2
                                            reportRecordedClothing((math.floor(a2)))
                                        end

                                        if u36 + 600 <= a2 then
                                            u36 = a2
                                            print("[VIDEOCAPTURE] progress frame=" .. (tostring((math.floor(a2)))) .. " percentage=" .. tostring(a1_2))
                                        end

                                        finishIfComplete()

                                        local maxLoadedFrameNumber = a1.maxLoadedFrameNumber

                                        if not u110
                                            and maxLoadedFrameNumber ~= nil
                                            and a2 < maxLoadedFrameNumber - 1
                                            and not u110 then
                                            if u10 then
                                                return
                                            end

                                            local maxLoadedFrameNumber_2 = a1.maxLoadedFrameNumber

                                            if u31 then
                                                if u33 >= 1 then
                                                    if maxLoadedFrameNumber_2 ~= nil
                                                        and u34 < maxLoadedFrameNumber_2
                                                        and a1.SetPlaying ~= nil then
                                                        u33 = 0
                                                        a1.SetPlaying()
                                                    end
                                                elseif u20
                                                    and u33 >= 0.99
                                                    and maxLoadedFrameNumber_2 ~= nil
                                                    and u34 < maxLoadedFrameNumber_2
                                                    and a1.SetPlaying ~= nil then
                                                    u33 = 0
                                                    a1.SetPlaying()
                                                end
                                            end
                                        end
                                    end
                                end
                            end)

                            if u110 then
                                u46()
                            end

                            u31 = true
                            u38 = math.floor(a1.minLoadedFrameNumber or 0)

                            if u26 then
                                reportRecordedClothing((math.floor(a1.minLoadedFrameNumber or 0)))
                            end

                            if FFlagExperienceStateReplayRestoreRecordedClothing then
                                restoreRecordedClothing_2()
                            end

                            print("[VIDEOCAPTURE] started frame=" .. (tostring((math.floor(a1.minLoadedFrameNumber or 0)))) .. " epochMs=" .. (tostring((math.floor(a1.minLoadedEpoch or 0)))) .. " maxFrame=" .. (tostring((math.floor(a1.maxLoadedFrameNumber or 0)))) .. " maxEpochMs=" .. tostring((math.floor(a1.maxLoadedEpoch or 0))))

                            if u10 then
                                u47 = (if not a3 then require(Parent.SourceClockPlaybackDriver).start else if not a3.startSourceClock then require(Parent.SourceClockPlaybackDriver).start else a3.startSourceClock)(
                                    a1,
                                    function(a1)
                                        -- Line: 320
                                        -- upvalues: u34 (upval), u35 (upval), finishIfComplete (upval)
                                        u34 = a1
                                        u35 = a1

                                        finishIfComplete()
                                    end,
                                    fail
                                )
                                return
                            end

                            local SetPlaying = a1.SetPlaying

                            if SetPlaying then
                                SetPlaying()
                            end

                            return
                        end

                        if u110 then
                            return
                        end

                        u110 = true
                        u46()

                        if u47 ~= nil then
                            u47()
                        end

                        warn("[VIDEOCAPTURE] failed reason=" .. tostring("maxLoadedFrameNumber is not positive after loading the capture"))
                    end
                end
            end,
            v1,
            function()
                -- Line: 333
                -- upvalues: u32 (upval), finishIfComplete (upval), u110 (upval), u10 (upval), a1 (upval), u31 (upval)
                -- upvalues: u33 (upval), u20 (upval), u34 (upval)
                u32 = true
                finishIfComplete()

                if not u110 and not u110 then
                    if u10 then
                        return
                    end

                    local maxLoadedFrameNumber = a1.maxLoadedFrameNumber

                    if u31 then
                        if u33 >= 1 then
                            if maxLoadedFrameNumber ~= nil
                                and u34 < maxLoadedFrameNumber
                                and a1.SetPlaying ~= nil then
                                u33 = 0
                                a1.SetPlaying()
                            end
                        elseif u20
                            and u33 >= 0.99
                            and maxLoadedFrameNumber ~= nil
                            and u34 < maxLoadedFrameNumber
                            and a1.SetPlaying ~= nil then
                            u33 = 0
                            a1.SetPlaying()
                        end
                    end
                end
            end,
            function()
                -- Line: 340
                -- upvalues: u110 (upval), u10 (upval), a1 (upval), u31 (upval), u33 (upval), u20 (upval), u34 (upval)
                if not u110 then
                    if u10 then
                        return
                    end

                    local maxLoadedFrameNumber = a1.maxLoadedFrameNumber

                    if u31 then
                        if u33 >= 1 then
                            if maxLoadedFrameNumber ~= nil
                                and u34 < maxLoadedFrameNumber
                                and a1.SetPlaying ~= nil then
                                u33 = 0
                                a1.SetPlaying()
                            end
                        elseif u20
                            and u33 >= 0.99
                            and maxLoadedFrameNumber ~= nil
                            and u34 < maxLoadedFrameNumber
                            and a1.SetPlaying ~= nil then
                            u33 = 0
                            a1.SetPlaying()
                        end
                    end
                end
            end
        )

        return true
    end)

    if not success and not u110 then
        u110 = true
        u46()

        if u47 ~= nil then
            u47()
        end

        warn("[VIDEOCAPTURE] failed reason=" .. tostring(err))
    end
end

return v1