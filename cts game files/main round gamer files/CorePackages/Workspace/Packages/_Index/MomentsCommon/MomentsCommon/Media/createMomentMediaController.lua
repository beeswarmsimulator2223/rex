-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.createMomentMediaController
-- Decompile time: 22.60 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)

require(Parent.MomentsTypes)
require(MomentsCommon.Media.MediaTypes)

local createAudioGraph = require(MomentsCommon.Media.createAudioGraph)
local mediaRoot = require(MomentsCommon.Media.mediaRoot)

require(MomentsCommon.Media.mediaNodeRegistry)

local defaultMediaNodeRegistry = require(MomentsCommon.Media.defaultMediaNodeRegistry)
local preloadConstants = require(MomentsCommon.Media.Preload.preloadConstants)
local FFlagMomentsVideoPermissionContextFix = require(MomentsCommon.Flags.FFlagMomentsVideoPermissionContextFix)
local FFlagMomentsOptimisticProfilePending = require(Parent.SharedFlags).FFlagMomentsOptimisticProfilePending
local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed

require(MomentsCommon.Media.Nodes.createVideoNode)
require(MomentsCommon.Media.Nodes.createScreenshotNode)
require(MomentsCommon.Media.Nodes.createMusicNode)
require(MomentsCommon.Media.Nodes.createTtsNode)

local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local GetFFlagMomentsStickerButton = require(MomentsCommon.Flags.GetFFlagMomentsStickerButton)
local loopEpsilonSeconds = preloadConstants.loopEpsilonSeconds

return function(a1, a2)
    -- Line: 108
    -- upvalues: defaultMediaNodeRegistry (val), mediaRoot (val), createAudioGraph (val)
    -- upvalues: FFlagMomentsVideoPermissionContextFix (val), FFlagMomentsRenderAvatarPostsInFeed (val)
    -- upvalues: FFlagMomentsOptimisticProfilePending (val), GetFFlagMomentsStickerButton (val), createSignal (val)
    -- upvalues: createComputed (val), Cryo (val), loopEpsilonSeconds (val)
    -- types: a2: table
    local audioStem, getAudioSource, render, v1, v2
    local services = a2.services
    local registry = a2.registry or defaultMediaNodeRegistry()
    local u10 = a1.captureType == Enum.CaptureType.Video
    local edits = a1.edits
    local ttsAudios = if edits == nil then nil else edits.ttsAudios
    local v3 = false

    if ttsAudios ~= nil then
        for i, j in ttsAudios do
            if j.assetId ~= nil then
                v3 = true
                break
            end
        end
    end

    local localTts = a1.localTts

    if localTts ~= nil then
        v3 = true
    end

    local u44 = mediaRoot(a1.momentId, a2.parent)
    local folder = u44.folder
    local u54 = createAudioGraph(
        folder,
        a2.audioDeviceOutput,
        {masterVolume = a2.masterVolume, enableDucking = v3}
    )
    local u55 = {}
    local u56 = {}

    local function addNode(a1) -- Line: 147; upvalues: u55 (val), u56 (val)
        table.insert(u55, a1)

        u56[a1.id] = a1
    end

    local u58 = nil
    local u185 = nil

    if not u10 then
        local create_2 = registry.create
        local v4 = {
            id = "screenshot",
            kind = "screenshot",
            image = if not FFlagMomentsRenderAvatarPostsInFeed then
                a1.content.Uri
            else
                if a1.isExternalBase ~= true then a1.content.Uri else nil,
        }
        v4.imageContent = if not FFlagMomentsRenderAvatarPostsInFeed then
            if not FFlagMomentsOptimisticProfilePending then nil else a1.content
        else
            if a1.isExternalBase == true then
                a1.content
            else
                if not FFlagMomentsOptimisticProfilePending then nil else a1.content
        v4.poster = if a1.posterContent == nil then nil else a1.posterContent.Uri
        v4.posterContent = if not FFlagMomentsOptimisticProfilePending then nil else a1.posterContent
        v4.parent = folder
        u185 = (create_2("screenshot", v4, services))
    else
        u58 = (registry.create(
            "video",
            {
                id = "video",
                kind = "video",
                zIndex = 0,
                content = a1.content,
                preloadContent = if not FFlagMomentsVideoPermissionContextFix then nil else a1.preloadContent,
                region = if edits == nil then nil else edits.trim,
                parent = folder,
                cornerRadius = a1.cornerRadius,
            },
            services
        ))
    end

    table.insert(u55, v1)

    u56[v1.id] = v1
    local u237 = nil

    if edits ~= nil and edits.music ~= nil then
        local v5 = registry.create(
            "music",
            {
                id = "music",
                kind = "music",
                assetId = edits.music.assetId,
                startTime = edits.music.startTime,
                parent = folder,
            },
            services
        )
        u237 = v5

        table.insert(u55, v5)

        u56[v5.id] = v5
    end

    local u247 = u237 ~= nil
    local u248 = {}

    if ttsAudios ~= nil then
        local v6

        for k, n in ttsAudios do
            if n.assetId ~= nil then
                v6 = registry.create(
                    "tts",
                    {
                        kind = "tts",
                        id = ("tts:%*"):format(k - 1),
                        assetId = n.assetId,
                        assetAccessContext = n.assetAccessContext,
                        startTime = n.startTime,
                        parent = folder,
                    },
                    services
                )
                table.insert(u248, v6)
                table.insert(u55, v6)

                u56[v6.id] = v6
            end
        end
    end

    if localTts ~= nil then
        local v7 = registry.create(
            "tts",
            {
                kind = "tts",
                id = ("tts:%*"):format(#u248),
                text = localTts.text,
                voiceId = localTts.voiceId,
                startTime = localTts.startTime,
                parent = folder,
            },
            services
        )
        table.insert(u248, v7)
        table.insert(u55, v7)

        u56[v7.id] = v7
    end

    if edits ~= nil and edits.textOverlays ~= nil then
        for m, i5 in edits.textOverlays do
            v2 = registry.create(
                "text",
                {kind = "text", id = ("text:%*"):format(m - 1), overlay = i5},
                services
            )
            table.insert(u55, v2)

            u56[v2.id] = v2
        end
    end

    if GetFFlagMomentsStickerButton() and edits ~= nil and edits.stickerOverlays ~= nil then
        for i6, i7 in edits.stickerOverlays do
            v2 = registry.create(
                "sticker",
                {kind = "sticker", id = ("sticker:%*"):format(i6 - 1), overlay = i7},
                services
            )
            table.insert(u55, v2)

            u56[v2.id] = v2
        end
    end

    local u433 = {}

    for i8, i9 in u55 do
        if i9.usesDecoder then
            table.insert(u433, i9)
        end
    end

    local v8 = {}

    for i10, i11 in u55 do
        render = i11.render

        if render ~= nil then
            table.insert(
                v8,
                {id = i11.id, zIndex = i11.zIndex or 0, render = render}
            )
        end
    end

    table.sort(
        v8,
        function(a1, a2) -- Line: 289
            return a1.zIndex < a2.zIndex
        end
    )

    local v9 = createSignal(v8)
    local u465 = {}

    local function addStem(a1) -- Line: 301; upvalues: u465 (val), u54 (val)
        local audioStem = a1.audioStem
        local getAudioSource = a1.getAudioSource

        if audioStem ~= nil and getAudioSource ~= nil and u465[audioStem.stemId] == nil then
            u465[audioStem.stemId] = (u54.addStem(audioStem.stemId, getAudioSource(), audioStem.defaultVolume, audioStem.role))
        end
    end

    local function removeStem(a1) -- Line: 309; upvalues: u465 (val)
        local audioStem = a1.audioStem

        if audioStem == nil then
            return
        end

        local v1 = u465[audioStem.stemId]

        if v1 ~= nil then
            v1()

            u465[audioStem.stemId] = nil
        end
    end

    for i12, i13 in u55 do
        if i13.getAudioSource ~= nil and not i13.usesDecoder then
            audioStem = i13.audioStem
            getAudioSource = i13.getAudioSource

            if audioStem ~= nil and getAudioSource ~= nil and u465[audioStem.stemId] == nil then
                u465[audioStem.stemId] = (u54.addStem(audioStem.stemId, getAudioSource(), audioStem.defaultVolume, audioStem.role))
            end
        end
    end

    local u482, u483 = createSignal(false)
    local u486, u487 = createSignal(false)
    local u490, u491 = createSignal(false)
    local Loading, Loading_2 = createSignal("Loading")
    local u498, u499 = createSignal(nil)
    local u502, u503 = createSignal(0)
    local u506, u507 = createSignal(false)
    local u508 = false
    local u509 = nil
    local getPosition = if u58 == nil then u185.getPosition else u58.getPosition
    local v10 = createComputed(function(a1) -- Line: 356; upvalues: u490 (val), u486 (val), u482 (val)
        if u490(a1) then
            return "Playing"
        end

        if u486(a1) then
            return "Decoded"
        end

        if u482(a1) then
            return "Downloaded"
        end

        return "Idle"
    end)
    local u532 = createComputed(
        function(a1_2)
            -- Line: 370
            -- upvalues: u58 (ref), u486 (val), u482 (val), u185 (ref), FFlagMomentsRenderAvatarPostsInFeed (upval)
            -- upvalues: a1 (val), Loading (val), u498 (val), u490 (val), u506 (val)
            local v1, v2, v3, v4, v5
            local v6 = nil

            if u58 == nil then
                v5 = u185

                if not FFlagMomentsRenderAvatarPostsInFeed or a1.isExternalBase ~= true then
                    local v7 = v5.getFailureReason(a1_2)
                    v1 = if v7 == nil then
                        if not v5.getIsImageLoaded(a1_2) then "Loading" else "Ready"
                    else
                        "Failed"
                    v4 = v7
                else
                    v1 = Loading(a1_2)
                    v4 = u498(a1_2)
                end

                v2 = v5.getDuration()
                v3 = v5.getDuration()
            else
                v5 = u58.getFailureReason(a1_2)
                v1 = if v5 == nil then
                    if not u58.getIsLoaded(a1_2) then
                        if u486(a1_2) then "Loading" else if not u482(a1_2) then "Idle" else "Loading"
                    else
                        "Ready"
                else
                    "Failed"
                v4 = v5
                v6 = u58.getResolution(a1_2)
                v2 = u58.getDuration(a1_2)
                v3 = u58.getTimeLength(a1_2)
            end

            return {
                readiness = v1,
                resolution = v6,
                duration = v2,
                timeLength = v3,
                isPlaying = u490(a1_2),
                isMuted = u506(a1_2),
                failureReason = v4,
            }
        end,
        Cryo.Dictionary.equals
    )
    local u533 = nil
    local u534 = 0

    local function startRealignLoop()
        -- Line: 428
        -- upvalues: u533 (ref), u237 (ref), u248 (val), u534 (ref), getPosition (val), services (val), u508 (ref)
        -- upvalues: loopEpsilonSeconds (upval)
        if u533 ~= nil then
            return
        end

        if u237 == nil and #u248 == 0 then
            return
        end

        u534 = getPosition(false)
        u533 = services.runService.RenderStepped:Connect(function()
            -- Line: 433
            -- upvalues: u508 (upval), getPosition (upval), u534 (upval), loopEpsilonSeconds (upval), u237 (upval)
            -- upvalues: u248 (upval)
            if u508 then
                return
            end

            local v1 = getPosition(false)

            if v1 < u534 - loopEpsilonSeconds then
                if u237 ~= nil then
                    u237.realignToRegionStart()
                end

                for i, j in u248 do
                    j.realignToRegionStart()
                end
            end

            for k, n in u248 do
                n.syncToClock(v1)
            end

            u534 = v1
        end)
    end

    local function stopRealignLoop() -- Line: 452; upvalues: u533 (ref)
        if u533 ~= nil then
            u533:Disconnect()

            u533 = nil
        end
    end

    local function isVideoReadyForPlayback() -- Line: 515; upvalues: u58 (ref)
        local v1 = true

        if u58 ~= nil then
            v1 = u58.isPlaybackReady()
        end

        return v1
    end

    local function play()
        -- Line: 519
        -- upvalues: u508 (ref), u58 (ref), u509 (ref), u237 (ref), u248 (val), u185 (ref), u55 (val), getPosition (val)
        -- upvalues: u491 (val), u533 (ref), u534 (ref), services (val), loopEpsilonSeconds (upval)
        if not u508 then
            local v1 = true

            if u58 ~= nil then
                v1 = u58.isPlaybackReady()
            end

            if v1 then
                local play
                v1 = u509
                u509 = nil

                if u237 ~= nil then
                    u237.realignToRegionStart()
                end

                for i, j in u248 do
                    j.realignToRegionStart()
                end

                if u185 ~= nil then
                    u185.seek(0)
                end

                for k, n in u55 do
                    play = n.play

                    if play ~= nil then
                        play()
                    end
                end

                if v1 ~= nil and v1 > 0 then
                    local seek

                    for m, i5 in u55 do
                        seek = i5.seek

                        if seek ~= nil then
                            seek(v1)
                        end
                    end
                end

                for i6, i7 in u248 do
                    i7.syncToClock(getPosition(false))
                end

                u491(true)

                if u533 == nil then
                    if u237 == nil and #u248 == 0 then
                        return
                    end

                    u534 = getPosition(false)
                    u533 = services.runService.RenderStepped:Connect(function()
                        -- Line: 433
                        -- upvalues: u508 (upval), getPosition (upval), u534 (upval), loopEpsilonSeconds (upval)
                        -- upvalues: u237 (upval), u248 (upval)
                        if u508 then
                            return
                        end

                        local v1 = getPosition(false)

                        if v1 < u534 - loopEpsilonSeconds then
                            if u237 ~= nil then
                                u237.realignToRegionStart()
                            end

                            for i, j in u248 do
                                j.realignToRegionStart()
                            end
                        end

                        for k, n in u248 do
                            n.syncToClock(v1)
                        end

                        u534 = v1
                    end)
                end
            end
        end
    end

    local function pauseAndRemember(a1)
        -- Line: 571
        -- upvalues: u508 (ref), u58 (ref), u509 (ref), getPosition (val), u55 (val), u491 (val), u533 (ref)
        -- types: a1: number
        local pause

        if u508 then
            return
        end

        if u58 ~= nil then
            u509 = math.max(0, (getPosition(false)) - a1)
        end

        for i, j in u55 do
            pause = j.pause

            if pause ~= nil then
                pause()
            end
        end

        u491(false)

        if u533 ~= nil then
            u533:Disconnect()

            u533 = nil
        end
    end

    return {
        getState = u532,
        getPosition = getPosition,
        getUserToggleNonce = u502,
        getVisualLayers = v9,
        getResourceLevel = v10,
        audio = {
            setVolume = function(a1, a2) -- Line: 687; upvalues: u508 (ref), u54 (val); types: a1: string, a2: number
                if not u508 then
                    u54.setVolume(a1, a2)
                end
            end,
            setMuted = function(a1, a2) -- Line: 692; upvalues: u508 (ref), u54 (val); types: a1: string, a2: boolean
                if not u508 then
                    u54.setMuted(a1, a2)
                end
            end,
            setMasterMuted = function(a1) -- Line: 646; upvalues: u508 (ref), u54 (val), u507 (val); types: a1: boolean
                if u508 then
                    return
                end

                u54.setMasterMuted(a1)
                u507(a1)
            end,
        },
        download = function() -- Line: 459; upvalues: u508 (ref), u55 (val), u483 (val)
            if u508 then
                return
            end

            for i, j in u55 do
                j.download()
            end

            if u508 then
                return
            end

            u483(true)
        end,
        decode = function() -- Line: 477; upvalues: u508 (ref), u433 (val), u465 (val), u54 (val), u247 (val), u487 (val)
            local audioStem, decode, getAudioSource

            if u508 then
                return
            end

            local v1 = nil
            local v2 = nil

            for i, j in u433, v1, v2 do
                decode = j.decode

                if decode ~= nil then
                    decode()
                end

                audioStem = j.audioStem
                getAudioSource = j.getAudioSource

                if audioStem ~= nil and getAudioSource ~= nil and u465[audioStem.stemId] == nil then
                    u465[audioStem.stemId] = (u54.addStem(audioStem.stemId, getAudioSource(), audioStem.defaultVolume, audioStem.role))
                end
            end

            if u247 and u465.video ~= nil then
                u54.setMuted("video", true)
            end

            u487(true)
        end,
        releaseDecoder = function() -- Line: 498; upvalues: u508 (ref), u433 (val), u465 (val), u487 (val), u491 (val)
            local audioStem, releaseDecoder, v1

            if u508 then
                return
            end

            local v2 = nil
            local v3 = nil

            for i, j in u433, v2, v3 do
                audioStem = j.audioStem

                if audioStem ~= nil then
                    v1 = u465[audioStem.stemId]

                    if v1 ~= nil then
                        v1()

                        u465[audioStem.stemId] = nil
                    end
                end

                releaseDecoder = j.releaseDecoder

                if releaseDecoder ~= nil then
                    releaseDecoder()
                end
            end

            u487(false)
            u491(false)
        end,
        play = play,
        pause = function(a1) -- Line: 591; upvalues: pauseAndRemember (val); types: a1: number?
            pauseAndRemember(a1 or 2)
        end,
        toggle = function()
            -- Line: 595
            -- upvalues: u508 (ref), u490 (val), u58 (ref), pauseAndRemember (val), play (val), u503 (val), u502 (val)
            if u508 then
                return
            end

            if not u490(false) then
                local v1 = true

                if u58 ~= nil then
                    v1 = u58.isPlaybackReady()
                end

                if not v1 then
                    return
                end
            end

            if not u490(false) then
                play()
            else
                pauseAndRemember(0)
            end

            u503(u502(false) + 1)
        end,
        seek = function(a1) -- Line: 617; upvalues: u508 (ref), u490 (val), u532 (val), u55 (val); types: a1: number
            local seek

            if u508 then
                return
            end

            if u490(false) then
                local duration = u532(false).duration

                if duration > 0 and duration <= a1 then
                    a1 = 0
                end
            end

            for i, j in u55 do
                seek = j.seek

                if seek ~= nil then
                    seek(a1)
                end
            end
        end,
        setRegion = function(a1) -- Line: 637; upvalues: u508 (ref), u58 (ref)
            if u508 then
                return
            end

            if u58 ~= nil then
                u58.setRegion(a1)
            end
        end,
        setActive = function(a1) -- Line: 656; upvalues: u509 (ref), u508 (ref), u54 (val), u507 (val); types: a1: boolean
            if a1 then
                u509 = nil
            end

            local v1 = not a1

            if u508 then
                return
            end

            u54.setMasterMuted(v1)
            u507(v1)
        end,
        setExternalBaseReadiness = function(a1_2, a2)
            -- Line: 666
            -- upvalues: u508 (ref), FFlagMomentsRenderAvatarPostsInFeed (upval), a1 (val), u499 (val), Loading_2 (val)
            -- types: a2: string?
            if not u508 and FFlagMomentsRenderAvatarPostsInFeed and a1.isExternalBase == true then
                u499(if a1_2 ~= "Failed" then nil else a2)
                Loading_2(a1_2)
            end
        end,
        setSurface = function(a1, a2) -- Line: 676; upvalues: u508 (ref), u56 (val); types: a1: string, a2: userdata?
            if u508 then
                return
            end

            local v1 = u56[a1]

            if v1 ~= nil and v1.setSurface ~= nil then
                v1.setSurface(a2)
            end
        end,
        getVideoPreviewSource = function() -- Line: 718; upvalues: u10 (val), a1 (val), edits (val)
            if not u10 then
                return nil
            end

            return {content = a1.content, region = if edits == nil then nil else edits.trim}
        end,
        getHasVideoPreview = function() -- Line: 728; upvalues: u10 (val)
            return u10
        end,
        dispose = function() -- Line: 700; upvalues: u508 (ref), u533 (ref), u55 (val), u54 (val), u44 (val)
            if u508 then
                return
            end

            u508 = true

            if u533 ~= nil then
                u533:Disconnect()

                u533 = nil
            end

            for i, j in u55 do
                j.dispose()
            end

            u54.dispose()
            u44.dispose()
        end,
    }
end