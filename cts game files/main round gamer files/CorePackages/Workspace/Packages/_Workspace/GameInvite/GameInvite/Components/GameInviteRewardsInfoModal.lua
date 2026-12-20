-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.GameInviteRewardsInfoModal
-- Decompile time: 9.10 ms

local Parent = script:FindFirstAncestor("GameInvite").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local PartialPageModal = require(Parent.UIBlox).App.Dialog.Modal.PartialPageModal
local LocalizationService = game:GetService("LocalizationService")
local BrowserService = game:GetService("BrowserService")
local HttpService = game:GetService("HttpService")
local GetFStringReferralRewardsTermsURL = require(Parent.SharedFlags).GetFStringReferralRewardsTermsURL
local u43 = game:DefineFastFlag("EnableRewardsWebViewOverlay", false)

local function v1() -- Line: 27
    return workspace.CurrentCamera.ViewportSize
end

local function u45(a1) -- Line: 32; upvalues: LocalizationService (val); types: a1: string
    if a1 and a1 ~= "" then
        local v1 = DateTime and DateTime.fromIsoDate(a1) or nil

        if not v1 then
            return ""
        end

        local RobloxLocaleId = LocalizationService.RobloxLocaleId

        return (("%* %*"):format(v1:FormatLocalTime("LL", RobloxLocaleId), (v1:FormatLocalTime("LT", RobloxLocaleId))))
    end

    return ""
end

return function(a1)
    -- Line: 46
    -- upvalues: React (val), Foundation (val), PartialPageModal (val), u45 (val), u43 (val), HttpService (val)
    -- upvalues: GetFStringReferralRewardsTermsURL (val), BrowserService (val)
    -- types: a1: table
    return React.createElement(
        "ScreenGui",
        {
            DisplayOrder = 100,
            IgnoreGuiInset = true,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        },
        {
            RewardsInfoModalContainer = React.createElement(
                Foundation.View,
                {
                    tag = "size-full-full bg-over-media-100",
                    onActivated = function() -- Line: 55; upvalues: a1 (val)
                        if a1.setModalOpen then
                            a1.setModalOpen(false)
                        end
                    end,
                },
                {
                    RewardsInfoModal = React.createElement(
                        PartialPageModal,
                        {
                            title = a1.title,
                            screenSize = workspace.CurrentCamera.ViewportSize,
                            position = UDim2.new(0.5, 0, 0.5, 0),
                            onCloseClicked = function() -- Line: 65; upvalues: a1 (val)
                                if a1.setModalOpen then
                                    a1.setModalOpen(false)
                                end
                            end,
                        },
                        {
                            RewardsInfoModalContent = React.createElement(
                                Foundation.View,
                                {
                                    tag = "col size-full-0 auto-y gap-y-large padding-top-large",
                                    Size = UDim2.new(1, 0, 0, 180),
                                },
                                {
                                    RewardsInfoModalTitle = React.createElement(
                                        Foundation.Text,
                                        {
                                            tag = "text-title-medium auto-xy text-align-x-left text-wrap",
                                            LayoutOrder = 0,
                                            Text = a1.rewardDetailsTitle,
                                        }
                                    ),
                                    RewardsInfoModalBody = React.createElement(
                                        Foundation.Text,
                                        {
                                            tag = "text-body-medium auto-xy text-align-x-left text-wrap padding-top-small",
                                            LayoutOrder = 1,
                                            Text = a1.rewardDetailsBody,
                                        }
                                    ),
                                    RewardsInfoModalLimitsTitle = React.createElement(
                                        Foundation.Text,
                                        {
                                            tag = "text-title-medium auto-xy text-align-x-left text-wrap padding-top-medium",
                                            LayoutOrder = 2,
                                            Text = a1.rewardLimitsTitle,
                                        }
                                    ),
                                    RewardInfoExpiresText = React.createElement(
                                        Foundation.Text,
                                        {
                                            tag = "text-body-medium auto-xy text-align-x-left text-wrap padding-top-small",
                                            LayoutOrder = 3,
                                            Text = a1.rewardsExpiresText .. " " .. u45(a1.expiryUtc),
                                        }
                                    ),
                                    RewardsInfoModalLimitsBody = React.createElement(
                                        Foundation.Text,
                                        {
                                            tag = "text-body-medium auto-xy text-align-x-left text-wrap",
                                            LayoutOrder = 4,
                                            Text = a1.rewardLimitsBody,
                                        }
                                    ),
                                    RewardsInfoModalCreatorSupportText = React.createElement(
                                        Foundation.Text,
                                        {
                                            tag = "text-caption-medium auto-xy text-align-x-left text-wrap padding-top-xlarge",
                                            LayoutOrder = 5,
                                            Text = a1.rewardCreatorSupportText,
                                        }
                                    ),
                                    RewardsInfoModalTermsContainer = React.createElement(
                                        Foundation.View,
                                        {
                                            tag = "row grow auto-xy align-x-left padding-top-small",
                                            BackgroundTransparency = 1,
                                            LayoutOrder = 6,
                                            onActivated = function()
                                                -- Line: 109
                                                -- upvalues: u43 (upval), HttpService (upval)
                                                -- upvalues: GetFStringReferralRewardsTermsURL (upval), a1 (val)
                                                -- upvalues: BrowserService (upval)
                                                local v1 = if not u43 then
                                                    HttpService:JSONEncode({command = "open", url = GetFStringReferralRewardsTermsURL(), title = a1.rewardsTerms})
                                                else
                                                    HttpService:JSONEncode({
                                                        command = "open",
                                                        visible = true,
                                                        isGenericWebview = true,
                                                        enableOverlayReplacement = true,
                                                        url = GetFStringReferralRewardsTermsURL(),
                                                        title = a1.rewardsTerms,
                                                    })
                                                BrowserService:SendCommand(v1)
                                            end,
                                        },
                                        {
                                            RewardsInfoModalTermsText = React.createElement(
                                                Foundation.Text,
                                                {tag = "text-label-small auto-xy text-align-x-left text-wrap", RichText = true, Text = ("<u><b>%*</b></u>"):format(a1.rewardsTerms)}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end