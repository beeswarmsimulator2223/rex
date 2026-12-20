-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.FavoritesButton
-- Decompile time: 6.96 ms

local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent
local Colors = require(Parent.Colors)
local CreateFavoriteForAsset = require(Parent.Thunks.CreateFavoriteForAsset)
local DeleteFavoriteForAsset = require(Parent.Thunks.DeleteFavoriteForAsset)
local CreateFavoriteForBundle = require(Parent.Thunks.CreateFavoriteForBundle)
local DeleteFavoriteForBundle = require(Parent.Thunks.DeleteFavoriteForBundle)
local GetFavoriteForAsset = require(Parent.Thunks.GetFavoriteForAsset)
local GetFavoriteForBundle = require(Parent.Thunks.GetFavoriteForBundle)
local GotFavoriteForDetailsItem = require(Parent.Selectors.GotFavoriteForDetailsItem)
local IsDetailsItemPartOfBundleAndOffsale = require(Parent.Selectors.IsDetailsItemPartOfBundleAndOffsale)
local GetIsFavorite = require(Parent.Selectors.GetIsFavorite)
local UtilityFunctions = require(Parent.UtilityFunctions)
local getSelectionImageObjectRounded = require(Parent.getSelectionImageObjectRounded)
local Favorite = require(script.Parent.Common.ControllerShortcutKeycodes).Favorite
local v1 = Roact.PureComponent:extend("FavoritesButton")

function v1.init(a1)
    -- Line: 28
    -- upvalues: getSelectionImageObjectRounded (val), ContextActionService (val), Favorite (val)
    a1.selectedImage = getSelectionImageObjectRounded()
    a1.fetchFavoriteRetries = 0

    ContextActionService:BindCoreAction(
        "FavoriteGamepadShortcut",
        function(a1_2, a2, a3) -- Line: 32; upvalues: a1 (val)
            if a2 ~= Enum.UserInputState.End then
                return Enum.ContextActionResult.Pass
            end

            a1:activateButton()

            return Enum.ContextActionResult.Sink
        end,
        false,
        Favorite
    )
end

function v1.willUpdate(a1, a2) -- Line: 41; upvalues: UtilityFunctions (val)
    local gotFavoriteForDetailsItem = a2.gotFavoriteForDetailsItem
    local getFavoriteForAsset = a1.props.getFavoriteForAsset
    local getFavoriteForBundle = a1.props.getFavoriteForBundle

    if a2 and a2.assetInfo and not gotFavoriteForDetailsItem and a1.fetchFavoriteRetries < 10 then
        local assetInfo = a2.assetInfo
        local u20 = assetInfo

        if u20 then
            u20 = assetInfo.parentBundleId ~= nil
        end

        coroutine.wrap(function()
            -- Line: 55
            -- upvalues: u20 (val), getFavoriteForAsset (val), assetInfo (val), UtilityFunctions (upval)
            -- upvalues: getFavoriteForBundle (val)
            if not u20 then
                getFavoriteForAsset(assetInfo.assetId)
                return
            end

            getFavoriteForBundle((UtilityFunctions.getBundleId(assetInfo)))
        end)()

        a1.fetchFavoriteRetries = a1.fetchFavoriteRetries + 1
    end
end

function v1:activateButton() -- Line: 67; upvalues: UtilityFunctions (val)
    local isFavorited = self.props.isFavorited
    local IsDetailsItemPartOfBundleAndOffsale = self.props.IsDetailsItemPartOfBundleAndOffsale
    local createFavoriteForAsset = self.props.createFavoriteForAsset
    local deleteFavoriteForAsset = self.props.deleteFavoriteForAsset
    local createFavoriteForBundle = self.props.createFavoriteForBundle
    local deleteFavoriteForBundle = self.props.deleteFavoriteForBundle
    local assetInfo = self.props.assetInfo

    if isFavorited then
        if IsDetailsItemPartOfBundleAndOffsale then
            deleteFavoriteForBundle((UtilityFunctions.getBundleId(assetInfo)))
            return
        end

        deleteFavoriteForAsset(assetInfo.assetId)

        return
    end

    if IsDetailsItemPartOfBundleAndOffsale then
        createFavoriteForBundle((UtilityFunctions.getBundleId(assetInfo)))
        return
    end

    createFavoriteForAsset(assetInfo.assetId)
end

function v1.willUnmount(a1) -- Line: 93; upvalues: ContextActionService (val)
    ContextActionService:UnbindCoreAction("FavoriteGamepadShortcut")
end

function v1.render(a1) -- Line: 97; upvalues: Roact (val), Colors (val)
    local isFavorited = a1.props.isFavorited
    local favoriteButtonRef = a1.props.favoriteButtonRef
    local createElement = Roact.createElement
    local v1 = {
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 44, 0, 44),
        LayoutOrder = 1,
        Image = "rbxasset://textures/ui/InspectMenu/Button_outline.png",
        ImageColor3 = Colors.White,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(5, 5, 120, 20),
        SelectionImageObject = a1.selectedImage,
        Visible = true,
        [Roact.Ref] = favoriteButtonRef,
    }

    v1[Roact.Event.Activated] = function() -- Line: 114; upvalues: a1 (val)
        a1:activateButton()
    end

    return createElement(
        "ImageButton",
        v1,
        {
            FavoriteIcon = Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.new(0, 26, 0, 26),
                    Position = UDim2.new(0, 22, 0, 22),
                    Image = if not isFavorited then
                        "rbxasset://textures/ui/InspectMenu/ico_favorite_off.png"
                    else
                        "rbxasset://textures/ui/InspectMenu/ico_favorite.png",
                    ImageColor3 = Colors.White,
                }
            ),
        }
    )
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2)
        -- Line: 129
        -- upvalues: GotFavoriteForDetailsItem (val), GetIsFavorite (val), IsDetailsItemPartOfBundleAndOffsale (val)
        return {
            view = a1.view,
            assetInfo = a1.assets[a1.detailsInformation.assetId],
            bundleInfo = a1.bundles,
            gotFavoriteForDetailsItem = GotFavoriteForDetailsItem(a1),
            isFavorited = GetIsFavorite(a1),
            IsDetailsItemPartOfBundleAndOffsale = IsDetailsItemPartOfBundleAndOffsale(a1),
        }
    end,
    function(a1)
        -- Line: 140
        -- upvalues: CreateFavoriteForAsset (val), DeleteFavoriteForAsset (val), CreateFavoriteForBundle (val)
        -- upvalues: DeleteFavoriteForBundle (val), GetFavoriteForAsset (val), GetFavoriteForBundle (val)
        return {
            createFavoriteForAsset = function(a1_2) -- Line: 142; upvalues: a1 (val), CreateFavoriteForAsset (upval)
                a1(CreateFavoriteForAsset(a1_2))
            end,
            deleteFavoriteForAsset = function(a1_2) -- Line: 145; upvalues: a1 (val), DeleteFavoriteForAsset (upval)
                a1(DeleteFavoriteForAsset(a1_2))
            end,
            createFavoriteForBundle = function(a1_2) -- Line: 148; upvalues: a1 (val), CreateFavoriteForBundle (upval)
                a1(CreateFavoriteForBundle(a1_2))
            end,
            deleteFavoriteForBundle = function(a1_2) -- Line: 151; upvalues: a1 (val), DeleteFavoriteForBundle (upval)
                a1(DeleteFavoriteForBundle(a1_2))
            end,
            getFavoriteForAsset = function(a1_2) -- Line: 154; upvalues: a1 (val), GetFavoriteForAsset (upval)
                a1(GetFavoriteForAsset(a1_2))
            end,
            getFavoriteForBundle = function(a1_2) -- Line: 157; upvalues: a1 (val), GetFavoriteForBundle (upval)
                a1(GetFavoriteForBundle(a1_2))
            end,
        }
    end
)(v1)