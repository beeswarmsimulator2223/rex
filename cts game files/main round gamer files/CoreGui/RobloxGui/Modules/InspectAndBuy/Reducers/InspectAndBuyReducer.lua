-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.InspectAndBuyReducer
-- Decompile time: 2.03 ms

local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent

return (require(CorePackages.Packages.Rodux)).combineReducers({
    view = require(Parent.View),
    playerId = require(Parent.PlayerId),
    playerName = require(Parent.PlayerName),
    assets = require(Parent.Assets),
    avatarPreviewDetails = if not (require(script.Parent.Parent.Flags.FFlagAXEnableFetchAvatarPreview)) then
        nil
    else
        (require(Parent.AvatarPreviewDetails)),
    bundles = require(Parent.Bundles),
    assetBundles = require(Parent.AssetBundles),
    equippedAssets = require(Parent.EquippedAssets),
    detailsInformation = require(Parent.DetailsInformation),
    tryingOnInfo = require(Parent.TryingOnInfo),
    favorites = require(Parent.Favorites),
    locale = require(Parent.Locale),
    visible = require(Parent.Visible),
    itemBeingPurchased = require(Parent.ItemBeingPurchased),
    gamepadEnabled = require(Parent.GamepadEnabled),
    isLoaded = require(Parent.IsLoaded),
    isSubjectToChinaPolicies = require(Parent.IsSubjectToChinaPolicies),
    FetchingStatus = require(CorePackages.Workspace.Packages.Http).Reducers.FetchingStatus,
    storeId = require(Parent.StoreId),
    collectibleResellableInstances = require(Parent.CollectibleResellableInstances),
    creatingExperiences = require(Parent.CreatingExperiences),
    overlay = require(Parent.Overlay),
})