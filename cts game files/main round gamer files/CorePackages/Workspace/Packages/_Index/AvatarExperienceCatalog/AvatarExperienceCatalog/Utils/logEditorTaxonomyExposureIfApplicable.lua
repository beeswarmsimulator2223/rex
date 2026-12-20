-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Utils.logEditorTaxonomyExposureIfApplicable
-- Decompile time: 3.18 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXCatalogCategoriesSDUI = AvatarExperienceFlags.FFlagAXCatalogCategoriesSDUI
local FFlagAXMigrateAllTabToSduiDev = AvatarExperienceFlags.FFlagAXMigrateAllTabToSduiDev
local FFlagAXSortsBodyTabRecExposureLogging = AvatarExperienceFlags.FFlagAXSortsBodyTabRecExposureLogging
local FFlagAXEnableTaxonomyM20ExposureLoggingClothing = AvatarExperienceFlags.FFlagAXEnableTaxonomyM20ExposureLoggingClothing
local FFlagAXEnableTaxonomyM21ExposureLoggingClothing = AvatarExperienceFlags.FFlagAXEnableTaxonomyM21ExposureLoggingClothing
local FStringAXSortsBodyTabRecLayerName = AvatarExperienceFlags.FStringAXSortsBodyTabRecLayerName
local FStringAXTaxonomyM20ExperimentLayerName = AvatarExperienceFlags.FStringAXTaxonomyM20ExperimentLayerName
local FStringAXTaxonomyM21ExperimentLayerName = AvatarExperienceFlags.FStringAXTaxonomyM21ExperimentLayerName
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local CatalogCategories = (require(Parent.AvatarExperienceModel)).Enums.CatalogCategories
local CatalogSDUICategoryIds = AvatarExperienceCommon.Enums.CatalogSDUICategoryIds
local CatalogCategoryKeys = AvatarExperienceCommon.Enums.CatalogCategoryKeys

return function(a1)
    -- Line: 24
    -- upvalues: FFlagAXEnableTaxonomyM20ExposureLoggingClothing (val)
    -- upvalues: FFlagAXEnableTaxonomyM21ExposureLoggingClothing (val), FFlagAXMigrateAllTabToSduiDev (val)
    -- upvalues: CatalogCategoryKeys (val), FFlagAXCatalogCategoriesSDUI (val), CatalogSDUICategoryIds (val)
    -- upvalues: CatalogCategories (val), IXPServiceWrapper (val), FStringAXTaxonomyM20ExperimentLayerName (val)
    -- upvalues: FStringAXTaxonomyM21ExperimentLayerName (val), FFlagAXSortsBodyTabRecExposureLogging (val)
    -- upvalues: FStringAXSortsBodyTabRecLayerName (val)
    -- types: a1: string?
    if FFlagAXEnableTaxonomyM20ExposureLoggingClothing then
        if a1
            == (if not FFlagAXMigrateAllTabToSduiDev then
                if not FFlagAXCatalogCategoriesSDUI then
                    CatalogCategories.Clothing:rawValue()
                else
                    CatalogSDUICategoryIds.Clothing:rawValue()
            else
                CatalogCategoryKeys.Clothing) then
            if FFlagAXEnableTaxonomyM20ExposureLoggingClothing then
                IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringAXTaxonomyM20ExperimentLayerName)
            end

            if FFlagAXEnableTaxonomyM21ExposureLoggingClothing then
                IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringAXTaxonomyM21ExperimentLayerName)
            end
        end
    elseif FFlagAXEnableTaxonomyM21ExposureLoggingClothing
        and a1
            == (if not FFlagAXMigrateAllTabToSduiDev then
                if not FFlagAXCatalogCategoriesSDUI then
                    CatalogCategories.Clothing:rawValue()
                else
                    CatalogSDUICategoryIds.Clothing:rawValue()
            else
                CatalogCategoryKeys.Clothing) then
        if FFlagAXEnableTaxonomyM20ExposureLoggingClothing then
            IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringAXTaxonomyM20ExperimentLayerName)
        end

        if FFlagAXEnableTaxonomyM21ExposureLoggingClothing then
            IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringAXTaxonomyM21ExperimentLayerName)
        end
    end

    if FFlagAXSortsBodyTabRecExposureLogging
        and a1
            == (if not FFlagAXMigrateAllTabToSduiDev then
                if not FFlagAXCatalogCategoriesSDUI then
                    CatalogCategories.Body:rawValue()
                else
                    CatalogSDUICategoryIds.Body:rawValue()
            else
                CatalogCategoryKeys.Body) then
        IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringAXSortsBodyTabRecLayerName)
    end
end