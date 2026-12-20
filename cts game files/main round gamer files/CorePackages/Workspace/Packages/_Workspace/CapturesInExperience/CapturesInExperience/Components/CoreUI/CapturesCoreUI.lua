-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CoreUI.CapturesCoreUI
-- Decompile time: 6.17 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local ReactUtils = require(Parent.ReactUtils)
local CaptureService = game:GetService("CaptureService")
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local Signals = require(Parent.Signals)
local FFlagKeepSideSheetOpenBesideMenu = require(Parent.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local getSideSheetVisibility = require(Parent.InExperienceSideSheetStore.getSideSheetVisibility)
local CaptureControlsView = require(Parent_2.Components.CoreUI.CaptureControlsView)
local Constants = require(Parent_2.Constants)
local makeVideoCaptureFailedHandler = require(Parent_2.Utils.makeVideoCaptureFailedHandler)
local makeVideoCaptureStartFailedHandler = require(Parent_2.Utils.makeVideoCaptureStartFailedHandler)
local ToastContainer = require(Parent_2.Components.Common.ToastContainer)
local useCallback = React.useCallback
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEventConnection = ReactUtils.useEventConnection
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

return function()
    -- Line: 24
    -- upvalues: useDispatch (val), FFlagKeepSideSheetOpenBesideMenu (val), React (val), getSideSheetVisibility (val)
    -- upvalues: Signals (val), useSelector (val), Constants (val), useCallback (val)
    -- upvalues: makeVideoCaptureStartFailedHandler (val), useEventConnection (val), CaptureService (val)
    -- upvalues: makeVideoCaptureFailedHandler (val), CaptureControlsView (val), ToastContainer (val)
    local v1, v2
    local v3 = useDispatch()
    local v4 = false

    if FFlagKeepSideSheetOpenBesideMenu then
        local v5
        v2, v5 = React.useState(function() -- Line: 31; upvalues: getSideSheetVisibility (upval)
            return getSideSheetVisibility(false)
        end)
        v4 = v2
        local u11 = v5

        React.useEffect(
            function() -- Line: 34; upvalues: Signals (upval), u11 (ref), getSideSheetVisibility (upval)
                return Signals.createEffect(function(a1)
                    -- Line: 35
                    -- upvalues: u11 (upval), getSideSheetVisibility (upval)
                    u11(getSideSheetVisibility(a1))
                end)
            end,
            {}
        )
    end

    local v6 = useSelector(function(a1) -- Line: 41; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].Carousel.IsOpen
    end)
    v2 = useSelector(function(a1) -- Line: 45; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].IsCapturesCoreGuiEnabled
    end)

    useEventConnection(
        CaptureService.UserVideoCaptureStartFailed,
        (useCallback(
            makeVideoCaptureStartFailedHandler(v3),
            {}
        ))
    )

    useEventConnection(
        CaptureService.UserVideoCaptureFailed,
        (useCallback(
            makeVideoCaptureFailedHandler(v3),
            {}
        ))
    )

    local createElement = React.createElement
    local Fragment = React.Fragment
    local v7 = {}

    if not v2 then
        v1 = nil
    else
        v1 = React.createElement(
            CaptureControlsView,
            if not FFlagKeepSideSheetOpenBesideMenu then nil else {isHidden = v4}
        )
    end

    v7.CaptureControlsView = v1
    v7.ToastsFrame = if v6 then
        nil
    else
        React.createElement(
            "Frame",
            {
                Active = false,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                ZIndex = Constants.ZIndex.Toasts,
            },
            {ToastContainer = React.createElement(ToastContainer)}
        )

    return createElement(
        Fragment,
        {},
        v7
    )
end