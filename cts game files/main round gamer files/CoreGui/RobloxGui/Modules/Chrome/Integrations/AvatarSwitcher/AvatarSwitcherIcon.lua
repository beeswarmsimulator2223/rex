-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.AvatarSwitcher.AvatarSwitcherIcon
-- Decompile time: 1.83 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local useTokens = Foundation.Hooks.useTokens
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant

require(Chrome.ChromeShared.Service.ChromeUtils)

local useMappedSignal = require(CorePackages.Workspace.Packages.Chrome).Hooks.useMappedSignal
local SubMenuContext = require(Chrome.ChromeShared.Unibar.SubMenuContext)

return function(a1)
    -- Line: 20
    -- upvalues: useMappedSignal (val), React (val), SubMenuContext (val), useTokens (val), Foundation (val)
    -- upvalues: IconName (val), IconSize (val), IconVariant (val)
    -- types: a1: table
    local v1 = useMappedSignal(a1.isActive)
    local v2 = React.useContext(SubMenuContext)
    local u9 = useTokens()
    local Default = if not v2 then
        u9.Color.Content.Default
    else
        v2:map(function(a1) -- Line: 26; upvalues: u9 (val)
            return {
                Color3 = u9.Color.Content.Default.Color3,
                Transparency = math.lerp(1, u9.Color.Content.Default.Transparency, a1),
            }
        end)
    local createElement = React.createElement
    local Icon = Foundation.Icon
    local v3 = {name = IconName.CirclePerson, size = IconSize.Large}
    local Filled = if not v1 then IconVariant.Regular else IconVariant.Filled
    v3.variant = Filled
    v3.style = Default

    return createElement(Icon, v3)
end