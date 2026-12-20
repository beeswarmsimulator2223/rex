-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.CallParticipant.CallParticipantGrid
-- Decompile time: 5.64 ms

local Parent = script:FindFirstAncestor("FriendsCalling").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local CallParticipantCard = require(script.Parent.CallParticipantCard)
local resolveGridLayout = require(script.Parent.resolveGridLayout)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function useContainerSize() -- Line: 19; upvalues: React (val)
    local u3 = React.useRef(nil)
    local v1, u8 = React.useState(Vector2.zero)

    React.useEffect(
        function() -- Line: 23; upvalues: u3 (val), u8 (val)
            local current = u3.current

            if current == nil then
                return
            end

            u8(current.AbsoluteSize)

            local u13 = (current:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                -- Line: 28
                -- upvalues: u8 (upval), current (val)
                u8(current.AbsoluteSize)
            end)

            return function() -- Line: 33; upvalues: u13 (val)
                u13:Disconnect()
            end
        end,
        {}
    )

    return u3, v1
end

return function(a1)
    -- Line: 41
    -- upvalues: useTokens (val), useContainerSize (val), resolveGridLayout (val), React (val), View (val)
    -- upvalues: CallParticipantCard (val)
    -- types: a1: table
    local columns, v1, v2, v3, v4, v5
    local Medium = (useTokens()).Gap.Medium
    local v6, v7 = useContainerSize()
    local v8 = resolveGridLayout(v7, #a1.participants, Medium)
    local v9 = {}
    local rows = v8.rows

    for i = 1, rows do
        v1 = {}
        columns = v8.columns

        for j = 1, columns do
            v3 = (i - 1) * v8.columns + j
            v4 = a1.participants[v3]

            if v4 == nil then
                break
            end

            v5 = ("Participant%*"):format(v3)
            v1[v5] = (React.createElement(
                View,
                {
                    LayoutOrder = j,
                    Size = UDim2.fromOffset(v8.cardSize.X, v8.cardSize.Y),
                },
                {
                    Card = React.createElement(
                        CallParticipantCard,
                        {
                            userId = v4.userId,
                            name = v4.name,
                            statusText = v4.statusText,
                            isMuted = v4.isMuted,
                            isSpeaking = v4.isSpeaking,
                            isDimmed = v4.isDimmed,
                            showStatusAnimation = v4.showStatusAnimation,
                        }
                    ),
                }
            ))
        end

        v2 = ("Row%*"):format(i)
        v9[v2] = (React.createElement(
            View,
            {tag = "row align-x-center gap-medium size-full-0 auto-y", LayoutOrder = i},
            v1
        ))
    end

    return React.createElement(
        View,
        {
            tag = "col align-x-center align-y-center gap-medium size-full",
            ref = v6,
            testId = a1.testId,
        },
        v9
    )
end