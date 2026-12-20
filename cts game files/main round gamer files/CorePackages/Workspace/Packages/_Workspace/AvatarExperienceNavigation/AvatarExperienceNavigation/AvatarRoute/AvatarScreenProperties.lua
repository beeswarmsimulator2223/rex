-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceNavigation.AvatarExperienceNavigation.AvatarRoute.AvatarScreenProperties
-- Decompile time: 25.72 ms

local join, v1
local AvatarExperienceNavigation = script:FindFirstAncestor("AvatarExperienceNavigation")
local Parent = AvatarExperienceNavigation.Parent
local AvatarScreen = require(AvatarExperienceNavigation.Enums.AvatarScreen)
local UnifiedLoggingSurface = require(AvatarExperienceNavigation.Enums.UnifiedLoggingSurface)
local Cryo = require(Parent.Cryo)

require(Parent.Dash)
require(Parent.UnifiedEventEnums)

local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXEditorSubcategoryFilters = AvatarExperienceFlags.FFlagAXEditorSubcategoryFilters
local FFlagAXEnableExpiredUserLookCheckout = AvatarExperienceFlags.FFlagAXEnableExpiredUserLookCheckout
local FFlagAXOutfitPageRevamp = AvatarExperienceFlags.FFlagAXOutfitPageRevamp
local FFlagAXAvatarFoldersEnabled = AvatarExperienceFlags.FFlagAXAvatarFoldersEnabled
local FFlagAXBackgroundGenerationAnalytics = AvatarExperienceFlags.FFlagAXBackgroundGenerationAnalytics
local FFlagAXPhotoboothMomentsPage = AvatarExperienceFlags.FFlagAXPhotoboothMomentsPage
local FFlagAXPhotoboothMomentsLogging = AvatarExperienceFlags.FFlagAXPhotoboothMomentsLogging
local FFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch
local FFlagAXInventorySearchUnifiedLogging = AvatarExperienceFlags.FFlagAXInventorySearchUnifiedLogging
local FFlagAXFavoritesSavedLogging = AvatarExperienceFlags.FFlagAXFavoritesSavedLogging
local v2 = game:DefineFastFlag("AXKeepTryOnsInAvatarEditor", false)
local FFlagAXFixAvatarScreenVR = AvatarExperienceFlags.FFlagAXFixAvatarScreenVR
local FFlagAXGifting = AvatarExperienceFlags.FFlagAXGifting
local FFlagAXMakeupReleaseFTUX = AvatarExperienceFlags.FFlagAXMakeupReleaseFTUX
local FFlagAXCatalogMakeupSupport = AvatarExperienceFlags.FFlagAXCatalogMakeupSupport
local FFlagAXEnableProfileTab = require(Parent.SharedFlags).FFlagAXEnableProfileTab
local FFlagEditProfileImageV2Enabled = require(Parent.SharedFlags).FFlagEditProfileImageV2Enabled
local v3 = {
    isTransparent = false,
    coversSceneWhenExpanded = false,
    isTryOnOutfitResetPage = false,
    isRefinementPage = false,
    refinementButtonVisible = false,
    VRPanelRoundedCorners = false,
    VRPanelPlacement = "Center",
}
local v4 = {}
v4[AvatarScreen.AccessoryAdjustment] = {
    isRefinementPage = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
}
v4[AvatarScreen.AvatarExperienceLandingPage] = {isTryOnOutfitResetPage = true}
v4[AvatarScreen.AvatarExperienceRoot] = {}
v4[AvatarScreen.AvatarBackground] = {isTransparent = false}
local BackgroundGeneration = AvatarScreen.BackgroundGeneration
v4[BackgroundGeneration] = {
    analyticsData = if not FFlagAXBackgroundGenerationAnalytics then
        nil
    else
        {unifiedLoggingSurface = UnifiedLoggingSurface.BACKGROUND_GENERATION},
}
v4[AvatarScreen.Catalog] = {
    refinementButtonVisible = true,
    VRPanelPlacement = "None",
    VRPanelRoundedCorners = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CATALOG},
}
v4[AvatarScreen.CatalogContextMenu] = {VRPanelPlacement = "Right"}
v4[AvatarScreen.CatalogSearch] = {
    refinementButtonVisible = true,
    VRPanelPlacement = "None",
    VRPanelRoundedCorners = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.SEARCH_RESULTS},
}
v4[AvatarScreen.CatalogSearchLanding] = {
    refinementButtonVisible = true,
    VRPanelPlacement = "None",
    VRPanelRoundedCorners = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.SEARCH_LANDING_PAGE},
}
v4[AvatarScreen.ItemDetails] = {
    isTransparent = true,
    coversSceneWhenExpanded = true,
    VRPanelPlacement = "Right",
    VRPanelRoundedCorners = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.ITEM_DETAILS},
}
v4[AvatarScreen.OutfitDetails] = {
    isTransparent = true,
    coversSceneWhenExpanded = true,
    VRPanelPlacement = "Right",
    VRPanelRoundedCorners = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.ITEM_DETAILS},
}
v4[AvatarScreen.ItemOwnershipPage] = {
    isTransparent = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.ITEM_DETAILS},
}
v4[AvatarScreen.CreateOrUpdateOutfitMenu] = {VRPanelPlacement = "Left"}
v4[AvatarScreen.LayeredClothingSort] = {
    isRefinementPage = true,
    VRPanelPlacement = "Center",
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
}
v4[AvatarScreen.LCSortContextMenu] = {VRPanelPlacement = "Right"}
local AvatarEditor = AvatarScreen.AvatarEditor
v4[AvatarEditor] = {
    refinementButtonVisible = true,
    VRPanelPlacement = "None",
    VRPanelRoundedCorners = true,
    isTryOnOutfitResetPage = not v2,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
}
v4[AvatarScreen.AvatarRefinement] = {
    VRPanelPlacement = "Right",
    VRPanelRoundedCorners = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
}
v4[AvatarScreen.ManageOutfitPage] = {
    isTransparent = false,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
}
v4[AvatarScreen.ProfilePictureEditorEmotes] = {isTryOnOutfitResetPage = true}
v4[AvatarScreen.ResellersPage] = {
    isTransparent = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.ITEM_DETAILS},
}
v4[AvatarScreen.SellItemPage] = {
    isTransparent = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.ITEM_DETAILS},
}
v4[AvatarScreen.SellItemPeekView] = {
    isTransparent = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.ITEM_DETAILS},
}
v4[AvatarScreen.SortAndFilters] = {isTransparent = true, VRPanelPlacement = "Left"}
v4[AvatarScreen.TryOnItem] = {
    isTransparent = false,
    VRPanelPlacement = "Right",
    VRPanelRoundedCorners = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.ITEM_DETAILS},
}
v4[AvatarScreen.UpdateOutfitPage] = {isTransparent = true, VRPanelPlacement = "Left", VRPanelRoundedCorners = true}
v4[AvatarScreen.AdjustAccessoryView] = {
    isTransparent = false,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
}
v4[AvatarScreen.HeadRefinement] = {
    isRefinementPage = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
}
v4[AvatarScreen.LookDetails] = {
    isTransparent = true,
    coversSceneWhenExpanded = true,
    VRPanelPlacement = "Right",
    VRPanelRoundedCorners = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.ITEM_DETAILS},
}
v4[AvatarScreen.ContextMenu] = {VRPanelPlacement = "Right"}
v4[AvatarScreen.MySharedAvatars] = {
    isTryOnOutfitResetPage = true,
    refinementButtonVisible = true,
    VRPanelPlacement = "None",
    VRPanelRoundedCorners = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
}
local FavoritesSaved = AvatarScreen.FavoritesSaved
v4[FavoritesSaved] = {
    refinementButtonVisible = true,
    VRPanelPlacement = "None",
    VRPanelRoundedCorners = true,
    analyticsData = if not FFlagAXFavoritesSavedLogging then
        nil
    else
        {unifiedLoggingSurface = UnifiedLoggingSurface.FAVORITES_SAVED_PAGE},
}
v4[AvatarScreen.CommunityAvatarEntryMenu] = {VRPanelPlacement = "Left"}
v4[AvatarScreen.SearchLandingFocusedWidgetPage] = {
    refinementButtonVisible = true,
    VRPanelPlacement = "None",
    VRPanelRoundedCorners = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.SEARCH_LANDING_PAGE},
}
v4[AvatarScreen.BodyShape] = {
    isRefinementPage = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
}
v4[AvatarScreen.AvatarSwitcher] = {
    isTransparent = false,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
}
v4[AvatarScreen.EditEmotes] = {
    isTransparent = false,
    isTryOnOutfitResetPage = true,
    VRPanelPlacement = "None",
    VRPanelRoundedCorners = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
}

if FFlagAXOutfitPageRevamp then
    v4[AvatarScreen.AddOutfitDialog] = {
        isTransparent = false,
        VRPanelPlacement = "Left",
        VRPanelRoundedCorners = true,
        analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
    }
    v4[AvatarScreen.DuplicateOutfitDialog] = {isTransparent = false, VRPanelPlacement = "Left"}
    v4[AvatarScreen.DuplicateOutfitNameDialog] = {isTransparent = false, VRPanelPlacement = "Left"}
    v4[AvatarScreen.RenameOutfitDialog] = {isTransparent = false, VRPanelPlacement = "Right"}
    v4[AvatarScreen.DeleteOutfitDialog] = {isTransparent = false, VRPanelPlacement = "Right"}
    v4[AvatarScreen.BulkDeleteOutfitDialog] = {isTransparent = false, VRPanelPlacement = "Left"}
    v4[AvatarScreen.ManageOutfitsPage] = {
        isTransparent = false,
        VRPanelPlacement = "Left",
        VRPanelRoundedCorners = true,
        analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
    }
end

if FFlagAXAvatarFoldersEnabled then
    v4[AvatarScreen.CreateFolderDialog] = {
        isTransparent = false,
        VRPanelPlacement = "Left",
        VRPanelRoundedCorners = true,
        analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
    }
    v4[AvatarScreen.RenameFolderDialog] = {
        isTransparent = false,
        VRPanelPlacement = "Left",
        VRPanelRoundedCorners = true,
        analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
    }
    v4[AvatarScreen.DuplicateFolderNameDialog] = {
        isTransparent = false,
        VRPanelPlacement = "Left",
        VRPanelRoundedCorners = true,
        analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
    }
    v4[AvatarScreen.FolderNameNotAllowedDialog] = {
        isTransparent = false,
        VRPanelPlacement = "Left",
        VRPanelRoundedCorners = true,
        analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
    }
    v4[AvatarScreen.FolderLimitReachedDialog] = {
        isTransparent = false,
        VRPanelPlacement = "Left",
        VRPanelRoundedCorners = true,
        analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
    }
    v4[AvatarScreen.FolderErrorDialog] = {
        isTransparent = false,
        VRPanelPlacement = "Left",
        VRPanelRoundedCorners = true,
        analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
    }
    v4[AvatarScreen.DeleteFolderPrompt] = {
        isTransparent = false,
        VRPanelPlacement = "Left",
        VRPanelRoundedCorners = true,
        analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
    }
    v4[AvatarScreen.SelectFolderMenu] = {
        isTransparent = false,
        VRPanelPlacement = "Left",
        VRPanelRoundedCorners = true,
        analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
    }
    v4[AvatarScreen.RemoveFromFolderDialog] = {
        isTransparent = false,
        VRPanelPlacement = "Left",
        VRPanelRoundedCorners = true,
        analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
    }
    v4[AvatarScreen.FolderItemsErrorDialog] = {
        isTransparent = false,
        VRPanelPlacement = "Left",
        VRPanelRoundedCorners = true,
        analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
    }
end

if FFlagAXFixAvatarScreenVR then
    if FFlagAXCatalogMakeupSupport then
        v4[AvatarScreen.MakeupMax6LayersPrompt] = {isTransparent = false, VRPanelPlacement = "Left", VRPanelRoundedCorners = true}
    end

    if FFlagAXMakeupReleaseFTUX then
        v4[AvatarScreen.MakeupReleaseFtuxPrompt] = {isTransparent = false, VRPanelPlacement = "Left", VRPanelRoundedCorners = true}
    end
end

if FFlagAXEditorSubcategoryFilters then
    v4[AvatarScreen.SubcategoryFiltersDropdown] = {isTransparent = true, VRPanelPlacement = "Left"}
end

v4[AvatarScreen.Checkout] = {
    isTransparent = true,
    coversSceneWhenExpanded = true,
    VRPanelPlacement = "Right",
    VRPanelRoundedCorners = true,
    analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CATALOG},
}

if FFlagAXEnableProfileTab then
    v4[AvatarScreen.Profile] = {
        refinementButtonVisible = true,
        isTryOnOutfitResetPage = true,
        VRPanelPlacement = "None",
        VRPanelRoundedCorners = true,
    }
end

if FFlagAXEnableExpiredUserLookCheckout then
    v4[AvatarScreen.ExpiredUserLookActionBar] = {isTransparent = true, VRPanelPlacement = "Right", VRPanelRoundedCorners = true}
    v4[AvatarScreen.ExpiredUserLookCheckout] = {
        isTransparent = true,
        coversSceneWhenExpanded = true,
        VRPanelPlacement = "Right",
        VRPanelRoundedCorners = true,
        analyticsData = {unifiedLoggingSurface = UnifiedLoggingSurface.CUSTOMIZE},
    }
end

if FFlagAXGifting then
    v4[AvatarScreen.SendGiftRecipientPicker] = {isTransparent = true, VRPanelPlacement = "Left"}
    v4[AvatarScreen.SendGiftReview] = {isTransparent = true, VRPanelPlacement = "Left"}
end

if FFlagEditProfileImageV2Enabled then
    v4[AvatarScreen.EditProfileImage] = {isTryOnOutfitResetPage = true}
    v4[AvatarScreen.AppCatalogContextMenuHost] = {isTransparent = true}
end

if FFlagAXPhotoboothMomentsPage then
    local PhotoboothMomentsPage = AvatarScreen.PhotoboothMomentsPage
    v4[PhotoboothMomentsPage] = {
        isTryOnOutfitResetPage = true,
        analyticsData = if not FFlagAXPhotoboothMomentsLogging then
            nil
        else
            {unifiedLoggingSurface = UnifiedLoggingSurface.PHOTOBOOTH_MOMENTS},
    }
end

if FFlagAXEnableInventorySearch then
    local InventorySearchLanding = AvatarScreen.InventorySearchLanding
    v4[InventorySearchLanding] = {
        refinementButtonVisible = true,
        VRPanelPlacement = "None",
        VRPanelRoundedCorners = true,
        analyticsData = if not FFlagAXInventorySearchUnifiedLogging then
            nil
        else
            {unifiedLoggingSurface = UnifiedLoggingSurface.INVENTORY_SEARCH_LANDING_PAGE},
    }
end

local v5 = {}
local v6 = nil
local v7 = nil

for i, j in AvatarScreen, v6, v7 do
    join = Cryo.Dictionary.join
    v1 = v4[j] or {}
    v5[j] = (join(v3, v1))
end

return v5