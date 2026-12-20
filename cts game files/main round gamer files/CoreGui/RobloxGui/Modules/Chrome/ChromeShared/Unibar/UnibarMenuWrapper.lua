-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Unibar.UnibarMenuWrapper
-- Decompile time: 2.01 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local ReactUtils = require(CorePackages.Packages.ReactUtils)
local React = require(CorePackages.Packages.React)
local UnibarMenu = require(ChromeShared.Unibar.UnibarMenu)
local UnibarStyle = require(CorePackages.Workspace.Packages.Chrome).UnibarStyle
local TooltipProvider = require(ChromeShared.Unibar.Tooltips.TooltipProvider)
local RoactAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy).RoactAppPolicy
local AppFeaturePolicies = require(CorePackages.Workspace.Packages.UniversalAppPolicy).AppFeaturePolicies
local FFlagTokenizeUnibarConstantsWithStyleProvider = (require(ChromeShared.Flags)).FFlagTokenizeUnibarConstantsWithStyleProvider

return function(a1)
    -- Line: 16
    -- upvalues: React (val), ReactUtils (val), RoactAppPolicy (val), AppFeaturePolicies (val), TooltipProvider (val)
    -- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), UnibarMenu (val)
    return React.createElement(
        ReactUtils.ContextStack,
        {
            providers = {
                React.createElement(
                    RoactAppPolicy.Provider,
                    {policy = {AppFeaturePolicies}}
                ),
                React.createElement(TooltipProvider),
                if not FFlagTokenizeUnibarConstantsWithStyleProvider then
                    nil
                else
                    React.createElement(UnibarStyle.Provider),
            },
        },
        {UnibarMenu = React.createElement(UnibarMenu, a1)}
    )
end