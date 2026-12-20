-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.CatalogSduiCategoryMenuEntryPoint
-- Decompile time: 1.85 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)

require(Parent.Foundation)

local SduiLoadTimer = require(Parent.SduiSharedUtilities).SduiLoadTimer
local Constants = require(script.Parent.Constants)
local CatalogSduiEntryPoint = require(script.Parent.CatalogSduiEntryPoint)
local MarketplaceCategoryMenuSkeleton = require(AvatarExperienceCatalog.Components.MarketplaceCategoryMenuSkeleton.MarketplaceCategoryMenuSkeleton)
local FFlagAXMarketplaceLoadingSkeleton = require(Parent.AvatarExperienceFlags).FFlagAXMarketplaceLoadingSkeleton

return function(a1)
    -- Line: 26
    -- upvalues: FFlagAXMarketplaceLoadingSkeleton (val), React (val), MarketplaceCategoryMenuSkeleton (val)
    -- upvalues: CatalogSduiEntryPoint (val), Constants (val)
    -- types: a1: table
    return React.createElement(
        CatalogSduiEntryPoint,
        {
            context = a1.context,
            identifier = Constants.CatalogCategoryMenuIdentifier,
            appPage = a1.appPage,
            loadTimer = a1.loadTimer,
            Size = a1.Size,
            Position = a1.Position,
            shouldDisplayError = a1.shouldDisplayError,
            shouldDisplayLoading = not not FFlagAXMarketplaceLoadingSkeleton,
            loadingSlot = if not FFlagAXMarketplaceLoadingSkeleton then
                nil
            else
                React.createElement(MarketplaceCategoryMenuSkeleton),
        }
    )
end