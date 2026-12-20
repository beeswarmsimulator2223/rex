-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.Connection
-- Decompile time: 1.25 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local FriendStatusConnector = require(script.FriendStatusConnector)
local LastInputTypeConnector = require(script.LastInputTypeConnector)
local MouseOverrideManager = require(script.MouseOverrideManager)
local FocusHighlightManager = require(script.FocusHighlightManager)
local NativeCloseEventConnector = require(script.NativeCloseEventConnector)
local Parent_2 = script.Parent.Parent
local InGameMenuPolicy = require(Parent_2.InGameMenuPolicy)
local u42 = t.strictInterface({isEducationalPopupEnabled = t.optional(t.boolean)})

return InGameMenuPolicy.connect(function(a1, a2) -- Line: 32
    return {isEducationalPopupEnabled = a1.enableEducationalPopup()}
end)(function(a1)
    -- Line: 20
    -- upvalues: u42 (val), Roact (val), FriendStatusConnector (val), LastInputTypeConnector (val)
    -- upvalues: MouseOverrideManager (val), FocusHighlightManager (val), NativeCloseEventConnector (val)
    assert(u42)

    local createFragment = Roact.createFragment
    local v1 = {
        FriendStatusConnector = Roact.createElement(FriendStatusConnector),
        LastInputTypeConnector = Roact.createElement(LastInputTypeConnector),
        MouseOverrideManager = Roact.createElement(MouseOverrideManager),
        FocusHighlightManager = Roact.createElement(FocusHighlightManager),
    }
    v1.NativeCloseEventConnector = a1.isEducationalPopupEnabled
        and Roact.createElement(NativeCloseEventConnector)
        or nil

    return createFragment(v1)
end)