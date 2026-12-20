-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.CatalogOffersBanner.CatalogOffersBanner
-- Decompile time: 0.98 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)

require(Parent.Foundation)

local CatalogOffersBannerView = require(script.Parent.CatalogOffersBannerView)
local useCatalogOffersBannerViewModel = require(script.Parent.useCatalogOffersBannerViewModel)

return function(a1)
    -- Line: 17
    -- upvalues: useCatalogOffersBannerViewModel (val), React (val), CatalogOffersBannerView (val)
    -- types: a1: table
    local v1 = useCatalogOffersBannerViewModel({
        Size = a1.Size,
        Position = a1.Position,
        onBannerVisibleChanged = a1.onOffersBannerVisibleChanged,
    })

    if v1.status == "hidden" then
        return nil
    end

    if v1.modals then
        return React.createElement(
            React.Fragment,
            nil,
            {
                Banner = React.createElement(CatalogOffersBannerView, v1.viewProps),
                Modals = v1.modals,
            }
        )
    end

    return React.createElement(CatalogOffersBannerView, v1.viewProps)
end