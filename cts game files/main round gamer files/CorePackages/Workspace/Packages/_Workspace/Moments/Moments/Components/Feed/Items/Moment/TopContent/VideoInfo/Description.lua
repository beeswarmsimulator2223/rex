-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.TopContent.VideoInfo.Description
-- Decompile time: 3.23 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local useSignalBinding = SignalsReact.useSignalBinding
local MomentContext = require(script.Parent.Parent.Parent.MomentContext)
local getColorStyleWithTransparency = require(Moments.Utils.getColorStyleWithTransparency)

return React.memo(function(a1)
    -- Line: 31
    -- upvalues: useTokens (val), MomentContext (val), useSignalBinding (val), React (val), View (val), Text (val)
    -- upvalues: getColorStyleWithTransparency (val)
    -- types: a1: table
    local u2 = useTokens()
    local v1 = MomentContext.useMoment()
    local v2 = useSignalBinding(v1.store.getIsModerated)
    local animationRatio = v1.animationRatio
    local description = v1.store.getData(false).description

    if description and description ~= "" then
        return React.createElement(
            View,
            {
                tag = "size-full-0 auto-y",
                LayoutOrder = a1.LayoutOrder,
                Visible = v2:map(function(a1) -- Line: 48; types: a1: boolean
                    return not a1
                end),
            },
            {
                DescriptionText = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-body-large text-wrap text-align-x-left text-align-y-top text-truncate-split content-emphasis",
                        Text = description,
                        textStyle = animationRatio:map(function(a1)
                            -- Line: 57
                            -- upvalues: getColorStyleWithTransparency (upval), u2 (val)
                            -- types: a1: number
                            return getColorStyleWithTransparency(u2.Color.Content.Emphasis, a1)
                        end),
                    }
                ),
            }
        )
    end

    return nil
end)