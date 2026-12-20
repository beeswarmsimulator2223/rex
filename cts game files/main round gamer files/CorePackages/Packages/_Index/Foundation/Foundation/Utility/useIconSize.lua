-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.useIconSize
-- Decompile time: 3.75 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Components.Types)

local IconSize = require(Foundation.Enums.IconSize)
local Flags = require(Foundation.Utility.Flags)
local devAssert = require(Foundation.Utility.devAssert)
local useTokens = require(Foundation.Providers.Style.useTokens)

local function isNumber(a1) -- Line: 13
    local v1 = true

    if typeof(a1) ~= "number" then
        v1 = false

        if typeof(a1) == "table" then
            v1 = typeof((a1:getValue())) == "number"
        end
    end

    return v1
end

return function(a1, a2, a3)
    -- Line: 17
    -- upvalues: useTokens (val), IconSize (val), Flags (val), devAssert (val)
    -- types: a2: boolean, a3: boolean?
    local v1, v2
    local v3 = useTokens()

    if not a2 then
        v1 = {}
        v1[IconSize.XSmall] = v3.Size.Size_200
        v1[IconSize.Small] = v3.Size.Size_400
        v1[IconSize.Medium] = v3.Size.Size_900
        v1[IconSize.Large] = v3.Size.Size_1200
        v1[IconSize.XLarge] = v3.Size.Size_2400
        v1[IconSize.XXLarge] = 24 * v3.Size.Size_200
    else
        v1 = {}
        local XSmall = IconSize.XSmall
        local Size_400 = if not a3 then v3.Size.Size_300 else v3.Size.Size_400
        v1[XSmall] = Size_400
        local Small = IconSize.Small
        local Size_500 = if not a3 then v3.Size.Size_400 else v3.Size.Size_500
        v1[Small] = Size_500
        local Medium = IconSize.Medium
        local Size_600 = if not a3 then v3.Size.Size_500 else v3.Size.Size_600
        v1[Medium] = Size_600
        local Large = IconSize.Large
        local Size_700 = if not a3 then v3.Size.Size_600 else v3.Size.Size_700
        v1[Large] = Size_700
        local XLarge = IconSize.XLarge
        local Size_800 = if not a3 then v3.Size.Size_700 else v3.Size.Size_800
        v1[XLarge] = Size_800
        local XXLarge = IconSize.XXLarge
        local Size_900 = if not a3 then v3.Size.Size_800 else v3.Size.Size_900
        v1[XXLarge] = Size_900
    end

    local v4 = nil

    if not a2 then
        v2 = true

        if typeof(a1) ~= "number" then
            v2 = false

            if typeof(a1) == "table" then
                v2 = typeof((a1:getValue())) == "number"
            end
        end

        if not v2 then
            v4 = v1[a1]
        end
    else
        v2 = true

        if typeof(a1) ~= "number" then
            v2 = false

            if typeof(a1) == "table" then
                v2 = typeof((a1:getValue())) == "number"
            end
        end

        if not v2 then
            v2 = true

            if typeof(a1) ~= "number" then
                v2 = false

                if typeof(a1) == "table" then
                    v2 = typeof((a1:getValue())) == "number"
                end
            end

            if not v2 then
                v4 = v1[a1]
            end
        else
            v4 = a1
        end
    end

    if v4 == nil then
        if not Flags.FoundationDevOnlyPropAsserts then
            error("Invalid icon size: " .. tostring(a1))
        else
            devAssert(false, "Invalid icon size: " .. tostring(a1))

            v4 = v1[IconSize.Medium]
        end
    end

    if typeof(v4) == "table" then
        return (v4:map(function(a1) -- Line: 59
            return UDim2.fromOffset(a1, a1)
        end))
    end

    return (UDim2.fromOffset(v4, v4))
end