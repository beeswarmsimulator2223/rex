-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.AttributionTraversal
-- Decompile time: 7.11 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local UIBlox = require(CorePackages.Packages.UIBlox)
local React = require(CorePackages.Packages.React)
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local useStyle = UIBlox.Core.Style.useStyle
local useSelector = require(CorePackages.Workspace.Packages.RoactUtils).Hooks.RoactRodux.useSelector
local useDispatch = require(CorePackages.Workspace.Packages.RoactUtils).Hooks.RoactRodux.useDispatch
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local useScreenSize = require(CoreGui.RobloxGui.Modules.Common.Hooks.useScreenSize)
local ExperienceService = require(CorePackages.Workspace.Packages.ExperienceService).ExperienceService
local Parent_2 = script.Parent.Parent
local CloseOverlay = require(Parent_2.Actions.CloseOverlay)

return function(a1)
    -- Line: 32
    -- upvalues: useDispatch (val), useScreenSize (val), useStyle (val), React (val), CloseOverlay (val)
    -- upvalues: ExperienceService (val), useSelector (val), InteractiveAlert (val), RobloxTranslator (val)
    -- upvalues: ImageSetLabel (val), StyledTextLabel (val), ButtonType (val)
    local u2 = useDispatch()
    local v1 = useScreenSize()
    local u6 = useStyle()
    local v2 = {u2}
    local v3 = React.useCallback(
        function() -- Line: 37; upvalues: u2 (val), CloseOverlay (upval)
            u2(CloseOverlay())
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v4 = {u2, a1.rootPlaceId}
    local v5 = useCallback_2(
        function() -- Line: 41; upvalues: a1 (val), ExperienceService (upval), u2 (val), CloseOverlay (upval)
            local v1 = {placeId = a1.rootPlaceId}
            ExperienceService:LaunchExperience(v1)
            u2(CloseOverlay())
        end,
        v4
    )
    local u22 = useSelector(function(a1) -- Line: 50
        return a1.locale
    end)
    local Theme = u6.Theme
    local Font = u6.Font
    local u26 = a1.name or ""

    return React.createElement(
        InteractiveAlert,
        {
            isMiddleContentFocusable = false,
            title = RobloxTranslator:FormatByKeyForLocale("InGame.InspectMenu.Attribution.GoToExperience", u22),
            middleContent = function()
                -- Line: 60
                -- upvalues: React (upval), u6 (val), Theme (val), ImageSetLabel (upval), a1 (val)
                -- upvalues: StyledTextLabel (upval), RobloxTranslator (upval), u22 (val), u26 (val), Font (val)
                return React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    },
                    {
                        UIListLayout = React.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Vertical,
                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                Padding = UDim.new(0, u6.Tokens.Size.Size_300),
                            }
                        ),
                        ExperienceThumbnailFrame = React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                LayoutOrder = 1,
                                ClipsDescendants = true,
                                Size = UDim2.fromOffset(150, 150),
                                BackgroundColor3 = Theme.BackgroundContrast.Color,
                            },
                            {
                                ExperienceThumbnail = React.createElement(
                                    ImageSetLabel,
                                    {
                                        BorderSizePixel = 0,
                                        BackgroundTransparency = 1,
                                        AnchorPoint = Vector2.new(0.5, 0.5),
                                        Position = UDim2.fromScale(0.5, 0.5),
                                        Image = string.format("rbxthumb://type=GameIcon&id=%s&w=%d&h=%d", tostring(a1.universeId), 150, 150),
                                        Size = UDim2.fromScale(1, 1),
                                    },
                                    {
                                        RoundCorner = React.createElement(
                                            "UICorner",
                                            {
                                                CornerRadius = UDim.new(0, u6.Tokens.Radius.Medium),
                                            }
                                        ),
                                    }
                                ),
                            }
                        ),
                        BodyText = React.createElement(
                            StyledTextLabel,
                            {
                                layoutOrder = 2,
                                lineHeight = 1,
                                text = RobloxTranslator:FormatByKeyForLocale(
                                    "InGame.InspectMenu.Attribution.GoToDescription",
                                    u22,
                                    {EXPERIENCE_NAME = u26}
                                ),
                                fontStyle = Font.Body,
                                colorStyle = Theme.TextDefault,
                                automaticSize = Enum.AutomaticSize.Y,
                                size = UDim2.fromScale(1, 0),
                                textXAlignment = Enum.TextXAlignment.Center,
                            }
                        ),
                    }
                )
            end,
            buttonStackInfo = {
                buttons = {
                    {
                        isDefaultChild = true,
                        props = {
                            layoutOrder = 0,
                            onActivated = v3,
                            text = RobloxTranslator:FormatByKeyForLocale("InGame.InspectMenu.Action.Cancel", u22),
                        },
                    },
                    {
                        isDefaultChild = false,
                        buttonType = ButtonType.PrimaryContextual,
                        props = {
                            layoutOrder = 2,
                            onActivated = v5,
                            text = RobloxTranslator:FormatByKeyForLocale("InGame.InspectMenu.Action.Go", u22),
                        },
                    },
                },
            },
            screenSize = v1,
        }
    )
end