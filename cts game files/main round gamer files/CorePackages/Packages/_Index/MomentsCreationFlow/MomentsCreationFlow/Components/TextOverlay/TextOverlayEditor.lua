-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.TextOverlay.TextOverlayEditor
-- Decompile time: 6.78 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local TextService = game:GetService("TextService")
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local useBinding = React.useBinding
local useCallback = React.useCallback
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useEffectOnce = require(MomentsCreationFlow.Hooks.useEffectOnce)
local useOnScreenKeyboardHeight = require(MomentsCreationFlow.Hooks.useOnScreenKeyboardHeight)
local useRef = React.useRef
local useState = React.useState
local useTokens = Foundation.Hooks.useTokens
local Knob = Foundation.Knob
local Slider = Foundation.Slider
local View = Foundation.View
local TextOverlay = MomentsCommon.TextOverlay

return function(a1)
    -- Line: 41
    -- upvalues: useDeviceInsets (val), useTokens (val), useRef (val), useBinding (val), useState (val)
    -- upvalues: useOnScreenKeyboardHeight (val), useCallback (val), Dash (val), useEffectOnce (val), React (val)
    -- upvalues: TextService (val), View (val), Foundation (val), Slider (val), Knob (val), TextOverlay (val)
    -- types: a1: table
    local v1 = useDeviceInsets()
    local v2 = useTokens()
    local u7 = useRef(nil)
    local v3, u14 = useBinding(UDim2.fromOffset(0, 0))
    local u20, u21 = useState(Vector2.new(0, 0))
    local u23 = useOnScreenKeyboardHeight()
    local textOverlayEdits = a1.textOverlayEdits

    if textOverlayEdits then
        textOverlayEdits = a1.textOverlayEdits[1]
    end

    local u31 = useCallback(
        function() -- Line: 51; upvalues: u7 (val)
            if u7.current then
                u7.current:CaptureFocus()
            end
        end,
        {}
    )
    local v4 = {textOverlayEdits, a1.onTextOverlayUpdated}
    local v5 = useCallback(
        function(a1_2) -- Line: 57; upvalues: a1 (val), Dash (upval), textOverlayEdits (val); types: a1_2: userdata
            local v1 = utf8.len(a1_2.Text)

            if v1 ~= nil and v1 >= 100 then
                a1_2.Text = string.sub(a1_2.Text, 1, (utf8.offset(a1_2.Text, 101)) - 1)
            end

            a1.onTextOverlayUpdated({
                Dash.joinDeep(
                    textOverlayEdits,
                    {text = a1_2.Text}
                ),
            })
        end,
        v4
    )
    local v6 = {a1.onTextOverlayUpdated, textOverlayEdits}
    local v7 = useCallback(
        function(a1_2) -- Line: 69; upvalues: a1 (val), Dash (upval), textOverlayEdits (val); types: a1_2: number
            if not a1.textOverlayEdits then
                return
            end

            a1.onTextOverlayUpdated({
                (Dash.joinDeep(
                    textOverlayEdits,
                    {textOverlayStyle = {fontSize = a1_2}}
                )),
            })
        end,
        v6
    )
    v4 = useCallback(
        function(a1) -- Line: 82; upvalues: u21 (val); types: a1: userdata
            u21(a1.AbsoluteSize)
        end,
        {}
    )
    local v8 = false

    if u7.current ~= nil then
        v8 = a1.textOverlayEdits ~= nil
    end

    useEffectOnce(
        function() -- Line: 86; upvalues: u31 (val)
            u31()
        end,
        v8
    )

    v8 = {u20, textOverlayEdits, u23}
    React.useEffect(
        function() -- Line: 90; upvalues: textOverlayEdits (val), u23 (val), u14 (val), TextService (upval), u20 (val)
            if not textOverlayEdits then
                return
            end

            if u23 == 0 then
                u14(UDim2.fromOffset(0, 0))
                return
            end

            local TextSize = TextService:GetTextSize("W", textOverlayEdits.textOverlayStyle.fontSize, textOverlayEdits.textOverlayStyle.font, (Vector2.new(u20.X, u20.Y)))
            u14(UDim2.fromOffset(math.min(TextSize.X * 30, u20.X / 2), (math.min(TextSize.Y * 5, u20.Y / 2))))
        end,
        v8
    )

    if not a1.textOverlayEdits then
        return nil
    end

    return React.createElement(
        View,
        {
            tag = "bg-over-media-0 size-full",
            onAbsoluteSizeChanged = v4,
            stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
            ZIndex = a1.zIndex or 1,
        },
        {
            Controls = if u23 ~= 0 then
                nil
            else
                React.createElement(
                    View,
                    {
                        tag = "auto-y anchor-bottom-center col gap-large position-bottom-center size-full-0",
                    },
                    {
                        Padding = React.createElement(
                            "UIPadding",
                            {
                                PaddingTop = UDim.new(0, v2.Padding.XLarge),
                                PaddingBottom = UDim.new(0, v2.Padding.XLarge),
                                PaddingLeft = UDim.new(0, (math.max(v1.left, v2.Padding.XLarge))),
                                PaddingRight = UDim.new(0, (math.max(v1.right, v2.Padding.XLarge))),
                            }
                        ),
                        FontSizeSlider = React.createElement(
                            Slider,
                            {
                                LayoutOrder = 2,
                                knob = React.createElement(
                                    Knob,
                                    {size = Foundation.Enums.InputSize.Large}
                                ),
                                knobVisibility = Foundation.Enums.Visibility.Always,
                                onValueChanged = v7,
                                size = Foundation.Enums.InputSize.XSmall,
                                range = NumberRange.new(10, 32),
                                value = a1.textOverlayEdits[1].textOverlayStyle.fontSize,
                                variant = Foundation.Enums.SliderVariant.Standard,
                            }
                        ),
                    }
                ),
            TextOverlay = React.createElement(
                TextOverlay,
                {
                    editable = true,
                    onActivated = u31,
                    size = v3,
                    textOverlayEdit = Dash.joinDeep(
                        textOverlayEdits,
                        {rotation = 0, scale = 1, position = UDim2.fromScale(0.5, 0.5)}
                    ),
                    onTextChanged = v5,
                    textBoxRef = u7,
                }
            ),
        }
    )
end