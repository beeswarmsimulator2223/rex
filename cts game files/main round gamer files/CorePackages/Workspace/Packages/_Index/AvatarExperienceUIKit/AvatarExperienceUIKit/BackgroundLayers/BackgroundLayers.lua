-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.BackgroundLayers.BackgroundLayers
-- Decompile time: 1.49 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local BackgroundGradient = require(script.Parent.BackgroundGradient)
local BackgroundImage = require(script.Parent.BackgroundImage)
local FFlagAXBackgroundImageOnLoaded = (require(Parent.AvatarExperienceFlags)).FFlagAXBackgroundImageOnLoaded

return function(a1)
    -- Line: 39
    -- upvalues: React (val), BackgroundGradient (val), BackgroundImage (val), FFlagAXBackgroundImageOnLoaded (val)
    -- types: a1: table
    local v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in a1.backgroundLayers, v4, v5 do
        v1 = (v6.ZIndex or 0) - (#v6.backgroundLayers - i)

        if j.type == "GradientBackground" then
            v2 = ("GradientBackground_%*"):format(i)
            v3[v2] = (React.createElement(
                BackgroundGradient,
                {
                    colorSequence = j.colorSequence,
                    cornerRadius = v6.cornerRadius,
                    offset = j.offset,
                    rotation = j.rotation,
                    transparency = j.transparency,
                    ZIndex = v1,
                    tag = j.tag,
                }
            ))
        elseif j.type == "ImageBackground" then
            v2 = ("ImageBackground_%*"):format(i)
            v3[v2] = (React.createElement(
                BackgroundImage,
                {
                    anchorPoint = j.anchorPoint,
                    color = j.color,
                    cornerRadius = v6.cornerRadius,
                    position = j.position,
                    resourceIdentifier = j.resourceIdentifier,
                    transparency = j.transparency,
                    ZIndex = v1,
                    tag = j.tag,
                    scaleType = v6.imageScaleType,
                    onLoaded = if not FFlagAXBackgroundImageOnLoaded then nil else v6.onImageLoaded,
                }
            ))
        end
    end

    return React.createElement(React.Fragment, nil, v3)
end