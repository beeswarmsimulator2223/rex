-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Waveform.Waveform
-- Decompile time: 8.80 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local React = require(Parent.React)
local u14 = game:DefineFastFlag("ExpChatWaveformStaleWidthFix", false)
local WaveformAudio = require(script.Parent.WaveformAudio)
local useTickClock = (require(script.Parent.useTickClock)).useTickClock
local BAR_WIDTH = WaveformAudio.BAR_WIDTH
local ITEM_WIDTH = WaveformAudio.ITEM_WIDTH
local RENDER_INTERVAL = WaveformAudio.RENDER_INTERVAL
local u29 = {itemIdx = 0, height = 0.2}

return React.memo(function(a1)
    -- Line: 68
    -- upvalues: React (val), ITEM_WIDTH (val), WaveformAudio (val), useTickClock (val), RENDER_INTERVAL (val)
    -- upvalues: u29 (val), BAR_WIDTH (val), u14 (val)
    -- types: a1: table
    local normalize = if a1.normalize ~= nil then a1.normalize else true
    local bindBarStyle = a1.bindBarStyle
    local onSample = a1.onSample
    local u10, u11 = React.useState(0)
    local u19 = if not a1.isActive or not (u10 > 0) then
        0
    else
        math.ceil(u10 / ITEM_WIDTH) + 1
    local u23, u24 = React.useBinding(0)
    local u28, u29_2 = React.useBinding(0)
    local u35 = WaveformAudio.useAudioAnalyzer(a1.audioDeviceInput)
    local u39 = React.useRef(0)
    local u43 = React.useRef({})
    local useEffect = React.useEffect
    local v1 = {a1.isActive, u19, u24, u29_2}

    useEffect(
        function() -- Line: 84; upvalues: u43 (val), u39 (val), u24 (val), u29_2 (val)
            table.clear(u43.current)

            u39.current = 0
            u24(0)
            u29_2(0)
        end,
        v1
    )

    local v2 = {intervalSec = RENDER_INTERVAL}
    local isActive = a1.isActive and u19 > 0
    v2.enabled = isActive

    function v2.onTick()
        -- Line: 94
        -- upvalues: u23 (val), WaveformAudio (upval), u35 (val), u39 (val), normalize (val), u43 (val), u19 (val)
        -- upvalues: u24 (val), onSample (val)
        local v1 = u23:getValue() + 1
        local v2 = 0.2 + (WaveformAudio.sampleVolume(u35.current, u39, normalize)) * 0.8
        local current = u43.current
        current[v1] = {height = v2}
        current[v1 - u19] = nil

        u24(v1)

        if onSample then
            onSample(v1, v2)
        end
    end

    function v2.onFrame(a1) -- Line: 110; upvalues: u29_2 (val)
        u29_2(a1)
    end

    useTickClock(v2)

    v1 = {u19, u23, u28, bindBarStyle}
    local v3 = React.useMemo(
        function()
            -- Line: 115
            -- upvalues: u43 (val), u19 (val), ITEM_WIDTH (upval), u23 (val), u29 (upval), bindBarStyle (val)
            -- upvalues: React (upval), u28 (val), BAR_WIDTH (upval)
            local v1, v2, v3
            local v4 = {}
            local current = u43.current

            for i = 1, u19 do
                local u10 = u19 - i
                local u13 = (i - 1) * ITEM_WIDTH
                v1 = u23:map(function(a1)
                    -- Line: 122
                    -- upvalues: u10 (val), u29 (upval), current (val)
                    -- types: a1: number
                    local v1 = a1 - u10

                    if v1 <= 0 then
                        return u29
                    end

                    local v2 = current[v1]

                    if v2 == nil then
                        return u29
                    end

                    return {itemIdx = v1, height = v2.height, age = u10}
                end)
                v2 = bindBarStyle(v1)
                v3 = "Bar" .. i
                v4[v3] = (React.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        Position = u28:map(function(a1)
                            -- Line: 141
                            -- upvalues: u13 (val), ITEM_WIDTH (upval)
                            -- types: a1: number
                            return UDim2.new(0, u13 - a1 * ITEM_WIDTH, 0.5, 0)
                        end),
                        AnchorPoint = Vector2.new(0, 0.5),
                        Size = v1:map(function(a1) -- Line: 145; upvalues: BAR_WIDTH (upval); types: a1: table
                            return UDim2.new(0, BAR_WIDTH, a1.height, 0)
                        end),
                        BackgroundColor3 = v2:map(function(a1) -- Line: 148; types: a1: table
                            return a1.color
                        end),
                        BackgroundTransparency = v2:map(function(a1) -- Line: 151; types: a1: table
                            return a1.transparency
                        end),
                    },
                    {
                        Corner = React.createElement(
                            "UICorner",
                            {CornerRadius = UDim.new(1, 0)}
                        ),
                    }
                ))
            end

            return v4
        end,
        v1
    )
    local createElement = React.createElement
    local v4 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
    }

    v4[React.Change.AbsoluteSize] = function(a1)
        -- Line: 167
        -- upvalues: u14 (upval), u11 (val), u10 (val)
        -- types: a1: userdata
        local X = a1.AbsoluteSize.X

        if u14 then
            u11(X)
            return
        end

        if X ~= u10 then
            u11(X)
        end
    end

    return createElement("Frame", v4, v3)
end)