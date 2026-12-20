-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Scrubber.useVideoScrubPreview
-- Decompile time: 15.99 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local React = require(Parent.React)

require(Parent.MomentsCommon)

local sampleWindow = require(script.Parent.sampleWindow)
local RunService = game:GetService("RunService")
local VideoService = game:GetService("VideoService")
local defaultConfig = sampleWindow.defaultConfig

return function(a1, a2, a3)
    -- Line: 59
    -- upvalues: React (val), VideoService (val), sampleWindow (val), defaultConfig (val), RunService (val)
    -- types: a2: boolean, a3: function
    local v1, u7 = React.useBinding(nil)
    local v2, u12 = React.useBinding(nil)
    local u16, u17 = React.useBinding(true)
    local u21 = React.useRef(nil)
    local u25 = React.useRef(nil)
    local v3, u30 = React.useState(true)
    local u34 = React.useRef(nil)
    local u38 = React.useRef(false)
    local u42 = React.useRef(0)
    local u46 = React.useRef(false)
    local u50 = React.useRef(false)
    local u54 = React.useRef(0)
    local u58 = React.useRef(nil)
    local u62 = React.useRef(false)
    local u66 = React.useRef(0)
    local u70 = React.useRef({})
    local u74 = React.useRef(nil)

    if u74.current == nil then
        u74.current = {byTime = {}, set = {}, times = {}}
    end

    local current = u74.current

    local function rebuildCache() -- Line: 89; upvalues: current (val)
        local v1 = {}
        local v2 = {}

        for i in current.byTime do
            v1[i] = true
            table.insert(v2, i)
        end

        table.sort(v2)

        current.set = v1
        current.times = v2
    end

    local function getRange() -- Line: 103; upvalues: a1 (val), u42 (val)
        if a1 ~= nil and a1.region ~= nil then
            return {min = a1.region.startTime, max = a1.region.endTime}
        end

        return {min = 0, max = u42.current}
    end

    local function ensureSampler()
        -- Line: 110
        -- upvalues: u34 (val), u38 (val), a1 (val), u54 (val), VideoService (upval), u42 (val)
        if u34.current == nil and not u38.current and a1 ~= nil then
            u38.current = true
            local current = u54.current
            local content = a1.content

            task.spawn(function()
                -- Line: 117
                -- upvalues: VideoService (upval), content (val), current (val), u54 (upval), u38 (upval), u34 (upval)
                -- upvalues: u42 (upval)
                local success, err = pcall(function() -- Line: 118; upvalues: VideoService (upval), content (upval)
                    return VideoService:CreateVideoSamplerAsync(
                        content,
                        {Size = Enum.VideoSampleSize.Small}
                    )
                end)

                if current ~= u54.current then
                    return
                end

                u38.current = false

                if not success then
                    warn((("[moments] scrub preview sampler failed: %*"):format((tostring(err)))))
                    return
                end

                u34.current = err
                u42.current = err.TimeLength or 0
            end)
        end
    end

    local function runFetch(a1)
        -- Line: 136
        -- upvalues: u46 (val), u54 (val), u34 (val), current (val), rebuildCache (val)
        -- types: a1: table
        u46.current = true
        local current_2 = u54.current

        task.spawn(function()
            -- Line: 139
            -- upvalues: u34 (upval), a1 (val), current_2 (val), u54 (upval), u46 (upval), current (upval)
            -- upvalues: rebuildCache (upval)
            local v1
            local current_3 = u34.current
            local success, err = pcall(function() -- Line: 141; upvalues: current_3 (val), a1 (upval)
                return current_3:GetSamplesAtTimesAsync(a1)
            end)

            if current_2 ~= u54.current then
                return
            end

            u46.current = false

            if not success then
                return
            end

            for i, j in a1 do
                v1 = err[i]

                if v1 ~= nil and v1.Image ~= nil then
                    current.byTime[j] = v1.Image
                end
            end

            rebuildCache()
        end)
    end

    local function tick()
        -- Line: 161
        -- upvalues: a3 (val), getRange (val), u70 (val), sampleWindow (upval), defaultConfig (upval), current (val)
        -- upvalues: rebuildCache (val), u46 (val), u34 (val), u54 (val), u62 (val), u16 (val), u21 (val), u25 (val)
        -- upvalues: u66 (val), u17 (val), u50 (val), u30 (val), u58 (val), u7 (val), u12 (val)
        local v1
        local v2 = a3()

        if v2 == nil then
            return
        end

        local v3 = getRange()

        if v3.max <= v3.min then
            return
        end

        local v4 = v3.min + v2 * (v3.max - v3.min)
        local v5 = os.clock()
        local current_3 = u70.current

        table.insert(
            current_3,
            {time = v5, position = v4}
        )

        while #current_3 > 1 do
            if not (0.12 < v5 - current_3[1].time) then
                break
            end

            table.remove(current_3, 1)
        end

        local v6 = sampleWindow.estimateVelocity(current_3)
        local v7 = sampleWindow.planTargets(v4, v6, v3, defaultConfig)
        local v8 = sampleWindow.diff(v7, current.set)

        if #v8.evict > 0 then
            for i, j in v8.evict do
                current.byTime[j] = nil
            end

            rebuildCache()
        end

        if not u46.current and #v8.fetch > 0 and u34.current ~= nil then
            local fetch = v8.fetch
            u46.current = true
            local current_2 = u54.current

            task.spawn(function()
                -- Line: 139
                -- upvalues: u34 (upval), fetch (val), current_2 (val), u54 (upval), u46 (upval), current (upval)
                -- upvalues: rebuildCache (upval)
                local v1
                local current_3 = u34.current
                local success, err = pcall(function() -- Line: 141; upvalues: current_3 (val), fetch (upval)
                    return current_3:GetSamplesAtTimesAsync(fetch)
                end)

                if current_2 ~= u54.current then
                    return
                end

                u46.current = false

                if not success then
                    return
                end

                for i, j in fetch do
                    v1 = err[i]

                    if v1 ~= nil and v1.Image ~= nil then
                        current.byTime[j] = v1.Image
                    end
                end

                rebuildCache()
            end)
        end

        if u62.current then
            v1 = not u16:getValue()
            local current_4 = if not v1 then u25.current else u21.current
            local v9 = os.clock() - u66.current

            if current_4 == nil or current_4.IsLoaded or v9 >= 0.2 then
                u17(v1)

                u62.current = false

                if not u50.current then
                    u50.current = true
                    u30(false)
                end
            end
        end

        v1 = sampleWindow.selectFrameTime(v4, current.times)
        local v10 = if v1 == nil then nil else current.byTime[v1]

        if v10 ~= nil and v10 ~= u58.current then
            u58.current = v10

            if u16:getValue() then
                u12(v10)
            else
                u7(v10)
            end

            u66.current = os.clock()
            u62.current = true
        end
    end

    local v4 = {a2, a1}

    React.useEffect(
        function()
            -- Line: 231
            -- upvalues: a2 (val), a1 (val), u34 (val), u38 (val), u54 (val), VideoService (upval), u42 (val), u70 (val)
            -- upvalues: RunService (upval), tick (val)
            if a2 and a1 ~= nil then
                if u34.current == nil and not u38.current and a1 ~= nil then
                    u38.current = true
                    local current = u54.current
                    local content = a1.content

                    task.spawn(function()
                        -- Line: 117
                        -- upvalues: VideoService (upval), content (val), current (val), u54 (upval), u38 (upval)
                        -- upvalues: u34 (upval), u42 (upval)
                        local success, err = pcall(function()
                            -- Line: 118
                            -- upvalues: VideoService (upval), content (upval)
                            return VideoService:CreateVideoSamplerAsync(
                                content,
                                {Size = Enum.VideoSampleSize.Small}
                            )
                        end)

                        if current ~= u54.current then
                            return
                        end

                        u38.current = false

                        if not success then
                            warn((("[moments] scrub preview sampler failed: %*"):format((tostring(err)))))
                            return
                        end

                        u34.current = err
                        u42.current = err.TimeLength or 0
                    end)
                end

                u70.current = {}
                local u23 = RunService.RenderStepped:Connect(tick)

                return function() -- Line: 238; upvalues: u23 (val)
                    u23:Disconnect()
                end
            end
        end,
        v4
    )

    React.useEffect(
        function() -- Line: 244; upvalues: u54 (val), u34 (val), u74 (val)
            return function() -- Line: 245; upvalues: u54 (upval), u34 (upval), u74 (upval)
                local v1 = u54
                v1.current = v1.current + 1
                local current = u34.current

                if current ~= nil then
                    pcall(function() -- Line: 249; upvalues: current (val)
                        current:Destroy()
                    end)
                end

                u34.current = nil
                u74.current = {byTime = {}, set = {}, times = {}}
            end
        end,
        {}
    )

    return {
        contentA = v1,
        contentB = v2,
        frontIsA = u16,
        imageARef = u21,
        imageBRef = u25,
        isLoading = v3,
    }
end