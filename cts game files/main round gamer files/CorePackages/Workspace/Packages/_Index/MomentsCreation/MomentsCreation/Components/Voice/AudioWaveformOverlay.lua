-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Voice.AudioWaveformOverlay
-- Decompile time: 4.58 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local useState = React.useState
local useMemo = React.useMemo
local useCallback = React.useCallback
local resampleWaveformPeaks = require(MomentsCreation.Utils.resampleWaveformPeaks)
local GetFIntMomentsTTSWaveformMinBarHeightPercent = require(MomentsCreation.Flags.GetFIntMomentsTTSWaveformMinBarHeightPercent)
local GetFIntMomentsTTSWaveformMaxBarHeightPercent = require(MomentsCreation.Flags.GetFIntMomentsTTSWaveformMaxBarHeightPercent)
local GetFFlagMomentsTTSStartTimePositioning = require(MomentsCreation.Flags.GetFFlagMomentsTTSStartTimePositioning)

return function(a1)
    -- Line: 55
    -- upvalues: useTokens (val), useState (val), useCallback (val), useMemo (val)
    -- upvalues: GetFFlagMomentsTTSStartTimePositioning (val), GetFIntMomentsTTSWaveformMinBarHeightPercent (val)
    -- upvalues: GetFIntMomentsTTSWaveformMaxBarHeightPercent (val), resampleWaveformPeaks (val), React (val)
    -- upvalues: View (val)
    -- types: a1: table
    local v1
    local u2 = useTokens()
    local u5, u6 = useState(0)
    local v2 = useCallback(
        function(a1) -- Line: 59; upvalues: u6 (val); types: a1: userdata
            u6(a1.AbsoluteSize.X)
        end,
        {}
    )
    local v3 = {u5}
    local u15 = useMemo(
        function() -- Line: 63; upvalues: u5 (val)
            if u5 <= 0 then
                return 0
            end

            return (math.max(1, (math.floor((u5 - 8) / 4))))
        end,
        v3
    )
    local samples = a1.samples
    local u38 = #samples

    if GetFFlagMomentsTTSStartTimePositioning and 0 < a1.audioDuration and 0 < a1.videoDuration then
        v1 = math.clamp((a1.videoDuration - (a1.startTime or 0)) / a1.audioDuration, 0, 1)
        u38 = math.floor(#samples * v1 + 0.5)
    end

    local v4 = {u15, samples, u38, u2}
    local v5 = useMemo(
        function()
            -- Line: 81
            -- upvalues: GetFIntMomentsTTSWaveformMinBarHeightPercent (upval)
            -- upvalues: GetFIntMomentsTTSWaveformMaxBarHeightPercent (upval), u38 (ref), samples (val)
            -- upvalues: resampleWaveformPeaks (upval), u15 (val), React (upval), u2 (val)
            local v1
            local v2 = {}
            local v3 = GetFIntMomentsTTSWaveformMinBarHeightPercent() / 100
            local v4 = GetFIntMomentsTTSWaveformMaxBarHeightPercent() / 100
            local v5 = u38
            local v6 = if not (#samples <= v5) then
                table.move(
                    samples,
                    1,
                    u38,
                    1,
                    {}
                )
            else
                samples

            for i, j in (resampleWaveformPeaks(v6, u15, v3, v4)) do
                v1 = "bar_" .. i
                v2[v1] = (React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 0.3,
                        BorderSizePixel = 0,
                        Size = UDim2.new(0, 2, j, 0),
                        BackgroundColor3 = u2.Color.Content.Emphasis.Color3,
                        LayoutOrder = i,
                    },
                    {
                        Corner = React.createElement(
                            "UICorner",
                            {CornerRadius = UDim.new(0, 2)}
                        ),
                    }
                ))
            end

            return v2
        end,
        v4
    )

    if a1.videoDuration <= 0 then
        return nil
    end

    v1 = 0
    v4 = math.clamp(a1.audioDuration / a1.videoDuration, 0, 1)
    local v6 = 1

    if GetFFlagMomentsTTSStartTimePositioning then
        v1 = math.clamp((a1.startTime or 0) / a1.videoDuration, 0, 1)
        v4 = math.clamp(a1.audioDuration / a1.videoDuration, 0, 1 - v1)
        v6 = 2
    end

    local createElement = React.createElement
    local v7 = {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(v1, 0.5),
        Size = UDim2.new(v4, 0, 1, 0),
        BackgroundColor3 = u2.Color.ActionEmphasis.Background.Color3,
        BackgroundTransparency = 0.4,
        BorderSizePixel = 0,
        ZIndex = 2,
        [React.Change.AbsoluteSize] = v2,
    }
    local v8 = {
        Corner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, 6)}
        ),
    }
    v8.Stroke = React.createElement(
        "UIStroke",
        {
            Color = Color3.new(1, 1, 1),
            Transparency = if not a1.isSelected then 0.6 else 0,
            Thickness = v6,
        }
    )
    v8.DragDetector = if not GetFFlagMomentsTTSStartTimePositioning or a1.dragDetectorRef == nil then
        nil
    else
        React.createElement(
            "UIDragDetector",
            {
                DragStyle = Enum.UIDragDetectorDragStyle.TranslateLine,
                ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomScale,
                ref = a1.dragDetectorRef,
            }
        )
    v8.BarsContainer = React.createElement(
        View,
        {
            tag = "size-full-full clip",
            ZIndex = 1,
            layout = {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, 2),
                SortOrder = Enum.SortOrder.LayoutOrder,
            },
            padding = {left = UDim.new(0, 4), right = UDim.new(0, 4)},
        },
        {Bars = React.createElement(React.Fragment, nil, v5)}
    )

    return (createElement("Frame", v7, v8))
end