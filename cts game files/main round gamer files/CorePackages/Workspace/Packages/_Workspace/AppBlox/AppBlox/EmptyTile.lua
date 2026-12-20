-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.EmptyTile
-- Decompile time: 1.54 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View

return React.memo(function(a1) -- Line: 19; upvalues: React (val), View (val), Cryo (val); types: a1: table
    return React.createElement(
        View,
        {tag = "size-full", LayoutOrder = a1.layoutOrder, ZIndex = a1.ZIndex},
        Cryo.Dictionary.union(
            a1.children or {},
            {
                Content = React.createElement(
                    View,
                    {
                        tag = "bg-surface-100 padding-y-medium padding-x-small radius-medium",
                        aspectRatio = a1.tileAspectRatio,
                        Size = a1.size,
                    },
                    {ContentOverlay = a1.contentOverlayComponent}
                ),
            }
        )
    )
end)