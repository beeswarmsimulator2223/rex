-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.Header
-- Decompile time: 3.16 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Roact = require(CorePackages.Packages.Roact)
local ShareGame = RobloxGui.Modules.Settings.Pages.ShareGame
local Theme = require(RobloxGui.Modules.Settings.Theme)
local Constants = require(ShareGame.Constants)
local BackButton = require(ShareGame.Components.BackButton)
local SearchArea = require(ShareGame.Components.SearchArea)
local u42 = require(ShareGame.getTranslator)()
local v1 = Roact.PureComponent:extend("Header")

function v1.render(a1)
    -- Line: 20
    -- upvalues: Constants (val), BackButton (val), Roact (val), u42 (val), Theme (val), SearchArea (val)
    local deviceLayout = a1.props.deviceLayout
    local size = a1.props.size
    local layoutOrder = a1.props.layoutOrder
    local zIndex = a1.props.zIndex
    local closePage = a1.props.closePage
    local searchAreaActive = a1.props.searchAreaActive
    local analytics = a1.props.analytics
    local toggleSearchIcon = a1.props.toggleSearchIcon
    local iconType = a1.props.iconType
    local v1 = Constants.LayoutSpecific[deviceLayout]
    local v2 = deviceLayout == Constants.DeviceLayout.DESKTOP
    local BACK_BUTTON_WIDTH = if iconType ~= BackButton.IconType.None then
        v1.BACK_BUTTON_MODAL_WIDTH
    else
        v1.BACK_BUTTON_WIDTH

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = size,
            AnchorPoint = Vector2.new(0, 1),
            LayoutOrder = layoutOrder,
            ZIndex = zIndex,
            Position = UDim2.new(0, 0, 0, 4),
        },
        {
            Title = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Visible = not (toggleSearchIcon and searchAreaActive),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Text = u42:FormatByKey("Feature.SettingsHub.Heading.InviteFriends"),
                    TextSize = Theme.textSize(v1.PAGE_TITLE_TEXT_SIZE),
                    TextColor3 = Constants.Color.WHITE,
                    Font = Theme.font(Enum.Font.SourceSansSemibold, "Semibold"),
                    ZIndex = zIndex,
                }
            ),
            BackButton = Roact.createElement(
                BackButton,
                {
                    visible = true,
                    iconType = iconType,
                    position = UDim2.new(0, 0, 0.5, 0),
                    size = UDim2.new(0, BACK_BUTTON_WIDTH or v1.BACK_BUTTON_WIDTH, 0, v1.BACK_BUTTON_HEIGHT),
                    anchorPoint = Vector2.new(0, 0.5),
                    zIndex = zIndex,
                    onClick = closePage,
                }
            ),
            SearchArea = Roact.createElement(
                SearchArea,
                {
                    fullWidthSearchBar = toggleSearchIcon or not v2,
                    searchBoxMargin = v1.SEARCH_BOX_MARGIN,
                    anchorPoint = Vector2.new(1, 0.5),
                    position = UDim2.new(1, 0, 0.5, 0),
                    size = UDim2.new(1, -BACK_BUTTON_WIDTH, 1, 0),
                    zIndex = zIndex,
                    analytics = analytics,
                }
            ),
        }
    )
end

return v1