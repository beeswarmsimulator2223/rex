-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions.Components.ReactionButton
-- Decompile time: 6.38 ms

local Reactions = script:FindFirstAncestor("Reactions")
local Parent = Reactions.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Reaction = require(Reactions.Components.Reaction)
local ReactionSize = require(Reactions.Enums.ReactionSize)

require(Reactions.Enums.ReactionType)

local ControlState = Foundation.Enums.ControlState
local View = Foundation.View
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens
local u39 = game:DefineFastFlag("ReactionPickerShiftHighlight", false)
local u43 = Vector2.new(0.5, 0.5)
local u44 = {frequency = 4, dampingRatio = 0.65}
local u45 = {frequency = 4, dampingRatio = 1}

local function getCenter(a1) -- Line: 44; types: a1: userdata
    return a1.AbsolutePosition + a1.AbsoluteSize / 2
end

return React.memo(function(a1)
    -- Line: 50
    -- upvalues: useTokens (val), usePreferences (val), React (val), ControlState (val), ReactOtter (val), u45 (val)
    -- upvalues: u44 (val), View (val), u39 (val), u43 (val), Reaction (val), ReactionSize (val)
    -- types: a1: table
    local u2 = useTokens()
    local reducedMotion = usePreferences().reducedMotion
    local v1 = {u2}
    local v2 = React.useMemo(
        function() -- Line: 54; upvalues: u2 (val)
            return {
                radius = UDim.new(0, u2.Radius.Circle),
                offset = u2.Size.Size_150,
                borderWidth = u2.Stroke.Thicker,
            }
        end,
        v1
    )
    local v3, u16 = React.useState(false)
    local v4 = React.useCallback(
        function(a1) -- Line: 63; upvalues: u16 (val), ControlState (upval)
            u16(a1 == ControlState.Hover)
        end,
        {}
    )
    local u24 = true

    if a1.isHovered ~= true then
        u24 = v3
    end

    local v5, u29 = ReactOtter.useAnimatedBinding(0)
    local v6 = {u24, reducedMotion}

    React.useEffect(
        function() -- Line: 69; upvalues: u24 (val), reducedMotion (val), u29 (val), ReactOtter (upval), u45 (upval)
            local v1 = if not u24 then 0 else 1

            if reducedMotion then
                u29((ReactOtter.instant(v1)))
                return
            end

            u29((ReactOtter.spring(v1, u45)))
        end,
        v6
    )

    local entryDelay = a1.entryDelay
    local v7, u48 = ReactOtter.useAnimatedBinding(if entryDelay ~= nil then 0 else 1)
    local v8 = {entryDelay, reducedMotion}

    React.useEffect(
        function()
            -- Line: 80
            -- upvalues: entryDelay (val), reducedMotion (val), u48 (val), ReactOtter (upval), u44 (upval)
            if entryDelay ~= nil and not reducedMotion then
                local u5 = task.delay(
                    entryDelay,
                    function() -- Line: 85; upvalues: u48 (upval), ReactOtter (upval), u44 (upval)
                        u48((ReactOtter.spring(1, u44)))
                    end
                )
                return function() -- Line: 88; upvalues: u5 (val)
                    task.cancel(u5)
                end
            end

            u48((ReactOtter.instant(1)))

            return nil
        end,
        v8
    )

    local v9 = React.joinBindings({entry = v7, hover = v5})
    local v10 = v9:map(function(a1) -- Line: 94; types: a1: table
        return UDim2.new(0.5, 0, 0.5, (1 - a1.entry) * 12 - a1.hover * 8)
    end)
    v8 = v9:map(function(a1) -- Line: 97; types: a1: table
        return a1.entry * (a1.hover * 0.1 + 1)
    end)
    local onActivated = a1.onActivated
    local v11 = {onActivated}
    local v12 = React.useCallback(
        function(a1) -- Line: 102; upvalues: onActivated (val); types: a1: userdata
            onActivated(a1.AbsolutePosition + a1.AbsoluteSize / 2)
        end,
        v11
    )
    local createElement = React.createElement
    local v13 = {}
    local v14 = {["size-1000-1000 radius-circle"] = true}
    local v15 = if not u39 then "bg-surface-300" else "bg-shift-300"
    v14[v15] = a1.isActive == true
    v13.tag = v14
    v13.onActivated = v12
    v13.onStateChanged = v4
    v13.cursor = v2
    v13.LayoutOrder = a1.layoutOrder
    v13.ref = a1.buttonRef
    v13.testId = a1.testId
    v14 = {}
    local createElement_2 = React.createElement
    local v16 = {
        tag = "auto-xy",
        ZIndex = 2,
        Position = v10,
        AnchorPoint = u43,
        scale = v8,
        testId = if not a1.testId then nil else ("%*--glyph"):format(a1.testId),
    }
    local v17 = {}
    local createElement_3 = React.createElement
    local v18 = {reactionType = a1.reactionType}
    local reactionSize = a1.reactionSize or ReactionSize.Small
    v18.size = reactionSize
    v18.testId = if not a1.testId then nil else ("%*--reaction"):format(a1.testId)
    v17.Reaction = createElement_3(Reaction, v18)
    v14.Glyph = createElement_2(View, v16, v17)

    return createElement(View, v13, v14)
end)