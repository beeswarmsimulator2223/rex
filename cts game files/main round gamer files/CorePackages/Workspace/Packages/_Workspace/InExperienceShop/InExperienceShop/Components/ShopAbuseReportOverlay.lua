-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.ShopAbuseReportOverlay
-- Decompile time: 3.57 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local React = require(Parent.React)
local requestInternalWrapper = require(Parent.Http).NetworkLayers.requestInternalWrapper
local CoreScriptsRootProvider = require(Parent.CoreScriptsRoactCommon).CoreScriptsRootProvider
local RoactNavigation = require(Parent.RoactNavigation)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local RoactServices = require(Parent.RoactServices).RoactServices
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusRoot = FocusNavigationUtils.FocusRoot
local DynamicReportContainer = require(Parent.GenericAbuseReporting.DynamicReportContainer)

require(Parent.GenericAbuseReporting.AbuseVector)

local u47 = {}

function u47.isFocused() -- Line: 30
    return true
end

function u47.addListener(a1, a2) -- Line: 33; types: a1: string, a2: function
    return {
        remove = function() -- Line: 35
        end,
    }
end

return function(a1)
    -- Line: 40
    -- upvalues: React (val), CoreScriptsRootProvider (val), RoactNavigation (val), u47 (val), RoactServices (val)
    -- upvalues: RoactNetworking (val), requestInternalWrapper (val), HttpService (val), FocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), DynamicReportContainer (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 10,
        Size = UDim2.fromScale(1, 1),
    }
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {}
    local createElement_3 = React.createElement
    local Provider = RoactNavigation.Provider
    local v4 = {}
    local createElement_4 = React.createElement
    local ServiceProvider = RoactServices.ServiceProvider
    local v5 = {}
    local v6 = {}
    v6[RoactNetworking] = (requestInternalWrapper(HttpService))
    v5.services = v6
    v4.Services = createElement_4(
        ServiceProvider,
        v5,
        {
            FocusNavigationCoreScriptsWrapper = React.createElement(
                FocusRoot,
                {
                    isIsolated = true,
                    isAutoFocusRoot = true,
                    frameProps = {Size = UDim2.fromScale(1, 1)},
                    surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                },
                {
                    DynamicReport = React.createElement(
                        DynamicReportContainer,
                        {
                            abuseVector = a1.abuseVector,
                            targetId = a1.targetId,
                            onClose = a1.onClose,
                        }
                    ),
                }
            ),
        }
    )
    v3.Navigation = createElement_3(
        Provider,
        {value = u47},
        v4
    )
    v2.Providers = createElement_2(
        CoreScriptsRootProvider,
        {},
        v3
    )

    return createElement("Frame", v1, v2)
end