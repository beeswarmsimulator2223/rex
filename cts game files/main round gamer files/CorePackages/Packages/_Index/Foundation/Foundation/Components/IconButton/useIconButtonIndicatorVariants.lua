-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.IconButton.useIconButtonIndicatorVariants
-- Decompile time: 7.64 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local IconButtonIndicatorType = require(Foundation.Enums.IconButtonIndicatorType)
local InputSize = require(Foundation.Enums.InputSize)
local StatusIndicatorSize = require(Foundation.Enums.StatusIndicatorSize)
local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

require(Foundation.Providers.Style.Tokens)

local function u31(a1)
    -- Line: 47
    -- upvalues: InputSize (val), IconButtonIndicatorType (val), StatusIndicatorSize (val)
    local function buildOffset(a1_2) -- Line: 48; upvalues: a1 (val); types: a1_2: number
        return {offset = a1_2 * a1.Config.UI.Scale}
    end

    local function buildOffsets(a1_2, a2, a3, a4)
        -- Line: 53
        -- upvalues: InputSize (upval), a1 (val)
        -- types: a1_2: number, a2: number, a3: number, a4: number
        local v1 = {}
        v1[InputSize.XSmall] = {offset = a1_2 * a1.Config.UI.Scale}
        v1[InputSize.Small] = {offset = a2 * a1.Config.UI.Scale}
        v1[InputSize.Medium] = {offset = a3 * a1.Config.UI.Scale}
        v1[InputSize.Large] = {offset = a4 * a1.Config.UI.Scale}

        return v1
    end

    local function buildCountOffsets(a1_2, a2)
        -- Line: 62
        -- upvalues: InputSize (upval), a1 (val)
        -- types: a1_2: number, a2: number
        local v1 = {}
        v1[InputSize.Medium] = {offset = a1_2 * a1.Config.UI.Scale}
        v1[InputSize.Large] = {offset = a2 * a1.Config.UI.Scale}

        return v1
    end

    local function buildDots(a1, a2)
        -- Line: 69
        -- upvalues: IconButtonIndicatorType (upval)
        -- types: a1: table, a2: table
        return {
            [IconButtonIndicatorType.Activity] = a1,
            [IconButtonIndicatorType.Status] = a2,
        }
    end

    local v1 = {
        [IconButtonIndicatorType.Activity] = {verticalDirection = -1},
        [IconButtonIndicatorType.Status] = {verticalDirection = 1},
    }
    local v2 = {size = StatusIndicatorSize.Small}
    local v3 = {size = StatusIndicatorSize.XXSmall}
    local v4 = {}
    local Activity = IconButtonIndicatorType.Activity
    local v5 = {}
    v5[InputSize.XSmall] = {size = StatusIndicatorSize.XSmall}
    v5[InputSize.Small] = v2
    v5[InputSize.Medium] = v2
    v5[InputSize.Large] = v2
    v4[Activity] = v5
    local Status = IconButtonIndicatorType.Status
    v5 = {
        [InputSize.XSmall] = v3,
        [InputSize.Small] = v3,
        [InputSize.Medium] = v3,
    }
    v5[InputSize.Large] = {size = StatusIndicatorSize.XSmall}
    v4[Status] = v5
    local v6 = {}
    v5 = {}
    local v7 = buildOffsets(7, 9, 10, 11)
    local v8 = buildOffsets(6, 8, 10, 11)
    v5.dots = {[IconButtonIndicatorType.Activity] = v7, [IconButtonIndicatorType.Status] = v8}
    local v9 = {}
    v9[InputSize.Medium] = {offset = 12 * a1.Config.UI.Scale}
    v9[InputSize.Large] = {offset = 16 * a1.Config.UI.Scale}
    v5.count = v9
    v6.offsets = v5
    v5 = {}
    v9 = {}
    v9[InputSize.Medium] = {offset = 12 * a1.Config.UI.Scale}
    v9[InputSize.Large] = {offset = 12 * a1.Config.UI.Scale}
    v5.count = v9
    v6.overMediaOffsets = v5
    v5 = {}
    v9 = {}
    v8 = buildOffsets(10, 13, 17, 21)
    local v10 = buildOffsets(10, 14, 18, 21)
    v9.dots = {[IconButtonIndicatorType.Activity] = v8, [IconButtonIndicatorType.Status] = v10}
    v7 = {}
    v7[InputSize.Medium] = {offset = 16 * a1.Config.UI.Scale}
    v7[InputSize.Large] = {offset = 20 * a1.Config.UI.Scale}
    v9.count = v7
    v5.offsets = v9
    v9 = {}
    v8 = buildOffsets(6, 8, 11, 14)
    v10 = buildOffsets(7, 10, 13, 15)
    v9.dots = {[IconButtonIndicatorType.Activity] = v8, [IconButtonIndicatorType.Status] = v10}
    v5.overMediaOffsets = v9
    v9 = {}
    v7 = {}
    v10 = buildOffsets(9, 12, 15, 17)
    local v11 = buildOffsets(8, 11, 14, 16)
    v7.dots = {[IconButtonIndicatorType.Activity] = v10, [IconButtonIndicatorType.Status] = v11}
    v8 = {}
    v8[InputSize.Medium] = {offset = 15 * a1.Config.UI.Scale}
    v8[InputSize.Large] = {offset = 18 * a1.Config.UI.Scale}
    v7.count = v8
    v9.offsets = v7
    v9.overMediaOffsets = {}

    return {
        types = v1,
        sizes = v4,
        utility = v6,
        rounded = v5,
        circular = v9,
    }
end

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 133
    -- upvalues: VariantsContext (val), u31 (val), Dash (val)
    -- types: a3: boolean, a4: boolean, a6: boolean, a7: boolean
    local v1
    local v2 = VariantsContext.useVariants("IconButtonIndicator", u31, a1)
    local utility = if a3 then if not a4 then v2.rounded else v2.circular else v2.utility

    local function getOffset(a1) -- Line: 148; upvalues: a6 (val), a5 (val), a2 (val); types: a1: table
        local count = if not a6 then
            if not a1.dots then nil else a1.dots[a5]
        else
            a1.count

        if count then
            return count[a2]
        end

        return {}
    end

    local join = Dash.join
    local v3 = v2.types[a5]
    local v4 = v2.sizes[a5][a2]
    local offsets = utility.offsets
    local count = if not a6 then
        if not offsets.dots then nil else offsets.dots[a5]
    else
        offsets.count
    local v5 = if not count then {} else count[a2]

    if not a7 then
        v1 = {}
    else
        local overMediaOffsets = utility.overMediaOffsets
        local count_2 = if not a6 then
            if not overMediaOffsets.dots then nil else overMediaOffsets.dots[a5]
        else
            overMediaOffsets.count
        v1 = if not count_2 then {} else count_2[a2]
    end

    return join(v3, v4, v5, v1)
end