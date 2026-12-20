-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Components.LoadableVideo
-- Decompile time: 4.59 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local ContentProvider = game:GetService("ContentProvider")
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local LoadingState = require(MomentsCommon.Enums.LoadingState)
local getCropSize = require(MomentsCommon.Utils.getCropSize)
local getFitSize = require(MomentsCommon.Utils.getFitSize)

return function(a1)
    -- Line: 38
    -- upvalues: React (val), LoadingState (val), ContentProvider (val), View (val), getFitSize (val), getCropSize (val)
    -- upvalues: Skeleton (val)
    -- types: a1: table
    local v1, u8 = React.useState(Vector2.new(0, 0))
    local u13, u14 = React.useState(LoadingState.Loading)
    local v2, u22 = React.useState(Vector2.new(0, 0))
    local useEffect = React.useEffect
    local v3 = {a1.Video}

    useEffect(
        function() -- Line: 43; upvalues: a1 (val), ContentProvider (upval), u14 (val), LoadingState (upval)
            if a1.Video ~= nil and a1.Video ~= "" then
                local u13 = (ContentProvider:GetAssetFetchStatusChangedSignal(a1.Video)):Connect(function(a1)
                    -- Line: 49
                    -- upvalues: u14 (upval), LoadingState (upval)
                    if a1 == Enum.AssetFetchStatus.Failure then
                        u14(LoadingState.Failed)
                    end
                end)
                return function() -- Line: 55; upvalues: u13 (val), u14 (upval), LoadingState (upval)
                    u13:Disconnect()
                    u14(LoadingState.Loading)
                end
            end
        end,
        v3
    )

    local useCallback = React.useCallback
    v3 = {a1.onAbsoluteSizeChanged, u8}
    local v4 = useCallback(
        function(a1_2) -- Line: 61; upvalues: u8 (val), a1 (val)
            u8(a1_2.AbsoluteSize)

            if a1.onAbsoluteSizeChanged then
                a1.onAbsoluteSizeChanged(a1_2)
            end
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v5 = {a1.onResolutionChanged, u22}
    local v6 = useCallback_2(
        function(a1_2) -- Line: 69; upvalues: u22 (val), a1 (val)
            local Resolution = a1_2.Resolution
            u22(Resolution)

            if a1.onResolutionChanged then
                a1.onResolutionChanged(Resolution)
            end
        end,
        v5
    )
    local useCallback_3 = React.useCallback
    local v7 = {u13, a1.onLoaded}
    v3 = useCallback_3(
        function(a1_2) -- Line: 78; upvalues: u13 (val), LoadingState (upval), u14 (val), a1 (val)
            if u13 == LoadingState.Loading then
                u14(LoadingState.Finished)
            end

            a1.onLoaded(a1_2)
        end,
        v7
    )

    if u13 == LoadingState.Failed then
        return a1.renderOnFailed()
    end

    local createElement = React.createElement
    local v8 = {
        isDisabled = true,
        AnchorPoint = a1.AnchorPoint,
        BackgroundTransparency = a1.BackgroundTransparency,
        ClipsDescendants = a1.ClipsDescendants ~= false,
        onAbsoluteSizeChanged = v4,
        Position = a1.Position,
        Size = a1.Size,
        ZIndex = a1.ZIndex,
    }
    local v9 = {}
    local createElement_2 = React.createElement
    local v10 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Looped = if a1.Looped == nil then true else a1.Looped,
        Playing = a1.Playing,
        Position = UDim2.fromScale(0.5, 0.5),
        ref = a1.videoRef,
    }
    local v11 = if a1.scaleType ~= Enum.ScaleType.Fit then
        getCropSize(v1, v2)
    else
        getFitSize(v1, v2)
    v10.Size = v11
    v10.Video = a1.Video
    v10.VideoContent = a1.VideoContent
    v11 = false

    if 0 < v2.X then
        v11 = 0 < v2.Y
    end

    v10.Visible = v11
    v10[React.Change.Resolution] = v6
    v10[React.Event.Loaded] = v3
    v9.VideoFrame = createElement_2(
        "VideoFrame",
        v10,
        {
            Corner = if not a1.cornerRadius then
                nil
            else
                React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, a1.cornerRadius)}
                ),
        }
    )
    v9.Shimmer = if u13 == LoadingState.Finished then
        nil
    else
        React.createElement(
            Skeleton,
            {ZIndex = 2, Size = UDim2.fromScale(1, 1)}
        )

    return createElement(View, v8, v9)
end