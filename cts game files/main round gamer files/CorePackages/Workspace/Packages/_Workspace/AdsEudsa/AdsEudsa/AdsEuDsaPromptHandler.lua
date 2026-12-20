-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdsEudsa.AdsEudsa.AdsEuDsaPromptHandler
-- Decompile time: 11.09 ms

local AdService = game:GetService("AdService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent
local Roact = require(Parent.Roact)
local ColorMode = require(Parent.Foundation).Enums.ColorMode
local UIBlox = require(Parent.UIBlox)
local AdsEuDsaPromptUI = require(script.Parent.AdsEuDsaPromptUI)
local RobloxTranslator = require(Parent.RobloxTranslator)

local function getBodyText(a1, a2) -- Line: 19; upvalues: RobloxTranslator (val)
    if a1 ~= "" and a2 == "" then
        return RobloxTranslator:FormatByKey(
            "CoreScripts.Ads.Label.InExperienceDisclosureDynamic",
            {AdvertiserName = a1}
        )
    end

    if a1 ~= "" and a2 ~= "" then
        return RobloxTranslator:FormatByKey(
            "CoreScripts.Ads.Label.InExperienceDisclosureDynamicWithPayer",
            {AdvertiserName = a1, PayerName = a2}
        )
    end

    return RobloxTranslator:FormatByKey("CoreScripts.Ads.Label.InExperienceDisclosureStatic")
end

local v1 = Roact.PureComponent:extend("AdsEuDsaPromptHandler")

function v1.init(a1) -- Line: 36; upvalues: AdService (val), getBodyText (val)
    a1:setState({enabled = false})

    a1.savedSelectedCoreObject = nil
    a1:setState({bodyText = ""})

    AdService.ShowDynamicEudsaDisclosure:Connect(function(a1_2, a2)
        -- Line: 46
        -- upvalues: a1 (val), getBodyText (upval)
        a1:setState({bodyText = getBodyText(a1_2, a2)})
        a1:showPrompt()
    end)
end

function v1:saveSelectedObject() -- Line: 54; upvalues: GuiService (val)
    self.savedSelectedCoreObject = GuiService.SelectedCoreObject
    GuiService.SelectedCoreObject = nil
end

function v1:restoreSelectedObject() -- Line: 59; upvalues: CoreGui (val), GuiService (val)
    if self.savedSelectedCoreObject == nil or self.savedSelectedCoreObject:IsDescendantOf(CoreGui) then
        GuiService.SelectedCoreObject = self.savedSelectedCoreObject
    end
end

function v1:showPrompt() -- Line: 66
    self:saveSelectedObject()
    self:setState({enabled = true})
end

function v1.hidePrompt(a1) -- Line: 73; upvalues: AdService (val)
    a1:setState({enabled = false})
    AdService:HideEudsaDisclosure()
    a1:restoreSelectedObject()
end

function v1.render(a1) -- Line: 81; upvalues: UIBlox (val), ColorMode (val), Roact (val), AdsEuDsaPromptUI (val)
    if not a1.state.enabled then
        return nil
    end

    local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
    local v1 = {
        Dark = {
            themeName = ColorMode.Dark,
            fontName = UIBlox.App.Style.Constants.FontName.Gotham,
        },
    }

    return (Roact.createElement(
        "ScreenGui",
        {
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            DisplayOrder = 15,
            AutoLocalize = false,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            Enabled = a1.state.enabled,
        },
        Roact.createElement(
            AppStyleProvider,
            {style = v1.Dark},
            {
                Frame = Roact.createElement(
                    "Frame",
                    {
                        Selectable = false,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(1, 1),
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                    },
                    {
                        Prompt = Roact.createElement(
                            AdsEuDsaPromptUI,
                            {handler = a1, bodyText = a1.state.bodyText}
                        ),
                        ModalFix = Roact.createElement(
                            "ImageButton",
                            {
                                BackgroundTransparency = 0,
                                Modal = true,
                                Size = UDim2.new(0, 0, 0, 0),
                            }
                        ),
                    }
                ),
            }
        )
    ))
end

return v1