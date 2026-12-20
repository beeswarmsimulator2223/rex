-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.useAvatarMomentViewModel
-- Decompile time: 5.10 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local React = require(Parent.React)

require(script.Parent.AvatarMomentView)

local Constants = require(MomentsCreation.Constants)
local useCreationMusicSync = require(MomentsCreation.Hooks.useCreationMusicSync)

require(MomentsCreation.Types.CreationFlowTypes)

local function disposeMomentScene(a1) -- Line: 24
    pcall(function() -- Line: 25; upvalues: a1 (val)
        a1.root.Parent = nil
    end)

    pcall(a1.dispose)
end

return function(a1)
    -- Line: 31
    -- upvalues: React (val), useCreationMusicSync (val), Constants (val), Parent (val)
    -- types: a1: table
    local preview = a1.preview
    local u5 = React.useRef(nil)
    local u9 = React.useRef(nil)
    local u13 = React.useRef(nil)
    local u17 = React.useRef(0)
    local v1 = useCreationMusicSync(preview, Constants.ScreenshotMusicDuration, a1.ttsAudio)
    local music = v1.music
    local elapsed = v1.audio.timeline.elapsed
    local useEffect = React.useEffect
    local v2 = {preview, a1.avatarMoment}

    useEffect(
        function()
            -- Line: 43
            -- upvalues: preview (val), Constants (upval), u17 (val), Parent (upval), a1 (val), u5 (val), u9 (val)
            -- upvalues: u13 (val)
            preview.bindEngine(nil)
            preview.setDuration(Constants.ScreenshotMusicDuration)
            preview.setTimeLength(Constants.ScreenshotMusicDuration)
            preview.setPosition(0)
            preview.setReadiness("Loading")

            local v1 = u17
            v1.current = v1.current + 1
            local current = u17.current

            task.spawn(function()
                -- Line: 52
                -- upvalues: Parent (upval), a1 (upval), current (val), u17 (upval), preview (upval), u5 (upval)
                -- upvalues: u9 (upval), u13 (upval)
                local success, err = pcall(function() -- Line: 53; upvalues: Parent (upval), a1 (upval)
                    return require(Parent.MomentScenes).createMomentScene(a1.avatarMoment.SceneSpec)
                end)

                if current ~= u17.current then
                    if success and err ~= nil then
                        pcall(function() -- Line: 25; upvalues: err (val)
                            err.root.Parent = nil
                        end)

                        pcall(err.dispose)
                    end

                    return
                end

                if success and err ~= nil then
                    local current_2 = u5.current
                    local current_3 = u9.current

                    if current_2 ~= nil and current_3 ~= nil then
                        u13.current = err
                        err.root.Parent = current_3
                        current_2.CurrentCamera = err.camera

                        err.playhead.play()
                        preview.setReadiness("Ready")

                        return
                    end

                    pcall(function() -- Line: 25; upvalues: err (val)
                        err.root.Parent = nil
                    end)

                    pcall(err.dispose)

                    return
                end

                warn((("Failed to build Avatar Moment scene: %*"):format(err)))
                preview.setReadiness("Failed")
            end)

            return function() -- Line: 82; upvalues: u17 (upval), u13 (upval)
                local v1 = u17
                v1.current = v1.current + 1
                local current = u13.current
                u13.current = nil

                if current ~= nil then
                    pcall(function() -- Line: 25; upvalues: current (val)
                        current.root.Parent = nil
                    end)

                    pcall(current.dispose)
                end
            end
        end,
        v2
    )

    v2 = {preview, music, elapsed}
    React.useEffect(
        function() -- Line: 92; upvalues: preview (val), music (val), elapsed (val), Constants (upval)
            preview.setPosition(if music == nil then 0 else math.clamp(elapsed, 0, Constants.ScreenshotMusicDuration))
        end,
        v2
    )

    local v3 = React.useCallback(
        function(a1) -- Line: 96; upvalues: u13 (val), u9 (val); types: a1: userdata?
            if a1 == nil and u13.current ~= nil then
                pcall(function() -- Line: 98; upvalues: u13 (upval)
                    u13.current.root.Parent = nil
                end)
            end

            u9.current = a1
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v4 = {a1.onAbsoluteSizeChanged, a1.onResolutionChanged}

    return {
        viewportFrameRef = u5,
        worldModelRef = v3,
        onAbsoluteSizeChanged = useCallback_2(
            function(a1_2) -- Line: 105; upvalues: a1 (val); types: a1_2: userdata
                if a1.onAbsoluteSizeChanged ~= nil then
                    a1.onAbsoluteSizeChanged(a1_2)
                end

                if a1.onResolutionChanged ~= nil then
                    a1.onResolutionChanged(a1_2.AbsoluteSize)
                end
            end,
            v4
        ),
        children = a1.children,
    }
end