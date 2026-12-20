-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.MarqueeText.MarqueeText
-- Decompile time: 7.41 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local usePreferences = Foundation.Hooks.usePreferences
local View = Foundation.View
local Text = Foundation.Text
local MarqueeTextMotion = require(script.Parent.MarqueeTextMotion)
local MarqueePlayStatus = (require(SocialCarousel.Common.Enums)).MarqueePlayStatus

local function renderCopy(a1, a2, a3, a4)
    -- Line: 16
    -- upvalues: React (val), Text (val)
    -- types: a1: string, a3: number, a4: number
    return React.createElement(
        Text,
        {
            tag = "auto-y text-align-x-left content-default",
            Text = a1,
            fontStyle = a2,
            TextTruncate = Enum.TextTruncate.None,
            Size = UDim2.fromOffset(a4, 0),
            Position = UDim2.fromOffset(a3, 0),
        }
    )
end

return function(a1)
    -- Line: 53
    -- upvalues: useTokens (val), usePreferences (val), MarqueeTextMotion (val), MarqueePlayStatus (val), React (val)
    -- upvalues: View (val), renderCopy (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = usePreferences()
    local fontStyle = a1.fontStyle or v1.Typography.LabelSmall
    local speed = if a1.speed == nil then MarqueeTextMotion.DEFAULT_SPEED else a1.speed
    local maxLoops = if a1.maxLoops == nil then
        MarqueeTextMotion.DEFAULT_MAX_LOOPS
    else
        a1.maxLoops
    local playStatus = a1.playStatus or MarqueePlayStatus.Playing
    local reducedMotion = if a1.reducedMotion == nil then v2.reducedMotion else a1.reducedMotion
    local direction = a1.direction

    if not direction then
        direction = MarqueeTextMotion.textDirectionFromLocale(game:GetService("LocalizationService").RobloxLocaleId)
    end

    local heartbeat = a1.heartbeat

    if not heartbeat then
        heartbeat = game:GetService("RunService").Heartbeat
    end

    local v3, u53 = React.useState(0)
    local v4, u58 = React.useState(0)
    local v5, u63 = React.useState(false)
    local u72 = React.useRef(if a1.initialOffset == nil then 0 else a1.initialOffset)
    local u76, u77 = React.useBinding(u72.current)
    local u81 = React.useRef(0)
    local u85 = React.useRef(false)
    local u90 = React.useRef(a1.saveOffset)
    u90.current = a1.saveOffset
    local u98 = MarqueeTextMotion.travelDistance(v3, v4)
    local v6 = MarqueeTextMotion.overflows(v3, v4)
    local v7 = false

    if playStatus ~= MarqueePlayStatus.Idle then
        v7 = not reducedMotion

        if v7 then
            v7 = not v5

            if v7 then
                v7 = false

                if u98 > 0 then
                    v7 = v6 or a1.marqueeShortTitlesEnabled == true
                end
            end
        end
    end

    local v8 = false

    if a1.holdForNextLoop == true then
        v8 = v5

        if v8 then
            v8 = false

            if playStatus ~= MarqueePlayStatus.Idle then
                v8 = not reducedMotion

                if v8 then
                    v8 = false

                    if u98 > 0 then
                        v8 = v6 or a1.marqueeShortTitlesEnabled == true
                    end
                end
            end
        end
    end

    local u151 = v7

    if u151 then
        u151 = playStatus == MarqueePlayStatus.Playing
    end

    local u155 = v7 or v8
    local v9 = not u155 and v6
    local useEffect = React.useEffect
    local v10 = {a1.text, maxLoops, reducedMotion, a1.runId, u90}

    useEffect(
        function() -- Line: 98; upvalues: u72 (val), u81 (val), u85 (val), u77 (val), u63 (val), u90 (val)
            local current = u72.current
            u72.current = 0
            u81.current = 0
            u85.current = false

            u77(current)
            u63(false)

            local current_2 = u90.current

            if current_2 ~= nil then
                current_2(current)
            end
        end,
        v10
    )

    local useCallback = React.useCallback
    v10 = {u151, u98, speed, maxLoops, a1.onFinished, u76, u90}
    local u229 = useCallback(
        function(a1_2)
            -- Line: 111
            -- upvalues: u151 (val), MarqueeTextMotion (upval), u76 (val), u81 (val), u98 (val), speed (val)
            -- upvalues: maxLoops (val), u85 (val), u77 (val), u63 (val), a1 (val), u90 (val)
            -- types: a1_2: number
            if not u151 then
                return
            end

            local v1 = MarqueeTextMotion.advance(
                {finished = false, offset = u76:getValue(), loopsCompleted = u81.current},
                u98,
                speed,
                a1_2,
                maxLoops
            )
            u81.current = v1.loopsCompleted

            if not v1.finished then
                u77(v1.offset)

                local current = u90.current

                if current ~= nil then
                    current(v1.offset)
                end

                return
            end

            if u85.current then
                return
            end

            u85.current = true
            u77(0)
            u63(true)

            if not a1.onFinished then
                return
            end

            a1.onFinished()
        end,
        v10
    )
    local v11 = {u151, heartbeat, u229}

    React.useEffect(
        function() -- Line: 143; upvalues: u151 (val), heartbeat (val), u229 (val)
            if not u151 then
                return function() -- Line: 145
                end
            end

            local u6 = heartbeat:Connect(u229)

            return function() -- Line: 149; upvalues: u6 (val)
                u6:Disconnect()
            end
        end,
        v11
    )

    v11 = {u76, u90}
    React.useEffect(
        function() -- Line: 154; upvalues: u85 (val), u90 (val), u76 (val)
            return function() -- Line: 155; upvalues: u85 (upval), u90 (upval), u76 (upval)
                if u85.current then
                    return
                end

                local current = u90.current

                if current ~= nil then
                    current(u76:getValue())
                end
            end
        end,
        v11
    )

    local u258 = direction == Enum.TextDirection.RightToLeft
    v10 = u76:map(function(a1)
        -- Line: 169
        -- upvalues: u155 (val), MarqueeTextMotion (upval), direction (val), u258 (val)
        -- types: a1: number
        if not u155 then
            return UDim2.fromOffset(0, 0)
        end

        local v1 = MarqueeTextMotion.signedOffset(a1, direction)

        if u258 then
            return UDim2.new(1, v1, 0, 0)
        end

        return UDim2.fromOffset(v1, 0)
    end)

    if not u155 then
        v11 = React.createElement(
            Text,
            {
                testId = "marquee-text",
                Text = a1.text,
                fontStyle = fontStyle,
                TextTruncate = if not v9 then Enum.TextTruncate.None else Enum.TextTruncate.AtEnd,
                tag = {
                    ["size-full-0 auto-y text-align-x-center text-truncate-end content-default"] = v9,
                    ["size-full-0 auto-y text-align-x-center content-default"] = not v9,
                },
            }
        )
    else
        local v12 = u98 + v3
        local createElement = React.createElement
        local v13 = {tag = "auto-y no-clip", Size = UDim2.fromOffset(v12, 0)}
        local v14 = if not u258 then Vector2.new(0, 0) else Vector2.new(1, 0)
        v13.AnchorPoint = v14
        v13.Position = v10
        v11 = createElement(
            View,
            v13,
            {
                Leading = renderCopy(a1.text, fontStyle, if not u258 then 0 else u98, v3),
                Trailing = renderCopy(a1.text, fontStyle, if not u258 then u98 else 0, v3),
            }
        )
    end

    return React.createElement(
        View,
        {
            tag = "size-full-0 auto-y clip",
            LayoutOrder = a1.LayoutOrder,
            onAbsoluteSizeChanged = function(a1) -- Line: 210; upvalues: u58 (val); types: a1: userdata
                u58(a1.AbsoluteSize.X)
            end,
        },
        {
            Measure = React.createElement(
                Text,
                {
                    TextTransparency = 1,
                    tag = "size-0 auto-x",
                    Text = a1.text,
                    fontStyle = fontStyle,
                    TextTruncate = Enum.TextTruncate.None,
                    onAbsoluteSizeChanged = function(a1) -- Line: 220; upvalues: u53 (val); types: a1: userdata
                        u53(a1.AbsoluteSize.X)
                    end,
                }
            ),
            Content = v11,
        }
    )
end