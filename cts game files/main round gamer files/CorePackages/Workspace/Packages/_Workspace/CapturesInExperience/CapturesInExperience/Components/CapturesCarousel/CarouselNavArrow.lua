-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CapturesCarousel.CarouselNavArrow
-- Decompile time: 8.15 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SocialCommon = require(Parent.SocialCommon)
local UIBlox = require(Parent.UIBlox)
local ReactUtils = require(Parent.ReactUtils)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local InputUtilities = SocialCommon.Utils.InputUtilities
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEventConnection = ReactUtils.useEventConnection
local useStyle = UIBlox.Core.Style.useStyle
local CarouselNavigated = require(Parent_2.Thunks.CarouselNavigated)
local Constants = require(Parent_2.Constants)
local EventNames = require(Parent_2.Analytics.EventNames)
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local u60 = Images["icons/actions/cycleLeft"]
local u61 = Images["icons/actions/cycleRight"]

return function(a1)
    -- Line: 39
    -- upvalues: useAnalytics (val), useDispatch (val), useStyle (val), React (val), Constants (val), u60 (val)
    -- upvalues: u61 (val), InputUtilities (val), EventNames (val), CarouselNavigated (val), RunService (val)
    -- upvalues: useEventConnection (val), UserInputService (val), ImageSetLabel (val)
    -- types: a1: table
    local v1
    local u2 = useAnalytics()
    local u4 = useDispatch()
    local v2 = useStyle()
    local u10 = React.useRef(nil)
    local v3 = if not (a1.direction == Constants.CarouselDirection.Left) then
        Vector2.new(1, 0.5)
    else
        Vector2.new(0, 0.5)
    local v4 = if not v1 then UDim2.fromScale(1, 0.5) else UDim2.fromScale(0, 0.5)

    React.useEffect(
        function() -- Line: 52; upvalues: u10 (val)
            return function() -- Line: 53; upvalues: u10 (upval)
                if u10.current then
                    u10.current:Disconnect()

                    u10.current = nil
                end
            end
        end,
        {}
    )

    local useEffect_2 = React.useEffect
    local v5 = {a1.isDisabled}

    useEffect_2(
        function() -- Line: 61; upvalues: a1 (val), u10 (val)
            if a1.isDisabled and u10.current then
                u10.current:Disconnect()

                u10.current = nil
            end
        end,
        v5
    )

    local useCallback = React.useCallback
    v5 = {a1.isDisabled}
    local v6 = useCallback(
        function(a1_2, a2)
            -- Line: 68
            -- upvalues: a1 (val), InputUtilities (upval), u10 (val), u2 (val), EventNames (upval), u4 (val)
            -- upvalues: CarouselNavigated (upval), RunService (upval)
            -- types: a2: userdata
            if a1.isDisabled
                or a2.UserInputState ~= Enum.UserInputState.Begin
                or not InputUtilities.isActivationInput(a2) then
                return
            end

            if u10.current then
                u10.current:Disconnect()

                u10.current = nil
            end

            u2.fireEvent(
                EventNames.CapturesCarouselNavigated,
                {direction = a1.direction}
            )

            u4(CarouselNavigated(a1.direction))

            local u34 = tick()
            local u35 = u34
            u10.current = RunService.RenderStepped:Connect(function(a1_2)
                -- Line: 94
                -- upvalues: u35 (val), u34 (ref), u2 (upval), EventNames (upval), a1 (upval), u4 (upval)
                -- upvalues: CarouselNavigated (upval)
                if (math.max(0.5 / ((tick()) - u35), 0.15)) < tick() - u34 then
                    u2.fireEvent(
                        EventNames.CapturesCarouselNavigated,
                        {direction = a1.direction}
                    )

                    u4(CarouselNavigated(a1.direction))

                    u34 = tick()
                end
            end)
        end,
        v5
    )
    local v7 = React.useCallback(
        function(a1, a2) -- Line: 108; upvalues: InputUtilities (upval), u10 (val); types: a2: userdata
            if InputUtilities.isActivationInput(a2) and u10.current then
                u10.current:Disconnect()

                u10.current = nil
            end
        end,
        {}
    )

    useEventConnection(
        UserInputService.InputEnded,
        function(a1) -- Line: 117; upvalues: InputUtilities (upval), u10 (val); types: a1: userdata
            if InputUtilities.isActivationInput(a1) and u10.current then
                u10.current:Disconnect()

                u10.current = nil
            end
        end
    )

    return React.createElement(
        "TextButton",
        {
            AnchorPoint = v3,
            BackgroundTransparency = 1,
            Position = v4,
            Size = a1.Size,
            Text = "",
            ZIndex = a1.ZIndex,
            Visible = not a1.isDisabled,
            [React.Event.InputBegan] = v6,
            [React.Event.InputEnded] = v7,
        },
        {
            Arrow = React.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Image = if not v1 then u61 else u60,
                    ImageColor3 = v2.Theme.IconEmphasis.Color,
                    ImageTransparency = v2.Theme.IconEmphasis.Transparency,
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromOffset(36, 36),
                }
            ),
        }
    )
end