-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.LoadSlices
-- Decompile time: 46.20 ms

local TeleportService = game:GetService("TeleportService")
local ExperienceStateRecordingService = game:GetService("ExperienceStateRecordingService")
local HttpService = game:GetService("HttpService")
local ContentProvider = game:GetService("ContentProvider")
local Players = game:GetService("Players")
local u30 = game:DefineFastFlag("ExperienceStateReplayPreloadAssets", false)
local FFlagExperienceStateReplaySourceClockPlayback = require(script.Parent.Parent.Flags.FFlagExperienceStateReplaySourceClockPlayback)
local FFlagExperienceStateReplayRecordedViewportEvent = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayRecordedViewportEvent)
local u45 = {}
local u51 = game:DefineFastString("ExperienceStateReplayCaptureMetadataUrl", "https://apis.roblox.com/data-model-capture-service/v1/GetCaptureMetadataByEngineContextGuid")

function debugPrint(a1) -- Line: 21
end

function u45.SetLoadedState(a1, a2) -- Line: 27
    debugPrint("playResult minFrameNumber " .. (tostring(a2.minFrameNumber)) .. " maxFrameNumber " .. (tostring(a2.maxFrameNumber)) .. " minEpoch " .. (tostring(a2.minEpoch)) .. " - " .. (tostring((DateTime.fromUnixTimestampMillis(a2.minEpoch):ToIsoDate()))) .. " maxEpoch " .. (tostring(a2.maxEpoch)) .. " - " .. tostring((DateTime.fromUnixTimestampMillis(a2.maxEpoch):ToIsoDate())))

    a1.minLoadedFrameNumber = a2.minFrameNumber
    a1.maxLoadedFrameNumber = a2.maxFrameNumber
    a1.minLoadedEpoch = a2.minEpoch
    a1.maxLoadedEpoch = a2.maxEpoch

    if a1.minOverallEpoch == nil then
        a1.minOverallEpoch = a1.minLoadedEpoch
        a1.maxOverallEpoch = a1.maxLoadedEpoch
    elseif a1.sourceType == Enum.ExperienceStateRecordingLoadSourceType.File then
        a1.minOverallEpoch = math.min(a1.minLoadedEpoch, a1.minOverallEpoch)
        a1.maxOverallEpoch = math.max(a1.maxLoadedEpoch, a1.maxOverallEpoch)
    end

    a1.loadedLengthSeconds = (a1.maxLoadedEpoch - a1.minLoadedEpoch) / 1000
    a1.overallLengthSeconds = (a1.maxOverallEpoch - a1.minOverallEpoch) / 1000
    a1.replayToLoadedStartSeconds = (a1.minLoadedEpoch - a1.minOverallEpoch) / 1000

    debugPrint("minOverallEpoch " .. (tostring(a1.minOverallEpoch)) .. " maxOverallEpoch " .. (tostring(a1.maxOverallEpoch)) .. " overallLengthSeconds " .. (tostring(a1.overallLengthSeconds)) .. " loadedLengthSeconds " .. tostring(a1.loadedLengthSeconds))

    local v1 = a1.loadedLengthSeconds / a1.overallLengthSeconds
    a1.ScrubberLoadProgress.Size = UDim2.new(v1, 0, 1, 0)
    local v2 = a1.replayToLoadedStartSeconds / a1.overallLengthSeconds
    a1.ScrubberLoadProgress.Position = UDim2.new(v2, 0, 0, 0)

    debugPrint("loadedPercent " .. (tostring(v1)) .. " loadedStartPercent " .. tostring(v2))
end

function _getMetadataForUser(a1) -- Line: 85; upvalues: ExperienceStateRecordingService (val)
    local v1 = ExperienceStateRecordingService:ListRecordingsAsync(a1, "")
    print(v1)
end

function u45.decodeCaptureMetadata(a1) -- Line: 92; upvalues: HttpService (val)
    local v1 = HttpService:JSONDecode(a1)
    local metadata = v1 and v1.metadata

    if type(metadata) ~= "table" then
        error("capture metadata response has no metadata object")
    end

    local v2 = tonumber(metadata.placeId)
    local v3 = tonumber(metadata.placeVersion)
    local recordingStartUtcTime = metadata.recordingStartUtcTime
    local recordingEndUtcTime = metadata.recordingEndUtcTime

    if v2 == nil or v3 == nil then
        error("capture metadata is missing placeId/placeVersion")
    end

    return v2, v3, recordingStartUtcTime, recordingEndUtcTime
end

function getMetadataForGuid(a1, a2, a3, a4) -- Line: 110; upvalues: u51 (val), HttpService (val), u45 (val)
    local function fail(a1) -- Line: 123; upvalues: a3 (val)
        if a3 ~= nil then
            a3(a1)
            return
        end

        warn(a1)
    end

    return (a4 or function(a1, a2) -- Line: 132; upvalues: HttpService (upval)
        return (HttpService:RequestInternal(a1)):Start(a2)
    end)(
        {
            Method = "POST",
            Url = u51,
            Body = HttpService:JSONEncode({engineContextGuid = a1}),
            Headers = {["Content-Type"] = "application/json", Accept = "application/json"},
        },
        function(a1_2, a2_2) -- Line: 135; upvalues: a3 (val), HttpService (upval), a2 (val), u45 (upval), a1 (val)
            if not a1_2 then
                local v1 = "Failed to get metadata for GUID: "
                    .. (tostring(a1)) .. " Error: " .. tostring(a2_2 and a2_2.Status)

                if a3 == nil then
                    warn(v1)

                    for k, v in pairs(a2_2) do
                        print(k, v)
                    end
                elseif a3 == nil then
                    warn(v1)
                else
                    a3(v1)
                end

                return nil
            end

            if a3 == nil then
                print(a2_2.Body)

                local metadata = HttpService:JSONDecode(a2_2.Body).metadata
                a2(tonumber(metadata.placeId), (tonumber(metadata.placeVersion)))

                return nil
            end

            local success, err, v2, v3, v4 = pcall(u45.decodeCaptureMetadata, a2_2.Body)

            if not success then
                local v5 = "Failed to decode metadata for GUID "
                    .. (tostring(a1)) .. ": " .. tostring(err)

                if a3 == nil then
                    warn(v5)
                else
                    a3(v5)
                end

                return nil
            end

            local success_2, err_2 = pcall(a2, err, v2, v3, v4)

            if not success_2 then
                local v6 = "Failed to process metadata for GUID "
                    .. (tostring(a1)) .. ": " .. tostring(err_2)

                if a3 == nil then
                    warn(v6)
                else
                    a3(v6)
                end
            end

            return nil
        end
    )
end

u45.getMetadataForGuid = getMetadataForGuid

local function reportCaptureLoadFailure(a1, a2, a3) -- Line: 179
    a1.LoadingOverlay.Visible = false
    a1.state.Loading = false

    warn(a2)

    if a3 ~= nil then
        a3(a2)
    end
end

local function setLoading(a1, a2) -- Line: 188
    a1.LoadingOverlay.Visible = a2
    a1.state.Loading = a2
end

local function resetReplayState(a1) -- Line: 193; upvalues: FFlagExperienceStateReplayRecordedViewportEvent (val)
    a1.minLoadedFrameNumber = 0
    a1.maxLoadedFrameNumber = 0
    a1.minLoadedEpoch = 0
    a1.maxLoadedEpoch = 0
    a1.minOverallEpoch = nil
    a1.maxOverallEpoch = nil
    a1.nextSliceToLoad = nil
    a1.noncontiguousSliceToLoad = nil

    if FFlagExperienceStateReplayRecordedViewportEvent and a1.resetRecordedScreenContext then
        a1.resetRecordedScreenContext()
    end
end

local function prepareReplay(a1, a2, a3, a4)
    -- Line: 208
    -- upvalues: FFlagExperienceStateReplayRecordedViewportEvent (val)
    a1.LoadingOverlay.Visible = true
    a1.state.Loading = true
    a1.minLoadedFrameNumber = 0
    a1.maxLoadedFrameNumber = 0
    a1.minLoadedEpoch = 0
    a1.maxLoadedEpoch = 0
    a1.minOverallEpoch = nil
    a1.maxOverallEpoch = nil
    a1.nextSliceToLoad = nil
    a1.noncontiguousSliceToLoad = nil

    if FFlagExperienceStateReplayRecordedViewportEvent and a1.resetRecordedScreenContext then
        a1.resetRecordedScreenContext()
    end

    a1.recordingsToPlayback = a2
    a1.placeURL = a3
    a1.sourceType = a4
end

function u45.loadGUIDSlices(a1, a2, a3, a4) -- Line: 216
    local v1 = getMetadataForGuid(a2)
    print(v1)
end

function u45.loadGUID(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 221
    -- upvalues: ExperienceStateRecordingService (val), u45 (val), FFlagExperienceStateReplayRecordedViewportEvent (val)
    debugPrint("Loading slices for GUID: " .. tostring(a2))

    local recordingService = if not a7 then
        ExperienceStateRecordingService
    else
        if not a7.recordingService then ExperienceStateRecordingService else a7.recordingService
    local spawn = if not a7 then
        task.spawn
    else
        if not a7.spawn then task.spawn else a7.spawn
    local setLoadedState = if not a7 then
        u45.SetLoadedState
    else
        if not a7.setLoadedState then u45.SetLoadedState else a7.setLoadedState
    local getMetadataForGuid_2 = if not a7 then
        getMetadataForGuid
    else
        if not a7.getMetadataForGuid then getMetadataForGuid else a7.getMetadataForGuid
    local loadSlicesAfterFirst = if not a7 then
        u45.loadSlicesAfterFirst
    else
        if not a7.loadSlicesAfterFirst then
            u45.loadSlicesAfterFirst
        else
            a7.loadSlicesAfterFirst
    local v1 = if a4 == nil then
        nil
    else
        function(a1_2) -- Line: 312; upvalues: a1 (val), a4 (val)
            a1.LoadingOverlay.Visible = false
            a1.state.Loading = false

            warn(a1_2)

            if a4 ~= nil then
                a4(a1_2)
            end
        end

    getMetadataForGuid_2(
        a2,
        function(a1_2, a2_2, a3_2, a4_2)
            -- Line: 246
            -- upvalues: a3 (val), recordingService (val), a2 (val), a1 (val)
            -- upvalues: FFlagExperienceStateReplayRecordedViewportEvent (upval), spawn (val), setLoadedState (val)
            -- upvalues: a5 (val), loadSlicesAfterFirst (val), a4 (val), a6 (val)
            debugPrint("Received metadata - PlaceId: " .. (tostring(a1_2)) .. " PlaceVersion: " .. tostring(a2_2))

            if a3 ~= nil then
                if type(a3_2) ~= "string" or type(a4_2) ~= "string" then
                    error("capture metadata is missing recording timestamps")
                end
            end

            local v1 = if a3 == nil then
                "2024-12-10T00:20:14.556Z"
            else
                if type(a3_2) ~= "string" then "2024-12-10T00:20:14.556Z" else a3_2
            local v2 = if a3 == nil then
                "2026-12-18T00:25:59.412Z"
            else
                if type(a4_2) ~= "string" then "2026-12-18T00:25:59.412Z" else a4_2
            local v3 = recordingService:ListCaptureURLsAsync(a2, v1, v2)
            local PlaceFileURLAsync = recordingService:GetPlaceFileURLAsync(a2_2, a1_2)
            local v4 = a1
            local urls = v3.urls
            local S3Url = Enum.ExperienceStateRecordingLoadSourceType.S3Url
            v4.LoadingOverlay.Visible = true
            v4.state.Loading = true
            v4.minLoadedFrameNumber = 0
            v4.maxLoadedFrameNumber = 0
            v4.minLoadedEpoch = 0
            v4.maxLoadedEpoch = 0
            v4.minOverallEpoch = nil
            v4.maxOverallEpoch = nil
            v4.nextSliceToLoad = nil
            v4.noncontiguousSliceToLoad = nil

            if FFlagExperienceStateReplayRecordedViewportEvent and v4.resetRecordedScreenContext then
                v4.resetRecordedScreenContext()
            end

            v4.recordingsToPlayback = urls
            v4.placeURL = PlaceFileURLAsync
            v4.sourceType = S3Url

            for i, j in a1.recordingsToPlayback do
                debugPrint("Recording " .. (tostring(i)) .. " " .. j)
            end

            spawn(function()
                -- Line: 273
                -- upvalues: recordingService (upval), a1 (upval), setLoadedState (upval), a3 (upval), a5 (upval)
                -- upvalues: spawn (upval), loadSlicesAfterFirst (upval), a4 (upval), a6 (upval)
                local success, err = pcall(function()
                    -- Line: 274
                    -- upvalues: recordingService (upval), a1 (upval), setLoadedState (upval), a3 (upval), a5 (upval)
                    -- upvalues: spawn (upval), loadSlicesAfterFirst (upval), a4 (upval), a6 (upval)
                    local v1 = recordingService:LoadPlaybackAsync(a1.recordingsToPlayback[1], a1.placeURL, Enum.ExperienceStateRecordingLoadMode.NewReplay, a1.sourceType)
                    setLoadedState(a1, v1)

                    a1.nextSliceToLoad = 2
                    local v2 = a1
                    v2.LoadingOverlay.Visible = false
                    v2.state.Loading = false

                    if a3 == nil then
                        a1.ControlButtons(a1.PlayButton)
                    else
                        a3()
                    end

                    if #a1.recordingsToPlayback == 1 and a5 ~= nil then
                        a5()
                        return
                    end

                    spawn(function()
                        -- Line: 294
                        -- upvalues: loadSlicesAfterFirst (upval), a1 (upval), a5 (upval), a4 (upval), a6 (upval)
                        loadSlicesAfterFirst(a1, a5, a4, a6)
                    end)
                end)

                if not success then
                    local v1 = "Failed to load initial slice because " .. tostring(err)
                    a1.LoadingLabel.Text = "Failed To Load Initial Slice, See Logs"

                    if a4 == nil then
                        warn(v1)
                    else
                        local v2 = a1
                        local v3 = a4
                        v2.LoadingOverlay.Visible = false
                        v2.state.Loading = false

                        warn(v1)

                        if v3 ~= nil then
                            v3(v1)
                        end
                    end
                end
            end)
        end,
        v1
    )
end

function u45.preloadAssets(a1) -- Line: 319; upvalues: Players (val), ContentProvider (val)
    local v1 = {}
    local roots = if not a1 or not a1.roots then {workspace, Players} else a1.roots
    local contentProvider = if not a1 then
        ContentProvider
    else
        if not a1.contentProvider then ContentProvider else a1.contentProvider
    local v2 = nil
    local v3 = nil

    for i, j in roots, v2, v3 do
        for k, n in j:GetDescendants() do
            if n:IsA("MeshPart")
                or n:IsA("ImageLabel")
                or n:IsA("ImageButton")
                or n:IsA("Decal")
                or n:IsA("Texture")
                or n:IsA("SpecialMesh")
                or n:IsA("Sound")
                or n:IsA("ParticleEmitter")
                or n:IsA("Beam") then
                table.insert(v1, n)
            end
        end
    end

    if #v1 > 0 then
        print("[PreloadAsync] preloading " .. (tostring(#v1)) .. " asset instances")
        contentProvider:PreloadAsync(v1)
        print("[PreloadAsync] completed")
    end
end

function u45.loadFileForCapture(a1, a2, a3, a4, a5, a6)
    -- Line: 351
    -- upvalues: ExperienceStateRecordingService (val), u45 (val), FFlagExperienceStateReplayRecordedViewportEvent (val)
    -- upvalues: u30 (val)
    local recordingService = if not a6 then
        ExperienceStateRecordingService
    else
        if not a6.recordingService then ExperienceStateRecordingService else a6.recordingService
    local spawn = if not a6 then
        task.spawn
    else
        if not a6.spawn then task.spawn else a6.spawn
    local setLoadedState = if not a6 then
        u45.SetLoadedState
    else
        if not a6.setLoadedState then u45.SetLoadedState else a6.setLoadedState
    local preloadAssets = if not a6 then
        u45.preloadAssets
    else
        if not a6.preloadAssets then u45.preloadAssets else a6.preloadAssets
    local File = Enum.ExperienceStateRecordingLoadSourceType.File
    a1.LoadingOverlay.Visible = true
    a1.state.Loading = true
    a1.minLoadedFrameNumber = 0
    a1.maxLoadedFrameNumber = 0
    a1.minLoadedEpoch = 0
    a1.maxLoadedEpoch = 0
    a1.minOverallEpoch = nil
    a1.maxOverallEpoch = nil
    a1.nextSliceToLoad = nil
    a1.noncontiguousSliceToLoad = nil

    if FFlagExperienceStateReplayRecordedViewportEvent and a1.resetRecordedScreenContext then
        a1.resetRecordedScreenContext()
    end

    a1.recordingsToPlayback = nil
    a1.placeURL = nil
    a1.sourceType = File

    if a5 == nil then
        a1.LoadingOverlay.Visible = false
        a1.state.Loading = false

        warn("FILE capture source is missing its exact slice count")

        if a4 ~= nil then
            a4("FILE capture source is missing its exact slice count")
        end

        return
    end

    if not (a5 <= 0) then
        local function finishCapture() -- Line: 382; upvalues: u30 (upval), preloadAssets (val), a1 (val), a3 (val)
            if u30 then
                preloadAssets()
            end

            a1.LoadingOverlay.Visible = false
            a1.state.Loading = false

            a3()
        end

        spawn(function()
            -- Line: 390
            -- upvalues: a5 (val), a2 (val), recordingService (val), a1 (val), setLoadedState (val), u30 (upval)
            -- upvalues: preloadAssets (val), a3 (val), a4 (val)
            local u0 = "load local DMR"
            local success, err = pcall(function()
                -- Line: 392
                -- upvalues: a5 (upval), a2 (upval), u0 (ref), recordingService (upval), a1 (upval)
                -- upvalues: setLoadedState (upval), u30 (upval), preloadAssets (upval), a3 (upval)
                local v1, v2
                local v3 = 0

                while v3 < a5 do
                    v1 = string.format("%s/slices/slice_%02d.dmct", a2, v3)
                    u0 = "load DMR slice " .. v1
                    v2 = recordingService:LoadPlaybackAsync(v1, nil, if v3 ~= 0 then Enum.ExperienceStateRecordingLoadMode.ContiguousSlice else Enum.ExperienceStateRecordingLoadMode.NewReplay, a1.sourceType)
                    u0 = "update loaded state for " .. v1

                    setLoadedState(a1, v2)

                    v3 = v3 + 1
                end

                u0 = "finish local DMR capture load"

                if u30 then
                    preloadAssets()
                end

                v1 = a1
                v1.LoadingOverlay.Visible = false
                v1.state.Loading = false

                a3()
            end)

            if not success then
                local v1 = a1
                local v2 = "Failed to " .. u0 .. " because " .. tostring(err)
                v1.LoadingOverlay.Visible = false
                v1.state.Loading = false

                warn(v2)

                if a4 ~= nil then
                    a4(v2)
                end
            end
        end)

        return
    end

    local v1 = "FILE capture source has invalid slice count "
        .. (tostring(a5)) .. "; expected a positive integer"
    a1.LoadingOverlay.Visible = false
    a1.state.Loading = false

    warn(v1)

    if a4 ~= nil then
        a4(v1)
    end
end

function u45.loadRwsForCapture(a1, a2, a3, a4, a5)
    -- Line: 423
    -- upvalues: ExperienceStateRecordingService (val), u45 (val), FFlagExperienceStateReplayRecordedViewportEvent (val)
    -- upvalues: u30 (val)
    local recordingService = if not a5 then
        ExperienceStateRecordingService
    else
        if not a5.recordingService then ExperienceStateRecordingService else a5.recordingService
    local spawn = if not a5 then
        task.spawn
    else
        if not a5.spawn then task.spawn else a5.spawn
    local setLoadedState = if not a5 then
        u45.SetLoadedState
    else
        if not a5.setLoadedState then u45.SetLoadedState else a5.setLoadedState
    local preloadAssets = if not a5 then
        u45.preloadAssets
    else
        if not a5.preloadAssets then u45.preloadAssets else a5.preloadAssets
    local rwsSourceType = if not a5 then
        Enum.ExperienceStateRecordingLoadSourceType.Rws
    else
        if not a5.rwsSourceType then
            Enum.ExperienceStateRecordingLoadSourceType.Rws
        else
            a5.rwsSourceType

    if a2 == "" then
        a1.LoadingOverlay.Visible = false
        a1.state.Loading = false

        warn("RWS capture source has an empty directory")

        if a4 ~= nil then
            a4("RWS capture source has an empty directory")
        end

        return
    end

    a1.LoadingOverlay.Visible = true
    a1.state.Loading = true
    a1.minLoadedFrameNumber = 0
    a1.maxLoadedFrameNumber = 0
    a1.minLoadedEpoch = 0
    a1.maxLoadedEpoch = 0
    a1.minOverallEpoch = nil
    a1.maxOverallEpoch = nil
    a1.nextSliceToLoad = nil
    a1.noncontiguousSliceToLoad = nil

    if FFlagExperienceStateReplayRecordedViewportEvent and a1.resetRecordedScreenContext then
        a1.resetRecordedScreenContext()
    end

    a1.recordingsToPlayback = {a2}
    a1.placeURL = nil
    a1.sourceType = rwsSourceType

    spawn(function()
        -- Line: 447
        -- upvalues: recordingService (val), a2 (val), a1 (val), setLoadedState (val), u30 (upval), preloadAssets (val)
        -- upvalues: a3 (val), a4 (val)
        local success, err = pcall(function()
            -- Line: 448
            -- upvalues: recordingService (upval), a2 (upval), a1 (upval), setLoadedState (upval), u30 (upval)
            -- upvalues: preloadAssets (upval), a3 (upval)
            local v1 = recordingService:LoadPlaybackAsync(a2, nil, Enum.ExperienceStateRecordingLoadMode.NewReplay, a1.sourceType)
            setLoadedState(a1, v1)

            if u30 then
                preloadAssets()
            end

            local v2 = a1
            v2.LoadingOverlay.Visible = false
            v2.state.Loading = false

            a3()
        end)

        if not success then
            local v1 = a1
            local v2 = "Failed to load local RWS capture because " .. tostring(err)
            v1.LoadingOverlay.Visible = false
            v1.state.Loading = false

            warn(v2)

            if a4 ~= nil then
                a4(v2)
            end
        end
    end)
end

function u45.loadForCapture(a1, a2, a3, a4, a5, a6)
    -- Line: 473
    -- upvalues: FFlagExperienceStateReplaySourceClockPlayback (val), u45 (val), u30 (val)
    local v1 = require(script.Parent.ResolveReplaySource).resolve(a2)

    if v1.kind == "rws" then
        if not FFlagExperienceStateReplaySourceClockPlayback then
            a4("RWS capture source requires source-clock playback")
            return
        end

        u45.loadRwsForCapture(
            a1,
            v1.dir,
            function() -- Line: 488; upvalues: a5 (val), a3 (val)
                a5()
                a3()
            end,
            a4
        )

        return
    end

    if v1.kind == "file" then
        u45.loadFileForCapture(
            a1,
            v1.dir,
            function() -- Line: 493; upvalues: a5 (val), a3 (val)
                a5()
                a3()
            end,
            a4,
            v1.sliceCount
        )
        return
    end

    u45.loadGUID(
        a1,
        v1.guid,
        function() -- Line: 501; upvalues: u30 (upval), u45 (upval), a3 (val)
            if u30 then
                u45.preloadAssets()
            end

            a3()
        end,
        a4,
        function() -- Line: 508; upvalues: a5 (val)
            a5()
        end,
        a6
    )
end

function u45.experienceCallback(a1) -- Line: 516; upvalues: TeleportService (val), u45 (val)
    local LocalPlayerTeleportData = TeleportService:GetLocalPlayerTeleportData()

    if LocalPlayerTeleportData then
        if LocalPlayerTeleportData.directGuid then
            u45.loadGUID(a1, LocalPlayerTeleportData.directGuid)
            return
        end

        debugPrint("No direct GUID found in teleport data, falling back to loading slices")
        u45.loadSlices(a1)
    end
end

function u45.loadSlices(a1)
    -- Line: 530
    -- upvalues: FFlagExperienceStateReplayRecordedViewportEvent (val), TeleportService (val)
    -- upvalues: ExperienceStateRecordingService (val), u45 (val)
    a1.LoadingOverlay.Visible = true
    a1.state.Loading = true
    a1.minLoadedFrameNumber = 0
    a1.maxLoadedFrameNumber = 0
    a1.minLoadedEpoch = 0
    a1.maxLoadedEpoch = 0
    a1.minOverallEpoch = nil
    a1.maxOverallEpoch = nil
    a1.nextSliceToLoad = nil
    a1.noncontiguousSliceToLoad = nil

    if FFlagExperienceStateReplayRecordedViewportEvent and a1.resetRecordedScreenContext then
        a1.resetRecordedScreenContext()
    end

    local LocalPlayerTeleportData = TeleportService:GetLocalPlayerTeleportData()
    a1.recordingsToPlayback = {"/path/to/default/file"}
    a1.sourceType = Enum.ExperienceStateRecordingLoadSourceType.File

    if LocalPlayerTeleportData then
        a1.recordingsToPlayback = LocalPlayerTeleportData.captureURLs

        if LocalPlayerTeleportData.startTime then
            a1.minOverallEpoch = LocalPlayerTeleportData.startTime.UnixTimestampMillis
        end

        if LocalPlayerTeleportData.endTime then
            a1.maxOverallEpoch = LocalPlayerTeleportData.endTime.UnixTimestampMillis
        end

        a1.sourceType = Enum.ExperienceStateRecordingLoadSourceType:FromValue(LocalPlayerTeleportData.sourceType)
        a1.placeURL = LocalPlayerTeleportData.placeURL
    end

    for i, j in a1.recordingsToPlayback do
        debugPrint("Recording " .. (tostring(i)) .. " " .. j)
    end

    task.spawn(function() -- Line: 562; upvalues: ExperienceStateRecordingService (upval), a1 (val), u45 (upval)
        local success, err = pcall(function()
            -- Line: 563
            -- upvalues: ExperienceStateRecordingService (upval), a1 (upval), u45 (upval)
            local v1 = ExperienceStateRecordingService:LoadPlaybackAsync(a1.recordingsToPlayback[1], a1.placeURL, Enum.ExperienceStateRecordingLoadMode.NewReplay, a1.sourceType)
            u45.SetLoadedState(a1, v1)

            a1.nextSliceToLoad = 2
            local v2 = a1
            v2.LoadingOverlay.Visible = false
            v2.state.Loading = false

            a1.ControlButtons(a1.PlayButton)
            task.spawn(u45.loadSlicesAfterFirst, a1)
        end)

        if not success then
            a1.LoadingLabel.Text = "Failed To Load Initial Slice, See Logs"
            warn("Failed to load initial slice because " .. tostring(err))
        end
    end)
end

function u45.loadSlicesAfterFirst(a1, a2, a3, a4, a5)
    -- Line: 585
    -- upvalues: ExperienceStateRecordingService (val), u45 (val)
    local recordingService = if not a5 then
        ExperienceStateRecordingService
    else
        if not a5.recordingService then ExperienceStateRecordingService else a5.recordingService
    local wait = if not a5 then
        task.wait
    else
        if not a5.wait then task.wait else a5.wait
    local setLoadedState = if not a5 then
        u45.SetLoadedState
    else
        if not a5.setLoadedState then u45.SetLoadedState else a5.setLoadedState
    local success, err = pcall(function()
        -- Line: 593
        -- upvalues: wait (val), a2 (val), a1 (val), recordingService (val), setLoadedState (val), a4 (val)
        local nextSliceToLoad, v1
        local v2 = 0

        while true do
            wait(1)

            if a2 == nil then
                if a1.noncontiguousSliceToLoad ~= nil then
                    v1 = a1.recordingsToPlayback[a1.noncontiguousSliceToLoad]
                    debugPrint("loading noncontiguous " .. (tostring(a1.noncontiguousSliceToLoad)) .. " url " .. v1)
                    setLoadedState(a1, (recordingService:LoadPlaybackAsync(v1, nil, Enum.ExperienceStateRecordingLoadMode.NoncontiguousSlice, a1.sourceType)))
                    recordingService:SetPlaybackPercentage((a1.playbackSecondToFetch - a1.replayToLoadedStartSeconds) / a1.loadedLengthSeconds)

                    a1.LoadingOverlay.Visible = false
                    a1.state.Loading = false
                    v2 = 0
                    a1.nextSliceToLoad = a1.noncontiguousSliceToLoad + 1
                    a1.noncontiguousSliceToLoad = nil
                elseif not (a1.nextSliceToLoad <= #a1.recordingsToPlayback) or not (v2 >= 4) then
                    v2 = v2 + 1
                else
                    v1 = a1.recordingsToPlayback[a1.nextSliceToLoad]
                    debugPrint("loading contiguous " .. (tostring(a1.nextSliceToLoad)) .. " url " .. v1)
                    setLoadedState(a1, (recordingService:LoadPlaybackAsync(v1, nil, Enum.ExperienceStateRecordingLoadMode.ContiguousSlice, a1.sourceType)))

                    a1.nextSliceToLoad = a1.nextSliceToLoad + 1

                    if a4 ~= nil then
                        a4()
                    end

                    v2 = 0
                end

                continue
            end

            nextSliceToLoad = a1.nextSliceToLoad

            if #a1.recordingsToPlayback < nextSliceToLoad then
                break
            end

            if a1.noncontiguousSliceToLoad ~= nil then
                v1 = a1.recordingsToPlayback[a1.noncontiguousSliceToLoad]
                debugPrint("loading noncontiguous " .. (tostring(a1.noncontiguousSliceToLoad)) .. " url " .. v1)
                setLoadedState(a1, (recordingService:LoadPlaybackAsync(v1, nil, Enum.ExperienceStateRecordingLoadMode.NoncontiguousSlice, a1.sourceType)))
                recordingService:SetPlaybackPercentage((a1.playbackSecondToFetch - a1.replayToLoadedStartSeconds) / a1.loadedLengthSeconds)

                a1.LoadingOverlay.Visible = false
                a1.state.Loading = false
                v2 = 0
                a1.nextSliceToLoad = a1.noncontiguousSliceToLoad + 1
                a1.noncontiguousSliceToLoad = nil
            elseif not (a1.nextSliceToLoad <= #a1.recordingsToPlayback) or not (v2 >= 4) then
                v2 = v2 + 1
            else
                v1 = a1.recordingsToPlayback[a1.nextSliceToLoad]
                debugPrint("loading contiguous " .. (tostring(a1.nextSliceToLoad)) .. " url " .. v1)
                setLoadedState(a1, (recordingService:LoadPlaybackAsync(v1, nil, Enum.ExperienceStateRecordingLoadMode.ContiguousSlice, a1.sourceType)))

                a1.nextSliceToLoad = a1.nextSliceToLoad + 1

                if a4 ~= nil then
                    a4()
                end

                v2 = 0
            end
        end

        a2()
    end)

    if not success then
        local v1 = "Failed to load later slice because " .. tostring(err)
        a1.LoadingLabel.Text = "Failed To Load Later Slice, See Logs"

        if a3 == nil then
            warn(v1)
        else
            a1.LoadingOverlay.Visible = false
            a1.state.Loading = false

            warn(v1)

            if a3 ~= nil then
                a3(v1)
            end
        end
    end
end

function u45.loadNoncontiguousSlice(a1, a2) -- Line: 678
    if a1.noncontiguousSliceToLoad ~= nil then
        warn("skipping non-contiguous slice load as still waiting for last jump")
    end

    a1.LoadingOverlay.Visible = true
    a1.state.Loading = true
    local v1 = a2 * a1.overallLengthSeconds
    local v2 = math.floor(v1 / 60)
    a1.noncontiguousSliceToLoad = math.min(v2 + 1, #a1.recordingsToPlayback)
    a1.playbackSecondToFetch = v1

    debugPrint("percentOverallLength " .. (tostring(a2)) .. " playbackSecondToFetch " .. (tostring(v1)) .. " playbackMinuteToFetch " .. (tostring(v2)) .. " nextSliceToLoad " .. tostring(a1.nextSliceToLoad))
end

return u45