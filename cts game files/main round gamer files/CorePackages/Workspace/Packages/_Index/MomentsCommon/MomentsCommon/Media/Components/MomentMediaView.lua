-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.Components.MomentMediaView
-- Decompile time: 8.45 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)

require(MomentsCommon.Media.MediaTypes)

local MediaSurfaceContext = require(MomentsCommon.Media.Components.MediaSurfaceContext)
local useMomentMediaController = require(MomentsCommon.Media.Components.useMomentMediaController)
local useHasPresentedFrame = require(MomentsCommon.Media.useHasPresentedFrame)
local getSmartFillScaleType = require(MomentsCommon.Utils.getSmartFillScaleType)
local FFlagMomentsSmartVideoFill = require(MomentsCommon.Flags.FFlagMomentsSmartVideoFill)
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local useSignalState = SignalsReact.useSignalState
local useSignalBinding = SignalsReact.useSignalBinding
local u50 = table.freeze({})

return function(a1)
    -- Line: 77
    -- upvalues: useMomentMediaController (val), React (val), Signals (val), MediaSurfaceContext (val)
    -- upvalues: FFlagMomentsSmartVideoFill (val), getSmartFillScaleType (val), useSignalBinding (val)
    -- upvalues: useSignalState (val), useHasPresentedFrame (val), u50 (val), View (val), Skeleton (val)
    -- upvalues: Foundation (val)
    -- types: a1: table
    local u4 = useMomentMediaController(a1.momentId)
    local v1 = React.useMemo(
        function() -- Line: 84; upvalues: Signals (upval)
            return (Signals.createSignal(Enum.ScaleType.Crop))
        end,
        {}
    )
    local u38 = a1.getScaleType or v1
    local cornerRadius = React.useContext(MediaSurfaceContext).cornerRadius
    local u21 = React.useMemo(
        function() -- Line: 97; upvalues: Signals (upval)
            local v1, v2 = Signals.createSignal(Vector2.zero)
            return {get = v1, set = v2}
        end,
        {}
    )
    local v2 = {u21}
    local v3 = React.useCallback(
        function(a1) -- Line: 102; upvalues: u21 (val); types: a1: userdata
            u21.set(a1.AbsoluteSize)
        end,
        v2
    )

    if FFlagMomentsSmartVideoFill then
        local u29 = u38
        local v4 = {u29, u4 or false, u21}
        u38 = React.useMemo(
            function()
                -- Line: 113
                -- upvalues: Signals (upval), u29 (val), u4 (val), getSmartFillScaleType (upval), u21 (val)
                return Signals.createComputed(function(a1)
                    -- Line: 114
                    -- upvalues: u29 (upval), u4 (upval), getSmartFillScaleType (upval), u21 (upval)
                    local v1 = u29(a1)

                    if u4 == nil then
                        return v1
                    end

                    return getSmartFillScaleType(v1, u21.get(a1), u4.getState(a1).resolution)
                end)
            end,
            v4
        )
    end

    local u42 = useSignalBinding(u38)
    v2 = a1.suppressTapToToggle == true
    local v5 = {u4}
    local v6 = React.useCallback(
        function() -- Line: 130; upvalues: u4 (val)
            if u4 ~= nil then
                u4.toggle()
            end
        end,
        v5
    )
    local v7 = {u4}
    local u60 = React.useMemo(
        function() -- Line: 139; upvalues: Signals (upval), u4 (val)
            return Signals.createComputed(function(a1) -- Line: 140; upvalues: u4 (upval)
                if u4 == nil then
                    return "Idle"
                end

                return u4.getState(a1).readiness
            end)
        end,
        v7
    )
    v5 = useSignalState(u60)
    v7 = v5 == "Ready"
    local u70 = false

    if u4 ~= nil then
        u70 = u4.getHasVideoPreview()
    end

    local v8 = {u70, u60}
    local u84 = useSignalBinding(
        (React.useMemo(
            function() -- Line: 151; upvalues: Signals (upval), u70 (val), u60 (val)
                return Signals.createComputed(function(a1) -- Line: 152; upvalues: u70 (upval), u60 (upval)
                    return not u70 or u60(a1) == "Ready"
                end)
            end,
            v8
        ))
    )
    local v9 = useHasPresentedFrame(u4, a1.holdPosterUntilPlaying)
    v8 = if not a1.holdPosterUntilPlaying then not v7 else not v9
    local v10 = {u4}
    local u107 = useSignalState(
        (React.useMemo(
            function() -- Line: 165; upvalues: Signals (upval), u4 (val), u50 (upval)
                return Signals.createComputed(function(a1) -- Line: 166; upvalues: u4 (upval), u50 (upval)
                    if u4 == nil then
                        return u50
                    end

                    return u4.getVisualLayers(a1)
                end)
            end,
            v10
        ))
    )
    local v11 = {u4, u107, u21, u42, u38, cornerRadius or false, u84}
    v10 = React.useMemo(
        function()
            -- Line: 178
            -- upvalues: u4 (val), u107 (val), u21 (val), u42 (val), u38 (ref), cornerRadius (val), React (upval)
            -- upvalues: View (upval), u84 (ref)
            local v1 = {}

            if u4 ~= nil then
                local createElement, v2, v3, v4, v5
                local v6 = nil
                local v7 = nil

                for i, j in u107, v6, v7 do
                    local id = j.id
                    v4 = {
                        getItemSize = u21.get,
                        getPlaybackPosition = u4.getPosition,
                        getResolution = function(a1) -- Line: 186; upvalues: u4 (upval)
                            return u4.getState(a1).resolution
                        end,
                        setSurface = function(a1) -- Line: 189; upvalues: u4 (upval), id (val); types: a1: userdata?
                            u4.setSurface(id, a1)
                        end,
                        scaleType = u42,
                        getScaleType = u38,
                        cornerRadius = cornerRadius,
                    }
                    v5 = ("layer_%*"):format(id)
                    createElement = React.createElement
                    v2 = {
                        tag = "size-full",
                        Visible = if string.sub(id, 1, 5) ~= "text:" then nil else u84,
                        ZIndex = j.zIndex + 2,
                    }
                    v3 = {Surface = j.render(v4)}
                    v1[v5] = (createElement(View, v2, v3))
                end
            end

            return v1
        end,
        v11
    )
    local v12 = false

    if a1.showLoadingSkeleton == true then
        v12 = v5 ~= "Ready"
    end

    v11 = table.clone(v10)

    if v12 then
        v11.LoadingSkeleton = React.createElement(
            View,
            {tag = "size-full", ZIndex = 100},
            {
                Shimmer = React.createElement(
                    Skeleton,
                    {Size = UDim2.fromScale(1, 1)}
                ),
            }
        )
    elseif a1.posterContent ~= nil then
        v11.Poster = React.createElement(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                ZIndex = 100,
                Size = UDim2.fromScale(1, 1),
                ScaleType = u42,
                ImageContent = a1.posterContent,
                Visible = v8,
            },
            {
                Corner = if a1.cornerRadius ~= nil then
                    React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, a1.cornerRadius)}
                    )
                else
                    if cornerRadius == nil then
                        nil
                    else
                        React.createElement(
                            "UICorner",
                            {CornerRadius = cornerRadius}
                        ),
            }
        )
    end

    local v13 = false

    if u4 ~= nil then
        v13 = not v2
    end

    return (React.createElement(
        View,
        {
            tag = a1.tag or "size-full clip",
            LayoutOrder = a1.LayoutOrder,
            onActivated = if not v13 then nil else v6,
            stateLayer = if not v13 then nil else {affordance = Foundation.Enums.StateLayerAffordance.None},
            onAbsoluteSizeChanged = v3,
        },
        v11
    ))
end