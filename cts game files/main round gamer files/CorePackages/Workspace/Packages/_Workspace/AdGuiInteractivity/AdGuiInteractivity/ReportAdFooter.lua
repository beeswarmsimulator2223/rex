-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdGuiInteractivity.AdGuiInteractivity.ReportAdFooter
-- Decompile time: 2.67 ms

local Parent = script.Parent.Parent
local Roact = require(Parent.Roact)
local Interactable = require(Parent.UIBlox).Core.Control.Interactable
local LinkingProtocol = require(Parent.LinkingProtocol).LinkingProtocol
local u22 = require(Parent.RobloxTranslator):FormatByKey("CoreScripts.Ads.Label.IllegalContentReportingLink")

function ReportAdFooter(a1)
    -- Line: 18
    -- upvalues: LinkingProtocol (val), Roact (val), Interactable (val), u22 (val)
    -- types: a1: table
    local default = LinkingProtocol.default
    local u8 = "https://www.roblox.com/illegal-content-reporting?contentURL="
        .. "https://create.roblox.com/store/asset/" .. a1.assetId
    local createElement = Roact.createElement
    local v1 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 48)}
    local v2 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
        UIPadding = Roact.createElement(
            "UIPadding",
            {PaddingTop = UDim.new(0, 16)}
        ),
        Border = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 0.8,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 1),
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            }
        ),
    }
    local createElement_5 = Roact.createElement
    local v3 = {AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 1, LayoutOrder = 2}

    v3[Roact.Event.Activated] = function() -- Line: 46; upvalues: default (val), u8 (val)
        default:openURL(u8)
    end

    v2.InteractableText = createElement_5(
        Interactable,
        v3,
        {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            FooterText = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    TextSize = 16,
                    TextScaled = false,
                    TextWrapped = false,
                    Text = u22,
                    TextColor3 = Color3.fromRGB(82, 173, 244),
                    Font = Enum.Font.GothamBold,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                },
                {
                    UIPadding = Roact.createElement(
                        "UIPadding",
                        {PaddingTop = UDim.new(0, 16)}
                    ),
                }
            ),
        }
    )

    return createElement("Frame", v1, v2)
end

return ReportAdFooter