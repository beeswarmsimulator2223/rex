-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.Generic.TransferProfileThumbnail
-- Decompile time: 5.72 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local GetFFlagCurrencyTransferFlowUIImprovementFix = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferFlowUIImprovementFix)
local FFlagCurrencyTransferUseProfileFrameThumbnail = require(CurrencyTransfers.Flags.FFlagCurrencyTransferUseProfileFrameThumbnail)
local Foundation = require(Parent.Foundation)
local Image = Foundation.Image
local View = Foundation.View
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local UserLib = require(Parent.UserLib)
local Constants = UserLib.Utils.Constants
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions
local Size100x100 = Enum.ThumbnailSize.Size100x100

return function(a1)
    -- Line: 34
    -- upvalues: useTokens (val), Size100x100 (val), getRbxthumbWithTypeSizeAndOptions (val), Constants (val)
    -- upvalues: FFlagCurrencyTransferUseProfileFrameThumbnail (val), React (val), View (val), Image (val)
    -- upvalues: GetFFlagCurrencyTransferFlowUIImprovementFix (val), Text (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()

    if not a1.thumbnailSize then
        a1.thumbnailSize = Size100x100
    end

    local v3 = getRbxthumbWithTypeSizeAndOptions(a1.userId, Constants.RbxthumbTypes.AvatarHeadShot, if a1.thumbnailSize ~= Enum.ThumbnailSize.Size48x48 then if a1.thumbnailSize ~= Enum.ThumbnailSize.Size60x60 then 150 else 60 else 48, true, nil, FFlagCurrencyTransferUseProfileFrameThumbnail)
    local size = a1.size or UDim2.fromOffset(80, 80)
    local createElement = React.createElement
    local v4 = {tag = "col gap-xlarge auto-xy align-x-center align-y-center", LayoutOrder = a1.layoutOrder}
    local v5 = {
        AvatarContainer = React.createElement(
            View,
            {tag = "aspect-1-1 position-center-center anchor-center-center", Size = size},
            {
                AvatarImage = React.createElement(
                    Image,
                    {
                        tag = "size-full aspect-1-1 radius-circle align-x-center align-y-center",
                        Image = v3,
                        backgroundStyle = v2.Color.Shift.Shift_300,
                    }
                ),
            }
        ),
    }

    if not a1.showUsername then
        v1 = nil
    else
        local username = if not GetFFlagCurrencyTransferFlowUIImprovementFix() then
            a1.username
        else
            a1.username or a1.displayName
        v1 = if not username then
            nil
        else
            React.createElement(
                View,
                {tag = "col auto-y align-x-center"},
                {
                    Name = React.createElement(
                        Text,
                        {
                            tag = "text-title-medium content-emphasis text-align-x-center",
                            Text = GetFFlagCurrencyTransferFlowUIImprovementFix() and a1.displayName
                                or a1.username or "",
                        }
                    ),
                }
            )
    end

    v5.NameContainer = v1
    v5.HandleContainer = if not GetFFlagCurrencyTransferFlowUIImprovementFix() then
        if not a1.displayName then
            nil
        else
            React.createElement(
                View,
                {tag = "col auto-y padding-bottom-medium", LayoutOrder = 3},
                {
                    Handle = React.createElement(
                        Text,
                        {
                            tag = "text-label-medium content-emphasis",
                            Text = "@" .. a1.displayName,
                        }
                    ),
                }
            )
    else
        if not a1.displayName or not a1.username then
            nil
        else
            React.createElement(
                View,
                {tag = "col auto-y padding-bottom-medium", LayoutOrder = 3},
                {
                    Handle = React.createElement(
                        Text,
                        {tag = "text-label-medium content-emphasis", Text = "@" .. a1.username}
                    ),
                }
            )

    return createElement(View, v4, v5)
end