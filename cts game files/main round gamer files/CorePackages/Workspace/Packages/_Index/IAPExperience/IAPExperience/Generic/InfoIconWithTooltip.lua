-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.InfoIconWithTooltip
-- Decompile time: 3.37 ms

local CoreGui = game:GetService("CoreGui")
local Parent = script.Parent.Parent.Parent
local UIBlox = require(Parent.UIBlox)
local Roact = require(Parent.Roact)
local FFlagKeepSideSheetOpenBesideMenu = (require(Parent.SharedFlags)).FFlagKeepSideSheetOpenBesideMenu
local withHoverTooltip = UIBlox.App.Dialog.TooltipV2.withHoverTooltip
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local Images = UIBlox.App.ImageSet.Images
local Interactable = UIBlox.Core.Control.Interactable
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local u36 = Images["icons/actions/info"]

function InfoIconWithTooltip(a1)
    -- Line: 25
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), Parent (val), withHoverTooltip (val), TooltipOrientation (val)
    -- upvalues: CoreGui (val), Roact (val), ImageSetLabel (val), u36 (val), Interactable (val)
    -- types: a1: table
    local u6 = UDim2.new(0, 18, 0, 18)
    local PurchasePromptTooltipDisplayOrder = 10

    if FFlagKeepSideSheetOpenBesideMenu then
        PurchasePromptTooltipDisplayOrder = require(Parent.InExperienceSideSheetStore.Constants).PurchasePromptTooltipDisplayOrder
    end

    return withHoverTooltip(
        {bodyText = a1.text},
        {
            delayTime = 0.2,
            triggerPointName = "BonusBannerInfoIcon",
            preferredOrientation = TooltipOrientation.Bottom,
            guiTarget = CoreGui,
            DisplayOrder = PurchasePromptTooltipDisplayOrder,
        },
        function(a1_2, a2)
            -- Line: 40
            -- upvalues: Roact (upval), u6 (val), a1 (val), ImageSetLabel (upval), u36 (upval), Interactable (upval)
            local createElement = Roact.createElement
            local v1 = {
                Size = u6,
                BackgroundTransparency = 1,
                LayoutOrder = a1.layoutOrder,
                AnchorPoint = Vector2.new(1, 0),
                [Roact.Change.AbsolutePosition] = a1_2,
                [Roact.Change.AbsoluteSize] = a1_2,
            }
            local v2 = {
                TooltipIcon = Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        ZIndex = 1,
                        Size = u6,
                        Image = u36,
                        ImageColor3 = a1.color,
                    }
                ),
            }
            local createElement_3 = Roact.createElement
            local v3 = Interactable
            local v4 = {
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                onStateChanged = a2,
            }
            v4[Roact.Event.Activated] = a1.eventActivated
            v4.ZIndex = 2
            v2.Hitbox = createElement_3(v3, v4)

            return createElement("Frame", v1, v2)
        end
    )
end

return InfoIconWithTooltip