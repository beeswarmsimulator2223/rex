-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions.Hooks.useReactionDragSelect
-- Decompile time: 3.87 ms

local Reactions = script:FindFirstAncestor("Reactions")
local Parent = Reactions.Parent
local React = require(Parent.React)

require(Reactions.Enums.ReactionType)

local playReactionHoverHaptic = require(Reactions.Utils.playReactionHoverHaptic)
local toGuiSpace = require(Reactions.Utils.toGuiSpace)

local function containsPoint(a1, a2) -- Line: 29; types: a1: userdata, a2: userdata
    local AbsolutePosition = a1.AbsolutePosition
    local v1 = AbsolutePosition + a1.AbsoluteSize
    local v2 = false

    if AbsolutePosition.X <= a2.X then
        v2 = false

        if a2.X <= v1.X then
            v2 = false

            if AbsolutePosition.Y <= a2.Y then
                v2 = a2.Y <= v1.Y
            end
        end
    end

    return v2
end

local function findReactionAt(a1, a2) -- Line: 35; upvalues: toGuiSpace (val); types: a1: table, a2: userdata
    local AbsolutePosition, v1, v2, v3
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        v3 = toGuiSpace(a2, j)
        AbsolutePosition = j.AbsolutePosition
        v1 = AbsolutePosition + j.AbsoluteSize
        v2 = false

        if AbsolutePosition.X <= v3.X then
            v2 = false

            if v3.X <= v1.X then
                v2 = false

                if AbsolutePosition.Y <= v3.Y then
                    v2 = v3.Y <= v1.Y
                end
            end
        end

        if v2 then
            return i, j
        end
    end

    return nil, nil
end

return function(a1)
    -- Line: 44
    -- upvalues: React (val), playReactionHoverHaptic (val), findReactionAt (val)
    -- types: a1: function
    local u4 = React.useRef(a1)
    u4.current = a1
    local u8 = React.useRef({})
    local u12 = React.useRef({})
    local v1, u17 = React.useState(nil)
    local u21 = React.useRef(nil)
    local u26 = React.useCallback(
        function(a1) -- Line: 56; upvalues: u21 (val), u17 (val), playReactionHoverHaptic (upval)
            if u21.current == a1 then
                return
            end

            u21.current = a1
            u17(a1)

            if a1 ~= nil then
                playReactionHoverHaptic()
            end
        end,
        {}
    )
    local v2 = React.useCallback(
        function(a1) -- Line: 67; upvalues: u12 (val), u8 (val)
            local current = u12.current
            local v1 = current[a1]

            if v1 == nil then
                current[a1] = function(a1_2) -- Line: 71; upvalues: u8 (upval), a1 (val); types: a1_2: userdata?
                    u8.current[a1] = a1_2
                end
            end

            return v1
        end,
        {}
    )
    local v3 = {u26}
    local v4 = {u26}

    return {
        hoveredReaction = v1,
        getButtonRef = v2,
        onDragMoved = React.useCallback(
            function(a1) -- Line: 79; upvalues: findReactionAt (upval), u8 (val), u26 (val); types: a1: userdata
                u26((findReactionAt(u8.current, a1)))
            end,
            v3
        ),
        onDragEnded = React.useCallback(
            function(a1)
                -- Line: 84
                -- upvalues: u26 (val), findReactionAt (upval), u8 (val), u4 (val)
                -- types: a1: userdata?
                u26(nil)

                if a1 == nil then
                    return
                end

                local v1, v2 = findReactionAt(u8.current, a1)

                if v1 ~= nil and v2 ~= nil then
                    u4.current(v1, v2.AbsolutePosition + v2.AbsoluteSize / 2)
                end
            end,
            v4
        ),
    }
end