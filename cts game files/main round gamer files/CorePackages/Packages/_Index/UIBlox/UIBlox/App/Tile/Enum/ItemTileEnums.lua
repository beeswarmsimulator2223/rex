-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.Enum.ItemTileEnums
-- Decompile time: 0.62 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local enumerate = require(Parent_2.enumerate)

return require(Parent.Utility.strict)(
    {
        ItemIconType = enumerate(
            "ItemIconType",
            {"AnimationBundle", "Bundle", "DynamicHead"}
        ),
        Restriction = enumerate(
            "Restriction",
            {"Limited", "LimitedUnique", "Collectible"}
        ),
        StatusStyle = enumerate(
            "StatusStyle",
            {"Alert", "Info", "PendingIcon", "AlertIcon"}
        ),
    },
    script.Name
)