-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppHeaderBar.AppHeaderBar.Utils.makeBackButton
-- Decompile time: 7.49 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize

return function(a1)
    -- Line: 10
    -- upvalues: React (val), IconButton (val), IconSize (val), Images (val)
    -- types: a1: function?
    return function()
        -- Line: 11
        -- upvalues: React (upval), IconButton (upval), IconSize (upval), Images (upval), a1 (val)
        return React.createElement(
            IconButton,
            {
                size = UDim2.fromOffset(0, 0),
                iconSize = IconSize.Medium,
                icon = Images["icons/navigation/pushBack"],
                onActivated = a1,
            }
        )
    end
end