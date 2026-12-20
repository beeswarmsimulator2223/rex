-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Hooks.useSlotItemCardBreakpoints
-- Decompile time: 3.41 ms

local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local Foundation = require(Parent.Foundation)
local Responsive = require(Parent.Responsive)
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXMigrateBuilderIcons = AvatarExperienceFlags.FFlagAXMigrateBuilderIcons
local FFlagAXInventorySearchRestoreSelection = AvatarExperienceFlags.FFlagAXInventorySearchRestoreSelection

local function getItemWidth(a1, a2, a3) -- Line: 24; types: a1: number, a2: number, a3: number
    return (math.floor((a1 - (a2 - 1) * a3) / a2))
end

local function getItemCardWidthParameters(a1, a2, a3)
    -- Line: 30
    -- upvalues: Responsive (val)
    -- types: a1: number, a2: string, a3: string
    if a2 ~= Responsive.BreakpointConfig.Enum.Medium
        and a3 ~= Responsive.BreakpointConfig.Enum.Portrait then
        return nil
    end

    return {visibleItemCount = 6, itemGap = a1}
end

return function(a1)
    -- Line: 51
    -- upvalues: useTokens (val), Responsive (val), IconSize (val), FFlagAXMigrateBuilderIcons (val)
    -- upvalues: FFlagAXInventorySearchRestoreSelection (val)
    -- types: a1: userdata?
    local v1, v2
    local v3 = useTokens()
    local v4 = Responsive.useResponsive()
    local v5 = Responsive.useOrientation()
    local Small = v3.Gap.Small
    local Size_1600 = v3.Size.Size_1600
    local Size_2100 = v3.Size.Size_2100
    local Medium = v3.Padding.Medium
    local Size_1000 = v3.Size.Size_1000
    local CaptionSmall = if not (v5 == Responsive.BreakpointConfig.Enum.Portrait) then
        v3.Typography.CaptionMedium
    else
        v3.Typography.CaptionSmall
    local v6 = CaptionSmall.FontSize + v3.Gap.Small
    local v7 = (if v5 ~= Responsive.BreakpointConfig.Enum.Portrait then
        Size_2100
    else
        Size_1600)
        + v6
        + Medium * 2
    local v8 = v7 + Size_1000
    local v9 = {
        text = {Size = UDim2.fromScale(1, 0), fontStyle = v3.Typography.CaptionMedium},
    }
    local v10 = {
        iconFrameStyles = if not v2 then
            {
                Size = UDim2.fromOffset(if not FFlagAXMigrateBuilderIcons then v3.Size.Size_800 else v3.Size.Size_600, if not FFlagAXMigrateBuilderIcons then v3.Size.Size_800 else v3.Size.Size_600),
                iconSize = IconSize.Small,
            }
        else
            {
                Size = UDim2.fromOffset(v3.Size.Size_500, v3.Size.Size_500),
                iconSize = IconSize.XSmall,
            },
    }
    local v11 = {
        buttonPadding = v3.Padding.Medium,
        contentPadding = UDim.new(0, v3.Padding.Medium),
    }

    if a1 ~= nil then
        local X = a1.X
        local v12 = if v4 == Responsive.BreakpointConfig.Enum.Medium then
            {visibleItemCount = 6, itemGap = Small}
        else
            if v5 ~= Responsive.BreakpointConfig.Enum.Portrait then
                nil
            else
                {visibleItemCount = 6, itemGap = Small}

        if v12 then
            local visibleItemCount = v12.visibleItemCount
            local itemGap = v12.itemGap
            v1 = math.min(math.max(math.floor((X - (visibleItemCount - 1) * itemGap) / visibleItemCount), Size_1600), Size_2100)

            if Size_1600 <= v1 and v1 < Size_2100 then
                v10.iconFrameStyles = if not v2 then
                    {
                        Size = UDim2.fromOffset(if not FFlagAXMigrateBuilderIcons then v3.Size.Size_800 else v3.Size.Size_600, if not FFlagAXMigrateBuilderIcons then v3.Size.Size_800 else v3.Size.Size_600),
                        iconSize = IconSize.Small,
                    }
                else
                    {
                        Size = UDim2.fromOffset(v3.Size.Size_500, v3.Size.Size_500),
                        iconSize = IconSize.XSmall,
                    }
                v11 = {
                    buttonPadding = v3.Padding.Small,
                    contentPadding = UDim.new(0, v3.Padding.Small),
                }
                v9.text.Size = UDim2.fromScale(0.8, 0)
                v9.text.fontStyle = v3.Typography.CaptionSmall
            end

            v7 = v1 + v6 + Medium * 2
            v8 = v7 + Size_1000
        end
    end

    return {
        navHeight = Size_1000,
        itemCardSize = UDim2.fromOffset(v1, v1),
        clearAllButtonStyles = v9,
        navigationFrameHeight = v8,
        slotItemCardThumbnailStyles = v10,
        scrollingFramePadding = v11,
        enableSnapToSelectedSlot = if not FFlagAXInventorySearchRestoreSelection then
            v5 == Responsive.BreakpointConfig.Enum.Landscape
        else
            true,
        slotCardTotalHeight = v7,
    }
end