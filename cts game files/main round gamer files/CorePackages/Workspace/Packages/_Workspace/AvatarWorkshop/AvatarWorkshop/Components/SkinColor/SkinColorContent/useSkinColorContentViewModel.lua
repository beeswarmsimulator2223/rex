-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.SkinColor.SkinColorContent.useSkinColorContentViewModel
-- Decompile time: 12.92 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SignalsReact = require(Parent.SignalsReact)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local getUiStateStore = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local SkinColorSwatches = require(AvatarWorkshop.Constants.SkinColorSwatches)
local SkinColorSliderUtils = require(AvatarWorkshop.Components.SkinColor.SkinColorSliderUtils)
local BodyPartColors = require(AvatarWorkshop.Utils.BodyPartColors)

require(script.Parent.SkinColorContentTypes)

local useTokens = Foundation.Hooks.useTokens
local useSignalState = SignalsReact.useSignalState
local u47 = SkinColorSliderUtils.getDefaultRangeStructs()
local u50, u51 = SkinColorSliderUtils.getFallbackSkinColorSelection(u47)

local function findSelection(a1)
    -- Line: 52
    -- upvalues: u50 (val), u51 (val), SkinColorSliderUtils (val), u47 (val)
    -- types: a1: userdata?
    if a1 == nil then
        return {rangeId = u50, sliderValue = u51}
    end

    local v1, v2 = SkinColorSliderUtils.findRangeAndSliderValueForColor3(a1, u47)

    return {rangeId = v1, sliderValue = v2}
end

return function(a1)
    -- Line: 60
    -- upvalues: useTokens (val), useSignalState (val), getAvatarStateStore (val), getUiStateStore (val)
    -- upvalues: BodyPartColors (val), React (val), findSelection (val), SkinColorSliderUtils (val), u47 (val)
    -- upvalues: SkinColorSwatches (val)
    local v1 = useTokens()
    local bodyParts = a1.bodyParts
    local u6 = useSignalState(getAvatarStateStore)
    local v2 = useSignalState(u6.getHumanoidDescription)
    local v3 = useSignalState(getUiStateStore)
    local v4 = useSignalState(v3.getLastMeasuredGridWidth)
    local u21 = if not v2 then nil else BodyPartColors.getColor(v2, bodyParts[1])
    local u26 = if not u21 then nil else u21:ToHex()
    local v5, u32 = React.useState(function() -- Line: 76; upvalues: findSelection (upval), u21 (val)
        return (findSelection(u21))
    end)
    local u37 = React.useRef(u26)
    local u41 = React.useRef(u21)
    u41.current = u21
    local v6 = {u26}

    React.useEffect(
        function() -- Line: 87; upvalues: u26 (val), u37 (val), u32 (val), findSelection (upval), u41 (val)
            if u26 ~= u37.current then
                u37.current = u26
                u32((findSelection(u41.current)))
            end
        end,
        v6
    )

    local rangeId = v5.rangeId
    local v7 = {u6, bodyParts}
    local u59 = React.useCallback(
        function(a1, a2)
            -- Line: 96
            -- upvalues: SkinColorSliderUtils (upval), u47 (upval), u37 (val), u6 (val), bodyParts (val)
            -- types: a1: string?, a2: number
            local v1

            if (if not a1 then nil else SkinColorSliderUtils.getRangeById(a1, u47)) == nil then
                return
            end

            local v2 = SkinColorSliderUtils.getColorAtValueInRange(v1, a2)
            u37.current = v2:ToHex()

            u6.setBodyPartColors(bodyParts, v2)
        end,
        v7
    )
    local v8 = {rangeId}
    v6 = React.useMemo(
        function() -- Line: 106; upvalues: rangeId (val), SkinColorSliderUtils (upval), u47 (upval)
            if rangeId == nil then
                return nil
            end

            local v1 = SkinColorSliderUtils.getRangeById(rangeId, u47)

            if v1 == nil then
                return nil
            end

            return SkinColorSliderUtils.rangeToColorSequence(v1)
        end,
        v8
    )
    local v9 = {rangeId, u59}
    v7 = React.useMemo(
        function()
            -- Line: 117
            -- upvalues: SkinColorSwatches (upval), SkinColorSliderUtils (upval), u47 (upval), rangeId (val), u32 (val)
            -- upvalues: u59 (val)
            local v1
            local v2 = table.create(#SkinColorSwatches)
            local v3 = nil
            local v4 = nil

            for i, j in SkinColorSwatches, v3, v4 do
                v1 = SkinColorSliderUtils.getSwatchDisplayColorForRangeId(j.rangeId, u47)

                if v1 ~= nil then
                    table.insert(
                        v2,
                        {
                            id = j.id,
                            color = v1,
                            isSelected = rangeId == j.rangeId,
                            onActivated = function() -- Line: 128; upvalues: u32 (upval), j (val), u59 (upval)
                                u32({sliderValue = 0.5, rangeId = j.rangeId})
                                u59(j.rangeId, 0.5)
                            end,
                        }
                    )
                end
            end

            return v2
        end,
        v9
    )
    local v10 = {rangeId}
    local v11 = {rangeId, u59}

    return {
        fallbackNumColumns = 6,
        minColumns = 3,
        swatchItems = v7,
        minItemWidth = v1.Size.Size_1600,
        lastMeasuredGridWidth = v4,
        onGridWidthChanged = v3.setLastMeasuredGridWidth,
        columnGap = v1.Gap.Medium,
        rowGap = v1.Gap.Medium,
        sliderValue = v5.sliderValue,
        colorSequence = v6,
        onSliderValueChanged = React.useCallback(
            function(a1) -- Line: 141; upvalues: u32 (val), rangeId (val); types: a1: number
                u32({rangeId = rangeId, sliderValue = a1})
            end,
            v10
        ),
        onSliderDragEnded = React.useCallback(
            function(a1) -- Line: 145; upvalues: u59 (val), rangeId (val); types: a1: number
                u59(rangeId, a1)
            end,
            v11
        ),
    }
end