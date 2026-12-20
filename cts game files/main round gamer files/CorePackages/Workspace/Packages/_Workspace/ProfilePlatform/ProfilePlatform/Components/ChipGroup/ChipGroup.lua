-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ChipGroup.ChipGroup
-- Decompile time: 18.65 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(ProfilePlatform.Common.Types)

local Chip = Foundation.Chip
local View = Foundation.View
local u23 = UDim2.new(1, 0, 0, 32)

function ChipGroup(a1) -- Line: 24; upvalues: React (val), Chip (val), u23 (val), View (val); types: a1: table
    local v1 = React.useRef(nil)
    local v2 = React.useRef(nil)
    local u12, u13 = React.useState(0)
    local u17, u18 = React.useState(0)
    local v3, u23_2 = React.useState(false)
    local useEffect = React.useEffect
    local v4 = {u12, u17, a1.scrollingEnabledOverride}

    useEffect(
        function() -- Line: 31; upvalues: a1 (val), u23_2 (val), u12 (val), u17 (val)
            if a1.scrollingEnabledOverride ~= nil then
                u23_2(a1.scrollingEnabledOverride)
                return
            end

            u23_2(u17 < u12)
        end,
        v4
    )

    local useMemo = React.useMemo
    v4 = {a1.chips}
    local v5 = useMemo(
        function() -- Line: 39; upvalues: a1 (val), React (upval), Chip (upval)
            local text, v1
            local v2 = {}

            for i, v in ipairs(a1.chips) do
                text = v.text

                if v.count then
                    text = ("%* %*"):format(v.count, v.text)
                end

                v1 = {
                    isChecked = false,
                    text = text,
                    onActivated = v.onActivated,
                    isDisabled = v.isDisabled or false,
                    LayoutOrder = v.layoutOrder or i,
                    size = v.size or "Medium",
                    leading = v.leading,
                    trailing = v.trailing,
                    testId = v.testId,
                }
                v2[i] = (React.createElement(Chip, v1))
            end

            return v2
        end,
        v4
    )
    local v6 = React.useCallback(
        function(a1) -- Line: 65; upvalues: u18 (val); types: a1: userdata
            u18(a1.AbsoluteSize.X)
        end,
        {}
    )
    v4 = React.useCallback(
        function(a1) -- Line: 69; upvalues: u13 (val); types: a1: userdata
            u13(a1.AbsoluteSize.X)
        end,
        {}
    )

    if #a1.chips == 0 then
        return nil
    end

    local createElement = React.createElement
    local v7 = {BackgroundTransparency = 1, LayoutOrder = a1.layoutOrder}
    local size = a1.size or u23
    v7.Size = size
    local v8 = {}
    local createElement_2 = React.createElement
    local v9 = {ref = v1, AutomaticCanvasSize = Enum.AutomaticSize.X, BackgroundTransparency = 1}
    local size_2 = a1.size or u23
    v9.CanvasSize = size_2
    v9.ClipsDescendants = false
    v9.ElasticBehavior = Enum.ElasticBehavior.Always
    v9.ScrollBarThickness = 0
    v9.ScrollingDirection = Enum.ScrollingDirection.X
    v9.ScrollingEnabled = v3
    v9.Selectable = false
    local size_3 = a1.size or u23
    v9.Size = size_3
    v9.ZIndex = 1
    v9[React.Change.AbsoluteSize] = v6
    v8.DynamicScrollingFrame = createElement_2(
        "ScrollingFrame",
        v9,
        {
            ChipRow = React.createElement(
                View,
                {
                    tag = "row gap-small auto-y size-full-0",
                    ref = v2,
                    AutomaticSize = Enum.AutomaticSize.X,
                    onAbsoluteSizeChanged = v4,
                },
                table.unpack(v5)
            ),
        }
    )

    return createElement("Frame", v7, v8)
end

return ChipGroup