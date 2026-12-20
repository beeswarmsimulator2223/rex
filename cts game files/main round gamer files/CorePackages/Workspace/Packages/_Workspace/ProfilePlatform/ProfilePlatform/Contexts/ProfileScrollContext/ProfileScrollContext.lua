-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Contexts.ProfileScrollContext.ProfileScrollContext
-- Decompile time: 1.91 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local React = require(Parent.React)
local PeekViewState = require(Parent.PeekView).PeekViewState
local FFlagProfileInspectAvatarSlideIn = require(Parent.SharedFlags).FFlagProfileInspectAvatarSlideIn
local FFlagProfileInspectAvatarShopChip = require(Parent.SharedFlags).FFlagProfileInspectAvatarShopChip
local FFlagProfilePlatformSeededPymk = require(Parent.SharedFlags).FFlagProfilePlatformSeededPymk
local createContext = React.createContext
local v1 = {
    scrollY = 0,
    peekViewOpenPercent = 0,
    setAbsoluteYPosition = function() -- Line: 25
    end,
    setPeekViewOpenPercent = function() -- Line: 27
    end,
}
v1.isPeekViewFullyOpen = if FFlagProfileInspectAvatarSlideIn then
    true
else
    if not FFlagProfileInspectAvatarShopChip then nil else true
v1.setIsPeekViewFullyOpen = if FFlagProfileInspectAvatarSlideIn then
    function() -- Line: 30
    end
else
    if not FFlagProfileInspectAvatarShopChip then
        nil
    else
        function() -- Line: 30
        end
v1.setPeekViewState = if not FFlagProfilePlatformSeededPymk then
    nil
else
    function() -- Line: 32
    end
v1.requestFullView = if not FFlagProfilePlatformSeededPymk then
    nil
else
    function() -- Line: 33
    end

return (createContext(v1))