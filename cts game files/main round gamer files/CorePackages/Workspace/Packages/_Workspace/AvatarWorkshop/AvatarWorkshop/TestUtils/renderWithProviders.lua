-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.TestUtils.renderWithProviders
-- Decompile time: 1.25 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local ContextProviders = require(AvatarWorkshop.Internal.ContextProviders)

return function(a1, a2) -- Line: 9; upvalues: ReactRoblox (val), React (val), ContextProviders (val)
    local Frame = Instance.new("Frame")
    local u8 = ReactRoblox.createRoot(Frame)

    ReactRoblox.act(function()
        -- Line: 12
        -- upvalues: u8 (val), React (upval), ContextProviders (upval), a1 (val), a2 (val)
        u8:render(
            (React.createElement(
                ContextProviders,
                {theme = "Dark"},
                {Child = React.createElement(a1, a2)}
            ))
        )
    end)

    return Frame, u8
end