-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.EmptyResultsView
-- Decompile time: 4.79 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local dependencies = require(FriendsLanding.dependencies)
local Roact = dependencies.Roact
local withLocalization = dependencies.withLocalization
local UIBlox = dependencies.UIBlox
local withStyle = UIBlox.Style.withStyle
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local TextKeys = require(FriendsLanding.Common.TextKeys)
local Constants = require(FriendsLanding.Common.Constants)
local AppFonts = require(Parent.Style).AppFonts
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local Image = Foundation.Image
local useTokens = Foundation.Hooks.useTokens
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local Assets = FoundationCloudAssets.Assets
local preloadAsset = FoundationCloudAssets.preloadAsset
local u51 = game:DefineFastFlag("MigrateEmptyResultsViewToFoundation", false)
local u56 = Roact.PureComponent:extend("EmptyResultsView")
u56.defaultProps = {layoutOrder = 0}

local function loadFoundationCloudAsset(a1)
    -- Line: 44
    -- upvalues: preloadAsset (val), Assets (val)
    -- types: a1: string
    preloadAsset(a1)

    local v1 = Assets[a1]

    return v1.assetId, v1.size
end

function u56.render(a1)
    -- Line: 50
    -- upvalues: withStyle (val), withLocalization (val), TextKeys (val), Roact (val), Constants (val), u51 (val)
    -- upvalues: Image (val), ImageSetLabel (val), Images (val), AppFonts (val)
    return withStyle(function(a1_2)
        -- Line: 51
        -- upvalues: withLocalization (upval), TextKeys (upval), Roact (upval), Constants (upval), a1 (val), u51 (upval)
        -- upvalues: Image (upval), ImageSetLabel (upval), Images (upval), AppFonts (upval)
        return withLocalization({
            noResultsText = "CommonUI.Messages.Response.NoResults",
            addFriendsBtn = TextKeys.ADD_FRIENDS_BTN,
        })(function(a1_3)
            -- Line: 55
            -- upvalues: Roact (upval), Constants (upval), a1 (upval), u51 (upval), Image (upval), ImageSetLabel (upval)
            -- upvalues: Images (upval), a1_2 (val), AppFonts (upval)
            local createElement = Roact.createElement
            local v1 = {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, -(Constants.TOP_BAR_HEIGHT + 45)),
                LayoutOrder = a1.props.layoutOrder,
            }
            local v2 = {}
            local createElement_2 = Roact.createElement
            local v3 = {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.XY,
                Size = UDim2.new(0, 0, 0, 0),
                Position = UDim2.new(0.5, 0, 0.4, 0),
                AnchorPoint = Vector2.new(0.5, 0.4),
            }
            local v4 = {
                UIList = Roact.createElement(
                    "UIListLayout",
                    {
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        Padding = UDim.new(0, 0),
                    }
                ),
            }
            local v5 = if not u51 then
                Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        Image = Images["icons/status/oof_xlarge"],
                        ImageColor3 = a1_2.Theme.TextMuted.Color,
                        ImageTransparency = a1_2.Theme.TextMuted.Transparency,
                        Size = UDim2.new(0, 96, 0, 96),
                    }
                )
            else
                Roact.createElement(
                    Image,
                    {
                        LayoutOrder = 1,
                        Image = a1.props.assetId,
                        imageStyle = a1.props.tokens.Color.Content.Emphasis,
                        Size = UDim2.fromOffset(a1.props.assetSize.X, a1.props.assetSize.Y),
                    }
                )
            v4.Imagelabel = v5
            v4.Textlabel = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Font = AppFonts.default:getDefault(),
                    Size = UDim2.new(0, 0, 0, 0),
                    Text = a1_3.noResultsText,
                    TextColor3 = a1_2.Theme.TextMuted.Color,
                    TextSize = a1_2.Font.Header2.RelativeSize * a1_2.Font.BaseSize,
                    TextTransparency = a1_2.Theme.TextMuted.Transparency,
                }
            )
            v2.IndicatorInner = createElement_2("Frame", v3, v4)

            return createElement("Frame", v1, v2)
        end)
    end)
end

if u51 then
    return function(a1)
        -- Line: 107
        -- upvalues: preloadAsset (val), Assets (val), useTokens (val), Roact (val), u56 (val), Cryo (val)
        preloadAsset("pictograms/collaborators")

        local v1 = Assets["pictograms/collaborators"]

        return Roact.createElement(
            u56,
            Cryo.Dictionary.join(
                a1,
                {
                    assetSize = v1.size / 3,
                    assetId = v1.assetId,
                    tokens = useTokens(),
                }
            )
        )
    end
end

return u56