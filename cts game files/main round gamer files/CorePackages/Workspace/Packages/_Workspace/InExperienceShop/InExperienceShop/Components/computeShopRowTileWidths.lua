-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.computeShopRowTileWidths
-- Decompile time: 1.17 ms

return {
    SHOP_ITEM_MEDIA_HEIGHT_SCALE = 0.85,
    MEDIA_HEIGHT_SCALE_FALLBACK = 0.425,
    computeShopRowTileWidths = function(a1, a2, a3, a4) -- Line: 21; types: a1: number, a2: number, a3: number, a4: boolean
        if not (a1 <= 0) and not (a3 <= 0) then
            local v1 = (a1 - (a3 - 1) * a2) / a3
            return {shopWidth = v1, featuredRobuxWidth = if not a4 then nil else v1 * 2 + a2}
        end

        return {shopWidth = 0, featuredRobuxWidth = if not a4 then nil else 0}
    end,
    computeRobuxPackageMediaHeightScale = function(a1, a2) -- Line: 44; types: a1: number, a2: number
        if a1 <= 0 then
            return 0.425
        end

        local v1 = a1 * 2 + a2

        if v1 <= 0 then
            return 0.425
        end

        return a1 * 0.85 / v1
    end,
}