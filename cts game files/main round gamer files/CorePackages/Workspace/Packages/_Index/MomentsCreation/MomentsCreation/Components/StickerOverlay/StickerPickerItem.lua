-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.StickerOverlay.StickerPickerItem
-- Decompile time: 1.62 ms

local Parent = script:FindFirstAncestor("MomentsCreation").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Image = Foundation.Image
local useCallback = React.useCallback

return function(a1) -- Line: 25; upvalues: useCallback (val), React (val), Image (val); types: a1: table
    local stickerURI = a1.stickerURI
    local onStickerSelected = a1.onStickerSelected

    return React.createElement(
        Image,
        {
            BackgroundTransparency = 1,
            tag = "size-1000-1000 radius-medium",
            LayoutOrder = a1.layoutOrder,
            onActivated = if not onStickerSelected then
                nil
            else
                (useCallback(
                    function() -- Line: 29; upvalues: onStickerSelected (val), stickerURI (val)
                        if onStickerSelected then
                            onStickerSelected(stickerURI)
                        end
                    end,
                    {onStickerSelected, stickerURI}
                )),
            Image = stickerURI,
            ScaleType = Enum.ScaleType.Fit,
        }
    )
end