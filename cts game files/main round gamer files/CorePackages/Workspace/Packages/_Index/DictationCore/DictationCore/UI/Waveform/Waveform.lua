-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DictationCore.DictationCore.UI.Waveform.Waveform
-- Decompile time: 5.39 ms

local Parent = (script:FindFirstAncestor("DictationCore")).Parent
local React = require(Parent.React)
local WaveformAudio = require(script.Parent.WaveformAudio)
local useTickClock = (require(script.Parent.useTickClock)).useTickClock
local BAR_WIDTH = WaveformAudio.BAR_WIDTH
local ITEM_WIDTH = WaveformAudio.ITEM_WIDTH
local RENDER_INTERVAL = WaveformAudio.RENDER_INTERVAL
local u23 = {itemIdx = 0, height = 0.2}

return React.memo(function(a1)
    -- Line: 66
    -- upvalues: React (val), ITEM_WIDTH (val), WaveformAudio (val), useTickClock (val), RENDER_INTERVAL (val)
    -- upvalues: u23 (val), BAR_WIDTH (val)
    -- types: a1: table
    local normalize = if a1.normalize ~= nil then a1.normalize else true
    local bindBarStyle = a1.bindBarStyle
    local onSample = a1.onSample
    local v1, u11 = React.useState(0)
    local u19 = if not a1.isActive or not (v1 > 0) then
        0
    else
        math.ceil(v1 / ITEM_WIDTH) + 1
    local u23_2, u24 = React.useBinding(0)
    local u28, u29 = React.useBinding(0)
    local u35 = WaveformAudio.useAudioAnalyzer(a1.audioDeviceInput)
    local u39 = React.useRef(0)
    local u43 = React.useRef({})
    local useEffect = React.useEffect
    local v2 = {a1.isActive, u19, u24, u29}

    useEffect(
        function() -- Line: 82; upvalues: u43 (val), u39 (val), u24 (val), u29 (val)
            table.clear(u43.current)

            u39.current = 0
            u24(0)
            u29(0)
        end,
        v2
    )

    local v3 = {intervalSec = RENDER_INTERVAL}
    local isActive = a1.isActive and u19 > 0
    v3.enabled = isActive

    function v3.onTick()
        -- Line: 92
        -- upvalues: u23_2 (val), WaveformAudio (upval), u35 (val), u39 (val), normalize (val), u43 (val), u19 (val)
        -- upvalues: u24 (val), onSample (val)
        local v1 = u23_2:getValue() + 1
        local v2 = 0.2 + (WaveformAudio.sampleVolume(u35.current, u39, normalize)) * 0.8
        local current = u43.current
        current[v1] = {height = v2}
        current[v1 - u19] = nil

        u24(v1)

        if onSample then
            onSample(v1, v2)
        end
    end

    function v3.onFrame(a1) -- Line: 108; upvalues: u29 (val)
        u29(a1)
    end

    useTickClock(v3)

    v2 = {u19, u23_2, u28, bindBarStyle}
    local v4 = React.useMemo(
        function()
            -- Line: 113
            -- upvalues: u43 (val), u19 (val), ITEM_WIDTH (upval), u23_2 (val), u23 (upval), bindBarStyle (val)
            -- upvalues: React (upval), u28 (val), BAR_WIDTH (upval)
            local v1, v2, v3
            local v4 = {}
            local current = u43.current

            for i = 1, u19 do
                local u10 = u19 - i
                local u13 = (i - 1) * ITEM_WIDTH
                v1 = u23_2:map(function(a1)
                    -- Line: 120
                    -- upvalues: u10 (val), u23 (upval), current (val)
                    -- types: a1: number
                    local v1 = a1 - u10

                    if v1 <= 0 then
                        return u23
                    end

                    local v2 = current[v1]

                    if v2 == nil then
                        return u23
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
                            -- Line: 139
                            -- upvalues: u13 (val), ITEM_WIDTH (upval)
                            -- types: a1: number
                            return UDim2.new(0, u13 - a1 * ITEM_WIDTH, 0.5, 0)
                        end),
                        AnchorPoint = Vector2.new(0, 0.5),
                        Size = v1:map(function(a1) -- Line: 143; upvalues: BAR_WIDTH (upval); types: a1: table
                            return UDim2.new(0, BAR_WIDTH, a1.height, 0)
                        end),
                        BackgroundColor3 = v2:map(function(a1) -- Line: 146; types: a1: table
                            return a1.color
                        end),
                        BackgroundTransparency = v2:map(function(a1) -- Line: 149; types: a1: table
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
        v2
    )
    local createElement = React.createElement
    local v5 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
    }

    v5[React.Change.AbsoluteSize] = function(a1) -- Line: 165; upvalues: u11 (val); types: a1: userdata
        u11(a1.AbsoluteSize.X)
    end

    return createElement("Frame", v5, v4)
end)