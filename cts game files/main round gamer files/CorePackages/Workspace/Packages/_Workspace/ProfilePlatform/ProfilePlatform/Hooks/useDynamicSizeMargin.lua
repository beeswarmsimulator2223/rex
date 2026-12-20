-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useDynamicSizeMargin
-- Decompile time: 3.76 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local getPageMargin = UIBlox.App.Container.getPageMargin
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local useIsMeTab = require(ProfilePlatform.Hooks.useIsMeTab)
local Enums = require(ProfilePlatform.Common.Enums)
local FFlagAXEnableProfileTab = require(Parent.SharedFlags).FFlagAXEnableProfileTab

return function()
    -- Line: 16
    -- upvalues: FFlagAXEnableProfileTab (val), useTokens (val), useIsMeTab (val), useProfileFormFactor (val)
    -- upvalues: Enums (val), React (val), getPageMargin (val)
    local v1 = if not FFlagAXEnableProfileTab then nil else useTokens()
    local v2 = if not FFlagAXEnableProfileTab then nil else useIsMeTab()
    local v3 = if not FFlagAXEnableProfileTab then
        nil
    else
        useProfileFormFactor().formFactor == Enums.ProfileFormFactor.Wide
    local v4, u22 = React.useState(24)
    local v5 = React.useCallback(
        function(a1) -- Line: 25; upvalues: getPageMargin (upval), u22 (val); types: a1: userdata
            u22((getPageMargin(a1.AbsoluteSize.X)))
        end,
        {}
    )
    local Large = if not FFlagAXEnableProfileTab then
        nil
    else
        if not v3 then v1.Padding.Large else v1.Margin.Large

    return if not FFlagAXEnableProfileTab then v4 else if not v2 then v4 else Large, v5
end