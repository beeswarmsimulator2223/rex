-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CoreUI.CaptureOverlay
-- Decompile time: 3.20 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local RunService = game:GetService("RunService")
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local RoactUtils = require(Parent.RoactUtils)
local Constants = require(Parent_2.Constants)
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local useBindCaptureShortcut = require(Parent_2.Hooks.useBindCaptureShortcut)
local useEffect = React.useEffect
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useShowFlashOverlay = require(Parent_2.Hooks.useShowFlashOverlay)
local useTopbarInsetHeight = require(Parent_2.Hooks.useTopbarInsetHeight)
local instant = ReactOtter.instant
local spring = ReactOtter.spring

return function(a1)
    -- Line: 26
    -- upvalues: useBindCaptureShortcut (val), useTopbarInsetHeight (val), useSelector (val), Constants (val)
    -- upvalues: useShowFlashOverlay (val), useAnimatedBinding (val), useEffect (val), instant (val), RunService (val)
    -- upvalues: spring (val), React (val)
    -- types: a1: table
    useBindCaptureShortcut()

    local v1 = useTopbarInsetHeight()
    local v2 = useSelector(function(a1) -- Line: 31; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].IsOverlayActive
    end)
    local u9, u10 = useShowFlashOverlay()
    local v3, u14 = useAnimatedBinding(1)
    local v4 = {u9}

    useEffect(
        function()
            -- Line: 38
            -- upvalues: u9 (val), u10 (val), u14 (val), instant (upval), RunService (upval), spring (upval)
            if u9 then
                u10()
                u14((instant(0)))

                task.defer(function() -- Line: 48; upvalues: RunService (upval), u14 (upval), spring (upval)
                    RunService.RenderStepped:Wait()
                    RunService.RenderStepped:Wait()
                    u14(spring(1))
                end)
            end
        end,
        v4
    )

    return React.createElement(
        "Frame",
        {
            Active = false,
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = if not u9 then 1 else v3,
            Position = UDim2.fromOffset(0, -v1),
            Size = UDim2.new(1, 0, 1, v1),
            Visible = v2,
            ZIndex = Constants.ZIndex.Entrypoint,
        },
        {}
    )
end