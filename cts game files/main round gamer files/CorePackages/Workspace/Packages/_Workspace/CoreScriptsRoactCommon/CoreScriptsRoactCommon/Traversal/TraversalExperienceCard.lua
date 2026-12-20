-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.Traversal.TraversalExperienceCard
-- Decompile time: 4.40 ms

local Parent = script:FindFirstAncestor("CoreScriptsRoactCommon").Parent
local Foundation = require(Parent.Foundation)
local Impressions = require(Parent.Impressions)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local ImpressionsTagUtility = Impressions.ImpressionsTagUtility
local useLocalization = Localization.Hooks.useLocalization

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 25
        -- upvalues: Foundation (val), useLocalization (val), React (val), ImpressionsTagUtility (val), View (val)
        -- upvalues: Image (val), Text (val)
        -- types: a1: table
        local v1 = Foundation.Hooks.useTokens()
        local Foreground = v1.Color.ActionStandard.Foreground
        local Size_2500 = v1.Size.Size_2500
        local v2 = if typeof(a1.width) ~= "table" then
            UDim2.fromOffset(a1.width or Size_2500, 0)
        else
            a1.width:map(function(a1) -- Line: 31; upvalues: Size_2500 (val); types: a1: number?
                return UDim2.fromOffset(a1 or Size_2500, 0)
            end)
        local v3 = if not a1.rating then
            nil
        else
            useLocalization({ratingText = {"Feature.GameDetails.RatingPercentOnly", percentRating = a1.rating}})
        local u36 = React.useRef(nil)
        local v4 = React.useCallback(
            function(a1) -- Line: 46; upvalues: u36 (val), a2 (val)
                u36.current = a1

                if typeof(a2) == "function" then
                    a2(a1)
                    return
                end

                if typeof(a2) == "table" then
                    a2.current = a1
                end
            end,
            {}
        )
        local useEffect = React.useEffect
        local v5 = {a1.impressionTag, a1.impressionIndex}

        useEffect(
            function() -- Line: 55; upvalues: u36 (val), a1 (val), ImpressionsTagUtility (upval)
                if u36.current and a1.impressionTag and a1.impressionIndex then
                    ImpressionsTagUtility.AddTag(u36, a1.impressionTag, a1.impressionIndex)
                    return function() -- Line: 61; upvalues: ImpressionsTagUtility (upval), u36 (upval), a1 (upval)
                        ImpressionsTagUtility.RemoveTag(u36, a1.impressionTag, a1.impressionIndex)
                    end
                end
            end,
            v5
        )

        local createElement = React.createElement
        v5 = {
            tag = "auto-y align-x-center align-y-top col radius-medium",
            Size = v2,
            onActivated = a1.onActivated,
            ref = v4,
        }
        local v6 = {
            PlaceIcon = if not a1.image then
                nil
            else
                React.createElement(
                    Image,
                    {
                        tag = "size-full-full radius-medium aspect-1-1",
                        Image = a1.image,
                        style = Foreground,
                    }
                ),
        }
        local createElement_3 = React.createElement
        local v7 = {
            Name = React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-truncate-split text-title-medium text-align-x-left",
                    Text = a1.name,
                }
            ),
        }
        local rating = a1.rating
            and React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-truncate-end text-align-x-left text-body-medium ",
                    Text = v3.ratingText,
                }
            )
        v7.Rating = rating
        v6.Text = createElement_3(
            View,
            {tag = "size-full-0 auto-y col gap-xsmall padding-y-medium", textStyle = Foreground},
            v7
        )

        return createElement(View, v5, v6)
    end)
)