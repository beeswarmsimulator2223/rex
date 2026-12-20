-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.PageNavigationWatcher
-- Decompile time: 2.19 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local v1 = Roact.PureComponent:extend("PageNavigationWatcher")
v1.validateProps = t.strictInterface({
    desiredPage = t.string,
    onNavigateTo = t.optional(t.callback),
    onNavigateAway = t.optional(t.callback),
    currentPage = t.string,
    menuOpen = t.boolean,
})

function v1.init(a1, a2) -- Line: 25
    a1:setState({lastPage = a2.currentPage, lastMenuOpen = a2.menuOpen})
end

function v1.render(a1) -- Line: 32; upvalues: Roact (val)
    return Roact.createFragment(a1.props[Roact.Children])
end

function v1.didUpdate(a1) -- Line: 36
    local lastPage = a1.state.lastPage
    local lastMenuOpen = a1.state.lastMenuOpen
    local currentPage = a1.props.currentPage
    local menuOpen = a1.props.menuOpen

    if lastPage == currentPage and lastMenuOpen == menuOpen then
        return
    end

    a1:setState({lastPage = currentPage, lastMenuOpen = menuOpen})

    if currentPage == a1.props.desiredPage
        and menuOpen
        and a1.props.onNavigateTo ~= nil then
        a1.props.onNavigateTo()
        return
    end

    if lastPage == a1.props.desiredPage
        and lastMenuOpen
        and a1.props.onNavigateAway ~= nil then
        a1.props.onNavigateAway()
        return
    end

    if lastMenuOpen and not menuOpen and a1.props.onNavigateAway ~= nil then
        a1.props.onNavigateAway()
    end
end

return RoactRodux.UNSTABLE_connect2(function(a1) -- Line: 58
    return {currentPage = a1.menuPage, menuOpen = a1.isMenuOpen}
end)(v1)