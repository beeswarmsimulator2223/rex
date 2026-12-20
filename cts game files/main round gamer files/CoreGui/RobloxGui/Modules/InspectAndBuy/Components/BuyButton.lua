-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.BuyButton
-- Decompile time: 7.02 ms

local CorePackages = game:GetService("CorePackages")
local TextService = game:GetService("TextService")
local GuiService = game:GetService("GuiService")
local MarketplaceService = game:GetService("MarketplaceService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local Parent = script.Parent.Parent
local Colors = require(Parent.Colors)
local PromptPurchase = require(Parent.Thunks.PromptPurchase)
local getSelectionImageObjectRounded = require(Parent.getSelectionImageObjectRounded)
local UtilityFunctions = require(Parent.UtilityFunctions)
local v1 = Roact.PureComponent:extend("BuyButton")

function v1.init(a1) -- Line: 21; upvalues: getSelectionImageObjectRounded (val), GuiService (val)
    a1.selectedImage = getSelectionImageObjectRounded()
    a1.connections = {}
    a1.lastGamepadFocus = nil

    function a1.onPromptPurchaseFinished() -- Line: 26; upvalues: a1 (val), GuiService (upval)
        if a1.props.gamepadEnabled and a1.props.visible then
            GuiService.SelectedCoreObject = a1.lastGamepadFocus
        end
    end
end

function v1.render(a1)
    -- Line: 34
    -- upvalues: UtilityFunctions (val), Roact (val), Colors (val), GuiService (val), AppFonts (val)
    local itemType = a1.props.itemType
    local itemId = a1.props.itemId
    local showRobuxIcon = a1.props.showRobuxIcon
    local forSale = a1.props.forSale
    local promptPurchase = a1.props.promptPurchase
    local buyText = a1.props.buyText
    local buyButtonRef = a1.props.buyButtonRef
    local collectibleItemId = a1.props.collectibleItemId
    local collectibleLowestAvailableResaleProductId = a1.props.collectibleLowestAvailableResaleProductId
    local collectibleLowestAvailableResaleItemInstanceId = a1.props.collectibleLowestAvailableResaleItemInstanceId
    local collectibleLowestResalePrice = a1.props.collectibleLowestResalePrice
    local u27 = UtilityFunctions.isLimited2Point0_Or_LimitedCollectible(a1.props.assetInfo)
    local v1 = UDim2.new(0, a1:getBuyButtonTextSize(buyText), 1, 0)
    local v2 = 0

    if not forSale then
        v2 = 0.5
    end

    local createElement = Roact.createElement
    local v3 = {
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundTransparency = 1,
        Size = UDim2.new(0.5, -32, 0, 44),
        Image = "rbxasset://textures/ui/InspectMenu/Button_white.png",
        ImageColor3 = Colors.Green,
        SelectionImageObject = a1.selectedImage,
        LayoutOrder = 3,
        ImageTransparency = v2,
        [Roact.Ref] = buyButtonRef,
    }

    v3[Roact.Event.Activated] = function()
        -- Line: 66
        -- upvalues: forSale (val), a1 (val), GuiService (upval), promptPurchase (val), itemId (val), itemType (val)
        -- upvalues: collectibleItemId (val), collectibleLowestAvailableResaleProductId (val)
        -- upvalues: collectibleLowestAvailableResaleItemInstanceId (val), collectibleLowestResalePrice (val), u27 (val)
        if forSale then
            if a1.props.gamepadEnabled and a1.props.visible then
                a1.lastGamepadFocus = GuiService.SelectedCoreObject
                GuiService.SelectedCoreObject = nil
            end

            promptPurchase(itemId, itemType, collectibleItemId, collectibleLowestAvailableResaleProductId, collectibleLowestAvailableResaleItemInstanceId, collectibleLowestResalePrice, u27)
        end
    end

    return createElement(
        "ImageButton",
        v3,
        {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }
            ),
            RobuxIcon = Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    Image = "rbxasset://textures/ui/common/robux_small.png",
                    LayoutOrder = 1,
                    Size = UDim2.new(0, 16, 0, 16),
                    ImageTransparency = v2,
                    ImageColor3 = Colors.White,
                    Visible = showRobuxIcon,
                }
            ),
            BuyText = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    TextSize = 16,
                    LayoutOrder = 2,
                    Size = v1,
                    Text = tostring(buyText),
                    Font = AppFonts.default:getDefault(),
                    TextColor3 = Colors.White,
                    TextTransparency = v2,
                    TextXAlignment = Enum.TextXAlignment.Center,
                }
            ),
        }
    )
end

function v1.didMount(a1) -- Line: 114; upvalues: MarketplaceService (val)
    local v1 = MarketplaceService.PromptPurchaseFinished:Connect(a1.onPromptPurchaseFinished)
    local v2 = MarketplaceService.PromptBundlePurchaseFinished:Connect(a1.onPromptPurchaseFinished)

    table.insert(a1.connections, v1)
    table.insert(a1.connections, v2)
end

function v1.willUnmount(a1) -- Line: 122
    for k, v in pairs(a1.connections) do
        v:Disconnect()
    end
end

function v1:getBuyButtonTextSize(a2) -- Line: 128; upvalues: TextService (val), AppFonts (val)
    if not self.props.buyButtonRef.current then
        return 0
    end

    local TextSize = TextService:GetTextSize(tostring(a2), 16, AppFonts.default:getDefault(), (Vector2.new(self.props.buyButtonRef.current.AbsoluteSize.X, 5000)))
    self.props.buyButtonRef.Size = UDim2.new(0, 1, 0, TextSize.Y)

    return 32 < TextSize.X and TextSize.X or 32
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 143
        return {
            locale = a1.locale,
            view = a1.view,
            assetInfo = a1.assets[a1.detailsInformation.assetId],
            gamepadEnabled = a1.gamepadEnabled,
            visible = a1.visible,
        }
    end,
    function(a1) -- Line: 153; upvalues: PromptPurchase (val)
        return {
            promptPurchase = function(a1_2, a2, a3, a4, a5, a6, a7) -- Line: 155; upvalues: a1 (val), PromptPurchase (upval)
                a1(PromptPurchase(a1_2, a2, a3, a4, a5, a6, a7))
            end,
        }
    end
)(v1)