-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.TextOverlay.useTextFontRowState
-- Decompile time: 6.24 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useCallback = React.useCallback
local useMemo = React.useMemo
local useRef = React.useRef
local useState = React.useState
local useSignalState = SignalsReact.useSignalState
local useTokens = Foundation.Hooks.useTokens
local useFormFactor = MomentsCommon.Hooks.useFormFactor
local FormFactor = MomentsCommon.Enums.FormFactor
local EventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local FFlagMomentsTextOverlayV2Redesign = MomentsCommon.Flags.FFlagMomentsTextOverlayV2Redesign

require(MomentsCreation.Types.CreationFlowTypes)
require(Parent.MomentsTypes)

return function(a1)
    -- Line: 53
    -- upvalues: useTokens (val), useFormFactor (val), FormFactor (val), useMemo (val), Signals (val)
    -- upvalues: useSignalState (val), useCallback (val), Dash (val), FFlagMomentsTextOverlayV2Redesign (val)
    -- upvalues: fireAnalyticsEvent (val), EventNames (val), makeCreationEventFields (val), useRef (val), useState (val)
    -- upvalues: ReactOtter (val)
    local u29
    local u2 = useTokens()
    local v1 = useFormFactor() == FormFactor.Wide
    local v2 = {a1}
    local v3 = useSignalState(
        (useMemo(
            function() -- Line: 57; upvalues: Signals (upval), a1 (val)
                return Signals.createComputed(function(a1_2) -- Line: 58; upvalues: a1 (upval)
                    local v1 = a1.getActiveSession(a1_2)
                    local v2 = if v1 == nil then nil else v1.getDraft(a1_2)
                    local v3 = v2 and v2[1]

                    if v3 ~= nil then
                        return v3.textOverlayStyle.font
                    end

                    return Enum.Font.BuilderSansMedium
                end)
            end,
            v2
        ))
    )
    local v4 = {a1}
    v2 = useCallback(
        function(a1_2, a2)
            -- Line: 67
            -- upvalues: a1 (val), Dash (upval), FFlagMomentsTextOverlayV2Redesign (upval), fireAnalyticsEvent (upval)
            -- upvalues: EventNames (upval), makeCreationEventFields (upval)
            -- types: a2: number
            local v1 = a1.getActiveSession(false)

            if v1 == nil then
                return
            end

            local v2 = v1.getDraft(false)
            local v3 = v2 and v2[1]

            if v3 == nil then
                return
            end

            v1.update({
                Dash.joinDeep(
                    v3,
                    {textOverlayStyle = {font = a1_2}}
                ),
            })

            if FFlagMomentsTextOverlayV2Redesign then
                fireAnalyticsEvent(
                    EventNames.EditingFlowTextOverlayFontSelected,
                    makeCreationEventFields.makeTextOverlayEventFields({buttonIndex = tostring(a2), font = a1_2.Name})
                )
            end
        end,
        v4
    )
    local u25 = useRef(nil)
    v4, u29 = useState(false)
    local v5, u33 = useState(false)
    local v6 = useCallback(
        function(a1) -- Line: 94; upvalues: u29 (val), u33 (val); types: a1: userdata
            if a1.AbsoluteWindowSize.X == 0 then
                return
            end

            u29(0 < a1.CanvasPosition.X)
            u33(a1.AbsoluteWindowSize.X + a1.CanvasPosition.X < a1.AbsoluteCanvasSize.X - 1)
        end,
        {}
    )
    local u42 = ReactOtter.useMotor(
        0,
        function(a1) -- Line: 105; upvalues: u25 (val)
            local current = u25.current

            if current == nil then
                return
            end

            current.CanvasPosition = Vector2.new(a1, 0)
        end
    )
    local v7 = {u2, u42}
    local u49 = useCallback(
        function(a1) -- Line: 113; upvalues: u25 (val), u42 (val), ReactOtter (upval), u2 (val); types: a1: number
            local current = u25.current

            if current == nil then
                return
            end

            local v1 = math.max(current.AbsoluteCanvasSize.X - current.AbsoluteWindowSize.X, 0)
            local v2 = math.clamp(current.CanvasPosition.X + a1 * (current.AbsoluteWindowSize.X * 0.8), 0, v1)

            u42(
                ReactOtter.ease(
                    v2,
                    {
                        duration = u2.Time.Time_200,
                        easingStyle = Enum.EasingStyle.Quad,
                        startingValue = current.CanvasPosition.X,
                    }
                )
            )
        end,
        v7
    )
    local v8 = {u49}
    local v9 = {u49}

    return {
        font = v3,
        onChipActivated = v2,
        scrollingFrameRef = u25,
        onScrollViewportChanged = v6,
        showLeftChevron = v1 and v4,
        showRightChevron = v1 and v5,
        onLeftChevronActivated = useCallback(
            function() -- Line: 129; upvalues: u49 (val)
                u49(-1)
            end,
            v8
        ),
        onRightChevronActivated = useCallback(
            function() -- Line: 133; upvalues: u49 (val)
                u49(1)
            end,
            v9
        ),
    }
end