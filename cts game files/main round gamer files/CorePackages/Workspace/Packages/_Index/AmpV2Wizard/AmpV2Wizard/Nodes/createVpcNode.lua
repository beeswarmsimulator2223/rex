-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.Nodes.createVpcNode
-- Decompile time: 3.07 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent

require(Parent.React)

local AppPage = require(Parent.RobloxAppEnums).AppPage
require(AmpV2Wizard.Types)

local createUpsellNode = require(AmpV2Wizard.Nodes.createUpsellNode)
local OdpAnalytics = require(AmpV2Wizard.OdpAnalytics)
local VpcEntryAnalytics = require(AmpV2Wizard.VpcEntryAnalytics)
local FFlagLuaAppOdpRequestSentToast = (require(Parent.SharedFlags)).FFlagLuaAppOdpRequestSentToast

return function(a1)
    -- Line: 33
    -- upvalues: createUpsellNode (val), OdpAnalytics (val), AppPage (val), VpcEntryAnalytics (val)
    -- upvalues: FFlagLuaAppOdpRequestSentToast (val)
    -- types: a1: string
    return createUpsellNode(function(a1_2, a2, a3, a4)
        -- Line: 34
        -- upvalues: OdpAnalytics (upval), AppPage (upval), a1 (val), VpcEntryAnalytics (upval)
        -- upvalues: FFlagLuaAppOdpRequestSentToast (upval)
        local u7 = OdpAnalytics.createOdpAnalytics(a3.analyticsStrings)

        local function popThenReport(a1) -- Line: 39; upvalues: a1_2 (val), a4 (val); types: a1: string
            a1_2.navigation.pop()
            a4(a1)
        end

        a1_2.navigation.push(
            AppPage.VPCUpsellContainer,
            {
                extraProps = {
                    recourseAction = a1,
                    parentConsentTypes = if not a2.requestType then nil else {a2.requestType},
                    recourseData = a2.requestDetails,
                    isInExperienceEntry = a2.isInExperienceEntry,
                    entryPointEventCtx = a3.analytics.flowId,
                    analyticsSessionId = a3.analyticsSessionId,
                    vpcEntryAnalytics = VpcEntryAnalytics.createVpcEntryAnalytics(a3.analyticsStrings, a3.analyticsSessionId, a3.analytics.surface, a2.requestType),
                    onRequestSent = if not FFlagLuaAppOdpRequestSentToast then
                        nil
                    else
                        function(a1) -- Line: 60; upvalues: u7 (val), a3 (val); types: a1: string?
                            u7.remoteRequestSent(a3.odpEventContext, a3.analyticsSessionId, a3.launchProps)
                        end,
                    onSuccess = function() -- Line: 64; upvalues: a1_2 (val), a4 (val)
                        a1_2.navigation.pop()
                        a4("Success")
                    end,
                    onCancel = function() -- Line: 67; upvalues: a1_2 (val), a4 (val)
                        a1_2.navigation.pop()
                        a4("Cancel")
                    end,
                    onRetryAmp = function() -- Line: 70; upvalues: a1_2 (val), a4 (val)
                        a1_2.navigation.pop()
                        a4("RetryAmp")
                    end,
                },
            }
        )
    end)
end