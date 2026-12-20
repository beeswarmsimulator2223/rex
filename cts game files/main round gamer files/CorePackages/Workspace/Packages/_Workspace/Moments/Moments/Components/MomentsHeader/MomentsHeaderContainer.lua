-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentsHeader.MomentsHeaderContainer
-- Decompile time: 1.30 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)
local ImmersiveHeaderChrome = require(script.Parent.ImmersiveHeaderChrome)
local MomentsHeaderView = require(script.Parent.MomentsHeaderView)
local useMomentsHeaderViewModel = require(script.Parent.useMomentsHeaderViewModel)

return function(a1)
    -- Line: 13
    -- upvalues: useMomentsHeaderViewModel (val), React (val), MomentsHeaderView (val), ImmersiveHeaderChrome (val)
    local v1
    local v2 = React.createElement(MomentsHeaderView, (useMomentsHeaderViewModel(a1, a1.animateWithImmersiveChrome == true, a1.showHamburger ~= false)))

    if v1 then
        return React.createElement(
            ImmersiveHeaderChrome,
            {layoutOrder = a1.layoutOrder, children = v2}
        )
    end

    return v2
end