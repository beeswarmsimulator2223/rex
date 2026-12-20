-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.Card.PersonCard
-- Decompile time: 3.57 ms

local LocalPlayer = (game:GetService("Players")).LocalPlayer
local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local View = (require(Parent.Foundation)).View
local CardDetails = require(PeopleReactView.Components.Card.CardDetails)
local CardThumbnail = require(PeopleReactView.Components.Card.CardThumbnail)
local CardTooltip = require(PeopleReactView.Components.Card.CardTooltip)

return React.memo(function(a1)
    -- Line: 26
    -- upvalues: ReactIs (val), React (val), LocalPlayer (val), View (val), CardThumbnail (val), CardDetails (val)
    -- upvalues: CardTooltip (val)
    -- types: a1: table
    local v1 = if not ReactIs.isBinding(a1.width) then
        UDim2.new(0, a1.width, 0, 0)
    else
        a1.width:map(function(a1) -- Line: 29; types: a1: number
            return UDim2.new(0, a1, 0, 0)
        end)
    local v2, u23 = React.useState(false)
    local useEffect = React.useEffect
    local v3 = {a1.showTooltip, a1.person}

    useEffect(
        function() -- Line: 39; upvalues: u23 (val), a1 (val), LocalPlayer (upval)
            local v1 = false

            if a1.showTooltip == true then
                v1 = false

                if LocalPlayer ~= nil then
                    v1 = a1.person.UserId == LocalPlayer.UserId
                end
            end

            u23(v1)
        end,
        v3
    )

    return React.createElement(
        View,
        {
            tag = "auto-y",
            Size = v1,
            ZIndex = if not v2 then 1 else 2,
            LayoutOrder = a1.layoutOrder,
        },
        {
            CardContent = React.createElement(
                View,
                {tag = "size-full-0 auto-y col bg-surface-100 radius-medium"},
                {
                    CardThumbnail = React.createElement(
                        CardThumbnail,
                        {
                            layoutOrder = 1,
                            person = a1.person,
                            isCompactCardLayout = a1.isCompactCardLayout,
                        }
                    ),
                    CardDetails = React.createElement(
                        CardDetails,
                        {
                            layoutOrder = 2,
                            person = a1.person,
                            isCompactCardLayout = a1.isCompactCardLayout,
                        }
                    ),
                }
            ),
            CardTooltip = if not v2 then
                nil
            else
                React.createElement(
                    CardTooltip,
                    {
                        action = React.useCallback(
                            function() -- Line: 43; upvalues: u23 (val), a1 (val)
                                u23(false)
                                a1.onDismissTooltip()
                            end,
                            {}
                        ),
                    }
                ),
        }
    )
end)