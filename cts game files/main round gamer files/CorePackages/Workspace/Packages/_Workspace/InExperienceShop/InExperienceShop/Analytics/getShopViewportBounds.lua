-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Analytics.getShopViewportBounds
-- Decompile time: 2.61 ms

local GuiService = game:GetService("GuiService")

local function getShopViewportBounds(a1) -- Line: 8; upvalues: GuiService (val); types: a1: userdata
    local GuiInset_2
    local TopbarInset = GuiService.TopbarInset
    _, GuiInset_2 = GuiService:GetGuiInset()

    return {
        min = Vector2.new(0, TopbarInset.Max.Y),
        max = Vector2.new(a1.X, a1.Y - GuiInset_2.Y),
    }
end

local function getScrollClipBounds(a1) -- Line: 25; types: a1: userdata
    local AbsolutePosition
    local Parent = a1

    while Parent do
        if Parent:IsA("ScrollingFrame") then
            AbsolutePosition = Parent.AbsolutePosition
            return {min = AbsolutePosition, max = AbsolutePosition + Parent.AbsoluteSize}
        end

        Parent = Parent.Parent
    end

    return nil
end

return {
    getShopViewportBounds = getShopViewportBounds,
    getShopImpressionsViewportBounds = function(a1, a2)
        -- Line: 44
        -- upvalues: getShopViewportBounds (val), getScrollClipBounds (val)
        -- types: a1: userdata, a2: userdata?
        local v1 = getShopViewportBounds(a1)

        if a2 == nil then
            return v1
        end

        local v2 = getScrollClipBounds(a2)

        if v2 == nil then
            return v1
        end

        return {min = v1.min:Max(v2.min), max = v1.max:Min(v2.max)}
    end,
    intersectViewPortBounds = function(a1, a2) -- Line: 18; types: a1: table, a2: table
        return {min = a1.min:Max(a2.min), max = a1.max:Min(a2.max)}
    end,
    getScrollClipBounds = getScrollClipBounds,
}