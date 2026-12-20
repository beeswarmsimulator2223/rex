-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Moments.SceneOutfitPoster
-- Decompile time: 1.90 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Image = Foundation.Image
local useTokens = Foundation.Hooks.useTokens

return function(a1) -- Line: 27; upvalues: useTokens (val), React (val), Image (val); types: a1: table
    local v1 = useTokens()
    local Uri = a1.content.Uri
    local v2, u9 = React.useState(nil)
    local v3 = false

    if Uri ~= nil then
        v3 = v2 == Uri
    end

    return React.createElement(
        Image,
        {
            tag = "size-full",
            Image = Uri,
            ScaleType = Enum.ScaleType.Crop,
            ZIndex = a1.zIndex,
            cornerRadius = if a1.cornerRadius == nil then nil else UDim.new(0, a1.cornerRadius),
            backgroundStyle = {
                Color3 = v1.Color.Surface.Surface_100.Color3,
                Transparency = if not v3 then 1 else 0,
            },
            onLoaded = React.useCallback(
                function(a1) -- Line: 33; upvalues: u9 (val), Uri (val)
                    if a1 == Enum.AssetFetchStatus.Success then
                        u9(Uri)
                    end
                end,
                {Uri}
            ),
        }
    )
end