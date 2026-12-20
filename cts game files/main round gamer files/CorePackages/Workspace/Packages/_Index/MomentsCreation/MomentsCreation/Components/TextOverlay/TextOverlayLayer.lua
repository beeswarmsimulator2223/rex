-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.TextOverlay.TextOverlayLayer
-- Decompile time: 57.92 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local GuiService = game:GetService("GuiService")
local TextService = game:GetService("TextService")
local EngineFeature = game:GetEngineFeature("UIDragDetectorFixEventPositionEnabled")
local Button = Foundation.Button
local View = Foundation.View
local useAnimatedBinding = ReactOtter.useAnimatedBinding
local useBinding = React.useBinding
local useCallback = React.useCallback
local useEffect = React.useEffect
local useMemo = React.useMemo
local useRef = React.useRef
local useSignalState = SignalsReact.useSignalState
local useTokens = Foundation.Hooks.useTokens
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useIsMultiTouchActive = MomentsCommon.Hooks.useIsMultiTouchActive
local OverlayDisplay = MomentsCommon.Components.OverlayDisplay
local TextOverlay = MomentsCommon.Components.TextOverlay
local TextOverlayDisplay = MomentsCommon.Components.TextOverlayDisplay
local getScale = MomentsCommon.Utils.getScale
local GetFFlagMomentsStickerButton = MomentsCommon.Flags.GetFFlagMomentsStickerButton
local GetFFlagEnableMomentTextGeneration = MomentsCommon.Flags.GetFFlagEnableMomentTextGeneration
local FFlagMomentsTextOverlayV2Redesign = MomentsCommon.Flags.FFlagMomentsTextOverlayV2Redesign
local EventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local CreationFlowState = require(MomentsCreation.Enums.CreationFlowState)
local Constants = require(MomentsCreation.Constants)

require(MomentsCreation.Types.CreationFlowTypes)
require(Parent.MomentsTypes)

local TextOverlayTrashZone = require(MomentsCreation.Components.TextOverlay.TextOverlayTrashZone)
local useOnScreenKeyboardHeight = require(MomentsCreation.Hooks.useOnScreenKeyboardHeight)
local useOnScreenKeyboardTop = require(MomentsCreation.Hooks.useOnScreenKeyboardTop)
local useCreationFlowStrings = require(MomentsCreation.Hooks.useCreationFlowStrings)
local GetFFlagMomentsGenerateTextInTextOverlay = require(MomentsCreation.Flags.GetFFlagMomentsGenerateTextInTextOverlay)
local makeDefaultTextOverlayEdit = require(MomentsCreation.Utils.makeDefaultTextOverlayEdit)
local makeTextOverlayEditsForEditor = require(MomentsCreation.Utils.makeTextOverlayEditsForEditor)
local fitTextOverlayFontSize = require(MomentsCreation.Utils.fitTextOverlayFontSize)
local computeEditorChipLayout = require(MomentsCreation.Utils.computeEditorChipLayout)
local isPointOverTrashTarget = require(MomentsCreation.Utils.isPointOverTrashTarget)
local playDragToDeleteHaptic = require(MomentsCreation.Utils.playDragToDeleteHaptic)
local FFlagMomentsTextOverlayChipGrowAboveKeyboard = MomentsCommon.Flags.FFlagMomentsTextOverlayChipGrowAboveKeyboard
local FFlagMomentsTextOverlayToolbarWhileTyping = require(MomentsCreation.Flags.FFlagMomentsTextOverlayToolbarWhileTyping)
local FFlagMomentsTextOverlayEdgeClipFix = MomentsCommon.Flags.FFlagMomentsTextOverlayEdgeClipFix
local FFlagMomentsTextOverlayChipGrowWidth = require(MomentsCreation.Flags.FFlagMomentsTextOverlayChipGrowWidth)
local FFlagMomentsTextOverlayNativeTextFit = require(MomentsCreation.Flags.FFlagMomentsTextOverlayNativeTextFit)
local FFlagMomentsTextOverlayModalTextFix = require(MomentsCreation.Flags.FFlagMomentsTextOverlayModalTextFix)
local FFlagMomentsTextOverlayDragToDeleteRefinement = require(MomentsCreation.Flags.FFlagMomentsTextOverlayDragToDeleteRefinement)
local FFlagMomentsTextOverlayTopNav = require(MomentsCreation.Flags.FFlagMomentsTextOverlayTopNav)
local VerticalFontSizeSlider = require(MomentsCreation.Components.TextOverlay.VerticalFontSizeSlider)
local TextOverlayToolbar = require(MomentsCreation.Components.TextOverlay.TextOverlayToolbar)
local EditorTopNav = require(MomentsCreation.Components.EditorTopNav)
local u185 = {dampingRatio = 0.85, frequency = 12}
local u196 = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), (NumberSequenceKeypoint.new(1, 0.2))})

local function resolveKeyboardTop(a1, a2, a3) -- Line: 164; types: a1: number?, a2: number, a3: number
    return a1 or a2 - a3
end

local u200 = FFlagMomentsTextOverlayV2Redesign

if u200 then
    u200 = FFlagMomentsTextOverlayChipGrowAboveKeyboard

    if u200 then
        u200 = FFlagMomentsTextOverlayToolbarWhileTyping
    end
end

local function useToolbarWhileTyping(a1, a2)
    -- Line: 178
    -- upvalues: FFlagMomentsTextOverlayV2Redesign (val), FFlagMomentsTextOverlayChipGrowAboveKeyboard (val)
    -- upvalues: FFlagMomentsTextOverlayToolbarWhileTyping (val), useOnScreenKeyboardTop (val), React (val)
    -- upvalues: useCallback (val), useRef (val), useEffect (val)
    -- types: a2: table
    local v1 = 0
    local v2 = nil
    local v3 = nil

    if FFlagMomentsTextOverlayV2Redesign
        and FFlagMomentsTextOverlayChipGrowAboveKeyboard
        and FFlagMomentsTextOverlayToolbarWhileTyping then
        v3 = useOnScreenKeyboardTop()
        local v4, v5 = React.useState(0)
        v1 = v4
        local u18 = v5
        v2 = useCallback(
            function(a1) -- Line: 193; upvalues: u18 (ref); types: a1: userdata
                u18(a1.AbsoluteSize.Y)
            end,
            {}
        )
        local textOverlayStyle = if a1 == nil then nil else a1.textOverlayStyle
        local u40 = if textOverlayStyle == nil then
            nil
        else
            ("%*|%*|%*"):format(tostring(textOverlayStyle.font), tostring(textOverlayStyle.fontColor), (tostring(textOverlayStyle.textXAlignment)))
        local u44 = useRef(u40)
        local v6 = {u40}

        useEffect(
            function() -- Line: 206; upvalues: u44 (val), u40 (val), a2 (val)
                local current = u44.current
                u44.current = u40

                if current ~= nil and u40 ~= nil and current ~= u40 then
                    local current_2 = a2.current

                    if current_2 ~= nil and current_2:IsFocused() then
                        current_2:ReleaseFocus()
                    end
                end
            end,
            v6
        )
    end

    return v1, v2, v3
end

local function GenerateTextButton(a1)
    -- Line: 225
    -- upvalues: useTokens (val), useCreationFlowStrings (val), useSignalState (val), useCallback (val), React (val)
    -- upvalues: View (val), Button (val), Foundation (val), BuilderIcons (val)
    -- types: a1: table
    local controller = a1.controller
    local v1 = useTokens()

    return React.createElement(
        View,
        {
            tag = "position-bottom-right anchor-bottom-right auto-xy",
            ZIndex = 10,
            padding = {
                bottom = UDim.new(0, v1.Padding.Large),
                right = UDim.new(0, v1.Padding.Large),
            },
        },
        {
            Button = React.createElement(
                Button,
                {
                    fillBehavior = Foundation.Enums.FillBehavior.Fit,
                    icon = BuilderIcons.Icon.TagSparkle,
                    text = (useCreationFlowStrings()).GenerateTextCta,
                    variant = Foundation.Enums.ButtonVariant.Emphasis,
                    onActivated = useCallback(
                        function() -- Line: 231; upvalues: controller (val)
                            controller.beginTool("generateText")
                        end,
                        {controller}
                    ),
                    isLoading = useSignalState(controller.getIsGenerating),
                    size = Foundation.Enums.InputSize.Medium,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 257
    -- upvalues: useSignalState (val), getScale (val), useMemo (val), Signals (val), CreationFlowState (val)
    -- upvalues: useRef (val), useBinding (val), useOnScreenKeyboardHeight (val), u200 (val)
    -- upvalues: useToolbarWhileTyping (val), FFlagMomentsTextOverlayModalTextFix (val)
    -- upvalues: FFlagMomentsTextOverlayV2Redesign (val), Constants (val), FFlagMomentsTextOverlayEdgeClipFix (val)
    -- upvalues: TextService (val), fitTextOverlayFontSize (val), useCallback (val), GetFFlagMomentsStickerButton (val)
    -- upvalues: Dash (val), GetFFlagEnableMomentTextGeneration (val), fireAnalyticsEvent (val), EventNames (val)
    -- upvalues: makeCreationEventFields (val), useDeviceInsets (val), FFlagMomentsTextOverlayTopNav (val)
    -- upvalues: useTokens (val), FFlagMomentsTextOverlayDragToDeleteRefinement (val), useCreationFlowStrings (val)
    -- upvalues: useAnimatedBinding (val), useIsMultiTouchActive (val), EngineFeature (val), GuiService (val)
    -- upvalues: isPointOverTrashTarget (val), ReactOtter (val), playDragToDeleteHaptic (val), u185 (val)
    -- upvalues: useEffect (val), makeTextOverlayEditsForEditor (val), makeDefaultTextOverlayEdit (val)
    -- upvalues: FFlagMomentsTextOverlayChipGrowAboveKeyboard (val), computeEditorChipLayout (val)
    -- upvalues: FFlagMomentsTextOverlayChipGrowWidth (val), FFlagMomentsTextOverlayNativeTextFit (val), React (val)
    -- upvalues: View (val), Foundation (val), TextOverlay (val), GetFFlagMomentsGenerateTextInTextOverlay (val)
    -- upvalues: GenerateTextButton (val), VerticalFontSizeSlider (val), u196 (val), EditorTopNav (val)
    -- upvalues: TextOverlayToolbar (val), OverlayDisplay (val), TextOverlayDisplay (val), TextOverlayTrashZone (val)
    -- types: a1: table
    local fontSize, v1, v2, v3, v4, v5, v6, v7
    local controller = a1.controller
    local v8 = useSignalState(controller.getStep)
    local u8 = useSignalState(a1.ctx.getItemSize)
    local v9 = useSignalState(a1.ctx.getItemResolution)
    local textOverlays = useSignalState(controller.getComposedEdits).textOverlays
    local u21 = getScale(u8, v9, Enum.ScaleType.Crop)
    local v10 = {controller}
    local v11 = useSignalState(
        (useMemo(
            function() -- Line: 268; upvalues: Signals (upval), controller (val)
                return Signals.createComputed(function(a1) -- Line: 269; upvalues: controller (upval)
                    local v1 = controller.getActiveSession(a1)

                    if v1 ~= nil then
                        return (v1.getDraft(a1))
                    end

                    return nil
                end)
            end,
            v10
        ))
    )
    local u33 = v8 == CreationFlowState.TextOverlay
    local u36 = v11

    if u36 then
        u36 = v11[1]
    end

    local u39 = useRef(nil)
    local v12 = useRef(nil)
    local v13, u49 = useBinding(UDim2.fromOffset(0, 0))
    local u51 = useOnScreenKeyboardHeight()
    local v14 = u200
    local v15, v16, v17 = useToolbarWhileTyping(u36, u39)
    local v18 = nil

    if FFlagMomentsTextOverlayModalTextFix then
        v18 = useSignalState(controller.getActiveModal)
    end

    local u71 = FFlagMomentsTextOverlayModalTextFix

    if u71 then
        u71 = v18 ~= nil
    end

    local v19 = nil

    if FFlagMomentsTextOverlayModalTextFix then
        v19 = if not FFlagMomentsTextOverlayV2Redesign then 1 else if not (u21 > 0) then 1 else 1 / u21
    end

    if not FFlagMomentsTextOverlayV2Redesign then
        fontSize = if u36 == nil then
            Constants.TextOverlay.DefaultFontSize
        else
            u36.textOverlayStyle.fontSize
    else
        v1 = {u36, u51, u8}
        fontSize = useMemo(
            function()
                -- Line: 320
                -- upvalues: u36 (val), Constants (upval), u51 (val), u8 (val)
                -- upvalues: FFlagMomentsTextOverlayEdgeClipFix (upval), TextService (upval)
                -- upvalues: fitTextOverlayFontSize (upval)
                if u36 == nil then
                    return Constants.TextOverlay.DefaultFontSize
                end

                local fontSize = u36.textOverlayStyle.fontSize

                if u51 > 0 then
                    return Constants.TextOverlay.DefaultFontSize
                end

                local v1 = math.min(300, u8.X * 0.9)

                if FFlagMomentsTextOverlayEdgeClipFix then
                    local X_2 = (TextService:GetTextSize(" ", fontSize, u36.textOverlayStyle.font, (Vector2.new(1000000, 1000000)))).X
                    v1 = math.min(276 - ((math.ceil(fontSize * 0.08)) + (math.ceil(X_2)) * 2), u8.X * 0.9)
                end

                return fitTextOverlayFontSize(u36.text, u36.textOverlayStyle.font, fontSize, v1, u8.Y * 0.8, Constants.TextOverlay.MinFontSize)
            end,
            v1
        )
    end

    local u119 = useCallback(
        function() -- Line: 357; upvalues: u39 (val)
            if u39.current then
                u39.current:CaptureFocus()
            end
        end,
        {}
    )
    local v20 = useCallback(
        function() -- Line: 365; upvalues: u39 (val)
            if u39.current then
                u39.current:ReleaseFocus()
            end
        end,
        {}
    )
    local v21 = {controller}
    v1 = useCallback(
        function(a1)
            -- Line: 371
            -- upvalues: controller (val), GetFFlagMomentsStickerButton (upval), Dash (upval)
            -- types: a1: userdata
            local v1 = controller.getActiveSession(false)

            if v1 == nil then
                return
            end

            local v2 = v1.getDraft(false)
            local v3 = v2 and v2[1]

            if v3 == nil then
                return
            end

            local v4 = utf8.len(a1.Text)

            if v4 ~= nil and v4 >= 100 then
                local v5 = utf8.offset(a1.Text, 101)

                if not GetFFlagMomentsStickerButton() or v5 then
                    a1.Text = string.sub(a1.Text, 1, v5 - 1)
                end
            end

            v1.update({
                Dash.joinDeep(
                    v3,
                    {text = a1.Text}
                ),
            })
        end,
        v21
    )
    local v22 = {controller}
    local v23 = useCallback(
        function() -- Line: 398; upvalues: GetFFlagEnableMomentTextGeneration (upval), controller (val)
            if GetFFlagEnableMomentTextGeneration() and controller.getIsGenerating(false) then
                controller.onDisabledToolActivated("text")
                return
            end

            controller.beginTool("text")
        end,
        v22
    )
    local v24 = {controller}
    local u143 = useCallback(
        function(a1) -- Line: 411; upvalues: controller (val); types: a1: table?
            controller.updateCommittedEdit("text", a1)
        end,
        v24
    )
    v22 = nil
    v24 = nil
    local u161 = nil

    if FFlagMomentsTextOverlayV2Redesign then
        local u153 = useRef(false)
        local u157 = useRef(false)
        u161 = useRef(false)
        v2 = {controller}
        v22 = useCallback(
            function(a1)
                -- Line: 429
                -- upvalues: controller (val), Dash (upval), u153 (ref), fireAnalyticsEvent (upval), EventNames (upval)
                -- upvalues: makeCreationEventFields (upval)
                -- types: a1: number
                local textOverlays = controller.getComposedEdits(false).textOverlays
                local v1 = textOverlays and textOverlays[1]

                if v1 == nil then
                    return
                end

                controller.updateCommittedEdit(
                    "text",
                    {
                        Dash.joinDeep(
                            v1,
                            {scale = a1}
                        ),
                    }
                )

                if not u153.current then
                    u153.current = true
                    fireAnalyticsEvent(EventNames.EditingFlowTextOverlayRescaleUsed, makeCreationEventFields.makeTextOverlayEventFields())
                end
            end,
            v2
        )
        v2 = {controller}
        v24 = useCallback(
            function(a1)
                -- Line: 446
                -- upvalues: controller (val), Dash (upval), u157 (ref), fireAnalyticsEvent (upval), EventNames (upval)
                -- upvalues: makeCreationEventFields (upval)
                -- types: a1: number
                local textOverlays = controller.getComposedEdits(false).textOverlays
                local v1 = textOverlays and textOverlays[1]

                if v1 == nil then
                    return
                end

                controller.updateCommittedEdit(
                    "text",
                    {
                        Dash.joinDeep(
                            v1,
                            {rotation = a1}
                        ),
                    }
                )

                if not u157.current then
                    u157.current = true
                    fireAnalyticsEvent(EventNames.EditingFlowTextOverlayRotateUsed, makeCreationEventFields.makeTextOverlayEventFields())
                end
            end,
            v2
        )
    end

    local u178 = nil

    if FFlagMomentsTextOverlayV2Redesign then
        u178 = useDeviceInsets()
    end

    local v25 = FFlagMomentsTextOverlayTopNav
    v2 = nil
    local v26 = nil
    local v27 = nil

    if FFlagMomentsTextOverlayTopNav then
        v2 = useTokens()
        local v28 = {controller}
        v26 = useCallback(
            function() -- Line: 480; upvalues: controller (val)
                controller.discardActiveTool()
            end,
            v28
        )
        v28 = {controller}
        v27 = useCallback(
            function() -- Line: 483; upvalues: controller (val)
                controller.commitActiveTool()
            end,
            v28
        )
    end

    local u203 = useRef(nil)
    local u211 = nil
    local u215 = nil
    local TextOverlayDragHereToDelete = nil

    if FFlagMomentsTextOverlayDragToDeleteRefinement then
        u211 = useRef(nil)
        u215 = useRef(nil)
        TextOverlayDragHereToDelete = useCreationFlowStrings().TextOverlayDragHereToDelete
    end

    local u221 = useRef(false)
    local v29, u225 = useBinding(false)
    local u228, u229 = useAnimatedBinding(1)
    local v30, u233 = useAnimatedBinding(1)
    local u255 = false

    if FFlagMomentsTextOverlayV2Redesign then
        u255 = useIsMultiTouchActive(v8 == CreationFlowState.Preview)
    end

    local v31 = {u178, u228}
    local u279 = useCallback(
        function(a1)
            -- Line: 514
            -- upvalues: u203 (val), FFlagMomentsTextOverlayV2Redesign (upval), EngineFeature (upval), u178 (ref)
            -- upvalues: GuiService (upval), FFlagMomentsTextOverlayDragToDeleteRefinement (upval), u211 (ref)
            -- upvalues: u215 (ref), u221 (val), u228 (val), isPointOverTrashTarget (upval)
            -- types: a1: userdata
            local current = u203.current

            if current == nil then
                return false
            end

            local zero = Vector2.zero
            local v1 = 0

            if FFlagMomentsTextOverlayV2Redesign and not EngineFeature and u178 ~= nil then
                zero = (GuiService:GetGuiInset()) + Vector2.new(u178.left, u178.top)
            end

            if FFlagMomentsTextOverlayV2Redesign then
                v1 = 24
            end

            if FFlagMomentsTextOverlayV2Redesign and FFlagMomentsTextOverlayDragToDeleteRefinement then
                local current_2 = if not u211 then nil else u211.current

                if current_2 ~= nil and u215 ~= nil then
                    local v2 = a1 - zero
                    local v3 = current_2.AbsoluteSize.X / 2
                    local v4 = current_2.AbsolutePosition + current_2.AbsoluteSize / 2

                    if not u221.current and (math.abs((u228:getValue()) - 1)) < 0.01 then
                        u215.current = {center = v4, radius = v3}
                    end

                    local current_3 = u215.current

                    if not current_3 then
                        current_3 = {center = v4}
                        current_3.radius = v3 / math.max(u228:getValue(), 1)
                    end

                    if not u221.current then
                        return (v2 - current_3.center).Magnitude <= current_3.radius
                    end

                    local v5 = true

                    if not ((v2 - current_3.center).Magnitude <= current_3.radius * 1.15 + 8) then
                        v5 = (v2 - v4).Magnitude <= v3 + 8
                    end

                    return v5
                end

                return false
            end

            return isPointOverTrashTarget(a1, zero, current.AbsolutePosition, current.AbsoluteSize, v1)
        end,
        v31
    )
    local v32 = {a1.ctx, u229, u233, u225}
    local v33 = useCallback(
        function()
            -- Line: 559
            -- upvalues: FFlagMomentsTextOverlayV2Redesign (upval), a1 (val), u221 (val), u229 (val), ReactOtter (upval)
            -- upvalues: u233 (val), u225 (val), u161 (ref), fireAnalyticsEvent (upval), EventNames (upval)
            -- upvalues: makeCreationEventFields (upval)
            if not FFlagMomentsTextOverlayV2Redesign then
                return
            end

            if a1.ctx.setIsOverlayDragging then
                a1.ctx.setIsOverlayDragging(true)
            end

            u221.current = false
            u229(ReactOtter.instant(1))
            u233(ReactOtter.instant(1))
            u225(true)

            if not u161.current then
                u161.current = true
                fireAnalyticsEvent(EventNames.EditingFlowTextOverlayRepositionUsed, makeCreationEventFields.makeTextOverlayEventFields())
            end
        end,
        v32
    )
    local v34 = {u279, u229, u233}
    v31 = useCallback(
        function(a1)
            -- Line: 580
            -- upvalues: FFlagMomentsTextOverlayV2Redesign (upval), u279 (val), u221 (val)
            -- upvalues: FFlagMomentsTextOverlayDragToDeleteRefinement (upval), playDragToDeleteHaptic (upval)
            -- upvalues: u229 (val), ReactOtter (upval), u185 (upval), u233 (val)
            -- types: a1: userdata
            if not FFlagMomentsTextOverlayV2Redesign then
                return
            end

            local v1 = u279(a1)

            if v1 == u221.current then
                return
            end

            u221.current = v1

            if FFlagMomentsTextOverlayDragToDeleteRefinement and v1 then
                playDragToDeleteHaptic()
            end

            local v2 = if not v1 then 1 else 1.15
            u229((ReactOtter.spring(v2, u185)))

            v2 = if not v1 then 1 else 0.45
            u233((ReactOtter.spring(v2, u185)))
        end,
        v34
    )
    local v35 = {a1.ctx, controller, u143, u225, u229, u233}
    v32 = useCallback(
        function(a1_2)
            -- Line: 603
            -- upvalues: FFlagMomentsTextOverlayV2Redesign (upval), u143 (val), a1 (val), u221 (val), u225 (val)
            -- upvalues: u229 (val), ReactOtter (upval), fireAnalyticsEvent (upval), EventNames (upval)
            -- upvalues: makeCreationEventFields (upval), controller (val), u233 (val)
            -- types: a1_2: table?
            if not FFlagMomentsTextOverlayV2Redesign then
                u143(a1_2)
                return
            end

            if a1.ctx.setIsOverlayDragging then
                a1.ctx.setIsOverlayDragging(false)
            end

            local current = u221.current
            u221.current = false

            u225(false)
            u229(ReactOtter.instant(1))

            if current then
                fireAnalyticsEvent(EventNames.EditingFlowTextOverlayDeletedViaTrash, makeCreationEventFields.makeTextOverlayEventFields())
                controller.updateCommittedEdit("text", nil)

                return
            end

            u233(ReactOtter.instant(1))
            u143(a1_2)
        end,
        v35
    )
    local v36 = {textOverlays}

    useEffect(
        function()
            -- Line: 645
            -- upvalues: FFlagMomentsTextOverlayV2Redesign (upval), textOverlays (val), u233 (val), ReactOtter (upval)
            if not FFlagMomentsTextOverlayV2Redesign then
                return
            end

            if textOverlays == nil or #textOverlays == 0 then
                u233(ReactOtter.instant(1))
            end
        end,
        v36
    )

    if FFlagMomentsTextOverlayV2Redesign then
        v36 = {u255, a1.ctx, u225, u229, u233}
        useEffect(
            function()
                -- Line: 660
                -- upvalues: FFlagMomentsTextOverlayV2Redesign (upval), u255 (ref), u221 (val), u225 (val), u229 (val)
                -- upvalues: ReactOtter (upval), u233 (val), a1 (val)
                if FFlagMomentsTextOverlayV2Redesign and u255 then
                    u221.current = false
                    u225(false)
                    u229(ReactOtter.instant(1))
                    u233(ReactOtter.instant(1))

                    if a1.ctx.setIsOverlayDragging then
                        a1.ctx.setIsOverlayDragging(false)
                    end
                end
            end,
            v36
        )
    end

    v36 = {u33, textOverlays, controller, u21}
    useEffect(
        function()
            -- Line: 684
            -- upvalues: u33 (val), controller (val), makeTextOverlayEditsForEditor (upval), textOverlays (val)
            -- upvalues: makeDefaultTextOverlayEdit (upval), u21 (val)
            if not u33 then
                return
            end

            local v1 = controller.getActiveSession(false)

            if v1 ~= nil and v1.getDraft(false) == nil then
                v1.update(makeTextOverlayEditsForEditor(textOverlays, makeDefaultTextOverlayEdit(), u21))
            end
        end,
        v36
    )

    local u405 = useRef(false)
    local v37 = {u33, u36, u119}

    useEffect(
        function() -- Line: 700; upvalues: u33 (val), u405 (val), u39 (val), u36 (val), u119 (val)
            if not u33 then
                u405.current = false

                if u39.current then
                    u39.current:ReleaseFocus()
                end

                return
            end

            if not u405.current and u39.current ~= nil and u36 ~= nil then
                u119()

                u405.current = true
            end
        end,
        v37
    )

    if FFlagMomentsTextOverlayModalTextFix then
        local u438 = useRef(false)
        v3 = {u71, u33, u119}

        useEffect(
            function() -- Line: 721; upvalues: u39 (val), u71 (val), u438 (val), u33 (val), u119 (val)
                local current = u39.current

                if not u71 then
                    if u438.current then
                        u438.current = false

                        if u33 then
                            u119()
                        end
                    end

                    return
                end

                if current ~= nil and current:IsFocused() then
                    u438.current = true
                    current:ReleaseFocus()
                end
            end,
            v3
        )
    end

    v37 = {u33, u36, fontSize, u51, u8}
    useEffect(
        function()
            -- Line: 737
            -- upvalues: u33 (val), u36 (val), FFlagMomentsTextOverlayV2Redesign (upval)
            -- upvalues: FFlagMomentsTextOverlayChipGrowAboveKeyboard (upval), u51 (val), u49 (val), TextService (upval)
            -- upvalues: fontSize (ref), u8 (val)
            if u33 and u36 ~= nil then
                if FFlagMomentsTextOverlayV2Redesign and FFlagMomentsTextOverlayChipGrowAboveKeyboard then
                    return
                end

                if u51 == 0 then
                    u49(UDim2.fromOffset(0, 0))
                    return
                end

                local TextSize = TextService:GetTextSize("W", fontSize, u36.textOverlayStyle.font, (Vector2.new(u8.X, u8.Y)))
                u49(UDim2.fromOffset(math.min(TextSize.X * 30, u8.X / 2), (math.min(TextSize.Y * 5, u8.Y / 2))))
            end
        end,
        v37
    )

    v35 = not FFlagMomentsTextOverlayV2Redesign or u51 == 0

    if not u33 then
        if textOverlays ~= nil and #textOverlays ~= 0 then
            v37 = v8 == CreationFlowState.Preview and not u255
            v3 = FFlagMomentsTextOverlayV2Redesign and v36
            v4 = FFlagMomentsTextOverlayV2Redesign and v36
            v5 = FFlagMomentsTextOverlayV2Redesign and FFlagMomentsTextOverlayDragToDeleteRefinement
            local v38 = if not GetFFlagMomentsStickerButton() then
                React.createElement(
                    TextOverlayDisplay,
                    {
                        editable = false,
                        clampToBoundsEnabled = not v5,
                        unboundedDragEnabled = if not v5 then nil else true,
                        draggable = v37,
                        itemResolution = v9,
                        itemSize = u8,
                        scaleType = Enum.ScaleType.Crop,
                        onTextOverlayActivated = if not v36 then nil else v23,
                        onTextOverlayDragBegin = if not v36 then nil else v33,
                        onTextOverlayDragContinue = if not v3 then nil else v31,
                        onTextOverlayDragEnd = if not v36 then nil else v32,
                        onTextOverlayRotationChanged = if not v4 then nil else v24,
                        onTextOverlayScaleChanged = if not v4 then nil else v22,
                        selected = v4,
                        textOverlayEdits = textOverlays,
                        visualScale = if not v3 then nil else v30,
                        zIndex = a1.zIndex,
                    }
                )
            else
                React.createElement(
                    OverlayDisplay,
                    {
                        editable = false,
                        clampToBoundsEnabled = not v5,
                        unboundedDragEnabled = if not v5 then nil else true,
                        draggable = v37,
                        itemResolution = v9,
                        itemSize = u8,
                        scaleType = Enum.ScaleType.Crop,
                        onOverlayActivated = if not v36 then nil else v23,
                        onOverlayDragBegin = if not v36 then nil else v33,
                        onOverlayDragContinue = if not v3 then nil else v31,
                        onOverlayDragEnd = if not v36 then nil else v32,
                        onOverlayRotationChanged = if not v4 then nil else v24,
                        onOverlayScaleChanged = if not v4 then nil else v22,
                        overlayEdits = textOverlays,
                        overlayComponent = TextOverlay,
                        selected = v4,
                        visualScale = if not v3 then nil else v30,
                        zIndex = a1.zIndex,
                    }
                )

            if not v3 then
                return v38
            end

            return (React.createElement(
                View,
                {tag = "size-full", ZIndex = a1.zIndex or 1},
                {
                    Overlay = v38,
                    TrashZone = React.createElement(
                        TextOverlayTrashZone,
                        {
                            circleRef = u211,
                            highlightScale = u228,
                            label = TextOverlayDragHereToDelete,
                            ref = u203,
                            visible = v29,
                            ZIndex = (a1.zIndex or 1) + 10,
                        }
                    ),
                }
            ))
        end

        return nil
    end

    if u36 == nil then
        return nil
    end

    local size = nil
    local position = UDim2.fromScale(0.5, 0.5)
    local fontSize_2 = fontSize
    v4 = FFlagMomentsTextOverlayV2Redesign and FFlagMomentsTextOverlayChipGrowAboveKeyboard and u51 > 0
    v5 = nil

    if v4 then
        local CurrentCamera = workspace.CurrentCamera
        local Y = if not CurrentCamera then u8.Y else CurrentCamera.ViewportSize.Y
        local Y_2 = if not v12.current then 0 else v12.current.AbsolutePosition.Y
        v5 = (v17 or Y - u51) - Y_2
        v7 = {
            maxChipWidth = 300,
            chipPadding = 12,
            overhangFraction = 0.08,
            text = u36.text,
            font = u36.textOverlayStyle.font,
            itemWidth = u8.X,
            viewportHeight = Y,
            keyboardHeight = u51,
            keyboardTop = v17,
            layerTopY = Y_2,
        }
        v7.keyboardGap = if not v14 then 48 else if not (v15 > 0) then 48 else v15 + 16 + 12
        v7.topMargin = if not v25 then
            48
        else
            Y_2 + u178.top + v2.Padding.Medium + v2.Size.Size_1000
        v7.growWidthWithText = FFlagMomentsTextOverlayChipGrowWidth
        v7.nativeTextFit = FFlagMomentsTextOverlayNativeTextFit
        v6 = computeEditorChipLayout(v7)
        fontSize_2 = v6.fontSize
        size = v6.size
        position = v6.position
    end

    local createElement = React.createElement
    local v39 = {
        tag = "size-full bg-over-media-0",
        onActivated = if not FFlagMomentsTextOverlayV2Redesign then
            nil
        else
            if not FFlagMomentsTextOverlayChipGrowAboveKeyboard then nil else v20,
        ref = v12,
    }
    v39.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}
    v39.ZIndex = a1.zIndex or 1
    v6 = {}
    local createElement_2 = React.createElement
    local v40 = {
        editable = true,
        additionalScale = if not FFlagMomentsTextOverlayV2Redesign then nil else u21,
        fitToContent = u51 == 0,
        onActivated = u119,
        size = if not v4 then v13 else size,
        textOverlayEdit = Dash.joinDeep(
            u36,
            {
                rotation = 0,
                position = position,
                scale = v19,
                textOverlayStyle = {fontSize = fontSize_2},
            }
        ),
        onTextChanged = v1,
        textBoxRef = u39,
        textVisible = if not u71 then nil else false,
    }
    v6.TextOverlay = createElement_2(TextOverlay, v40)
    v6.GenerateText = if not GetFFlagMomentsGenerateTextInTextOverlay()
        or not controller.getCanGenerateText(false) then
        nil
    else
        React.createElement(
            GenerateTextButton,
            {controller = controller}
        )
    v6.VerticalFontSizeSlider = if not FFlagMomentsTextOverlayV2Redesign or not v35 then
        nil
    else
        React.createElement(
            VerticalFontSizeSlider,
            {controller = controller, mediaHeight = u8.Y}
        )
    v6.BottomScrim = if not FFlagMomentsTextOverlayV2Redesign then
        nil
    else
        React.createElement(
            View,
            {
                ZIndex = 5,
                tag = "position-bottom-center anchor-bottom-center",
                Size = UDim2.new(1, 0, 0, 200),
                backgroundStyle = {Color3 = Color3.new(0, 0, 0)},
            },
            {
                UIGradient = React.createElement(
                    "UIGradient",
                    {Rotation = 90, Transparency = u196}
                ),
            }
        )
    v6.TopNav = if not v25 then
        nil
    else
        React.createElement(
            EditorTopNav,
            {
                backTestId = "--moments-creation-view-textoverlay-back",
                saveTestId = "--moments-creation-button-textoverlay-save",
                zIndex = 5,
                onBack = v26,
                onSave = v27,
            }
        )

    if v14 then
        local createElement_8 = React.createElement
        v40 = {tag = "position-top-left anchor-top-left", ZIndex = 10}
        local v41 = if v5 == nil then UDim2.fromScale(1, 1) else UDim2.new(1, 0, 0, v5 - 16)
        v40.Size = v41
        v7 = createElement_8(
            View,
            v40,
            {
                Toolbar = React.createElement(
                    TextOverlayToolbar,
                    {
                        isKeyboardVisible = false,
                        controller = controller,
                        onAbsoluteSizeChanged = v16,
                    }
                ),
            }
        )
    else
        v7 = if not FFlagMomentsTextOverlayV2Redesign then
            nil
        else
            React.createElement(
                TextOverlayToolbar,
                {controller = controller, isKeyboardVisible = u51 > 0}
            )
    end

    v6.TextOverlayToolbar = v7

    return (createElement(View, v39, v6))
end