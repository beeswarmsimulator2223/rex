-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.App
-- Decompile time: 2.77 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Modules = CoreGui.RobloxGui.Modules
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local RoactAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy).RoactAppPolicy
local ShareGame = Modules.Settings.Pages.ShareGame
local Constants = require(ShareGame.Constants)
local AppFeaturePolicies = require(CorePackages.Workspace.Packages.UniversalAppPolicy).AppFeaturePolicies
local EventStream = require(CorePackages.Workspace.Packages.Analytics).AnalyticsReporters.EventStream
local LayoutProvider = require(ShareGame.Components.LayoutProvider)
local ShareGameContainer = require(ShareGame.Components.ShareGameContainer)
local v1 = Roact.PureComponent:extend("App")

local function wrapWithProviders(a1)
    -- Line: 23
    -- upvalues: Roact (val), LayoutProvider (val), RoactAppPolicy (val), AppFeaturePolicies (val)
    return Roact.createElement(
        LayoutProvider,
        nil,
        {
            PolicyProvider = Roact.createElement(
                RoactAppPolicy.Provider,
                {policy = {AppFeaturePolicies}},
                a1
            ),
        }
    )
end

function v1.render(a1)
    -- Line: 33
    -- upvalues: Roact (val), ShareGameContainer (val), Constants (val), wrapWithProviders (val)
    local analytics = a1.props.analytics
    local pageTarget = a1.props.pageTarget
    local v1 = nil

    if a1.props.isPageOpen then
        v1 = Roact.createElement(
            ShareGameContainer,
            {analytics = analytics, zIndex = Constants.SHARE_GAME_Z_INDEX}
        )
    end

    return wrapWithProviders({
        Roact.createElement(
            Roact.Portal,
            {target = pageTarget},
            {ShareGamePageFrame = v1}
        ),
    })
end

function v1.didMount(a1) -- Line: 54; upvalues: EventStream (val), RbxAnalyticsService (val)
    a1.eventStream = EventStream.new(RbxAnalyticsService)
end

function v1.willUnmount(a1) -- Line: 58
    a1.eventStream:releaseRBXEventStream()
end

return RoactRodux.UNSTABLE_connect2(function(a1, a2) -- Line: 62
    return {isPageOpen = a1.Page.IsOpen}
end)(v1)