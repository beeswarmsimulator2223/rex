-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.PlayerListIcon
-- Decompile time: 2.52 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Image = Foundation.Image
local Icon = Foundation.Icon

return function(a1) -- Line: 14; upvalues: React (val), Icon (val), Image (val); types: a1: table
    local icon = a1.icon

    if icon ~= nil and icon ~= "" then
        local size = a1.size

        if typeof(icon) == "table" and icon.isFoundationIcon then
            return React.createElement(
                Icon,
                {
                    name = icon.name,
                    variant = icon.variant,
                    size = size,
                    LayoutOrder = a1.layoutOrder,
                    testId = a1.testId,
                }
            )
        end

        if typeof(icon) == "string" then
            return React.createElement(
                Image,
                {
                    Image = icon,
                    Size = UDim2.fromOffset(size, size),
                    LayoutOrder = a1.layoutOrder,
                    testId = a1.testId,
                }
            )
        end

        if typeof(icon) == "table" and icon.Image ~= nil then
            return React.createElement(
                Image,
                {
                    Image = icon.Image,
                    imageRect = {offset = icon.ImageRectOffset, size = icon.ImageRectSize},
                    Size = UDim2.fromOffset(size, size),
                    LayoutOrder = a1.layoutOrder,
                    testId = a1.testId,
                }
            )
        end

        return nil
    end

    return nil
end