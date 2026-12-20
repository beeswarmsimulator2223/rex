-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Components.SelectionCarousel.SelectionCarousel
-- Decompile time: 3.94 ms

local EditProfileBackground = script:FindFirstAncestor("EditProfileBackground")
local Parent = EditProfileBackground.Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View
local ProfileBackgroundButton = require(EditProfileBackground.Components.ProfileBackgroundButton)
local Constants = require(EditProfileBackground.Common.Constants)

return function(a1)
    -- Line: 19
    -- upvalues: React (val), Constants (val), ProfileBackgroundButton (val), View (val)
    -- types: a1: table
    local u9, u10 = React.useState(a1.currentBackgroundId or Constants.BACKGROUND_ASSET_IDS[1])
    local useEffect = React.useEffect
    local v1 = {a1.currentBackgroundId}

    useEffect(
        function() -- Line: 23; upvalues: a1 (val), u10 (val)
            if a1.currentBackgroundId then
                u10(a1.currentBackgroundId)
            end
        end,
        v1
    )

    local BACKGROUND_ASSET_IDS = Constants.BACKGROUND_ASSET_IDS
    local buttonsPerRow = a1.buttonsPerRow
    local numRows = a1.numRows
    local buttonSize = a1.buttonSize
    local useCallback = React.useCallback
    local v2 = {a1.onBackgroundSelected}
    local u28 = useCallback(
        function(a1_2) -- Line: 38; upvalues: u10 (val), a1 (val); types: a1_2: number
            u10(a1_2)

            task.delay(
                0.1,
                function() -- Line: 42; upvalues: a1 (upval), a1_2 (val)
                    if a1.onBackgroundSelected then
                        a1.onBackgroundSelected(a1_2)
                    end
                end
            )
        end,
        v2
    )

    local function renderRow(a1, a2, a3)
        -- Line: 49
        -- upvalues: React (upval), BACKGROUND_ASSET_IDS (val), u9 (val), ProfileBackgroundButton (upval), u28 (val)
        -- upvalues: buttonSize (val), View (upval), buttonSize (val)
        -- types: a1: number, a2: number, a3: number
        local v1
        local v2 = {}

        table.insert(
            v2,
            (React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 16),
                }
            ))
        )

        local createElement_2 = React.createElement
        local v3 = {PaddingLeft = UDim.new(0, 0), PaddingRight = UDim.new(0, 0)}

        table.insert(v2, (createElement_2("UIPadding", v3)))

        local v4 = a2 + a3 - 1

        for i = a2, v4 do
            v1 = BACKGROUND_ASSET_IDS[i]
            v3 = u9 == v1

            table.insert(
                v2,
                (React.createElement(
                    ProfileBackgroundButton,
                    {
                        LayoutOrder = i,
                        profileBackgroundId = v1,
                        selected = v3,
                        onActivated = u28,
                        buttonSize = buttonSize,
                    }
                ))
            )
        end

        return React.createElement(
            View,
            {LayoutOrder = a1, Size = UDim2.new(1, -32, 0, buttonSize)},
            v2
        )
    end

    return React.createElement(
        View,
        {tag = "bg-surface-0", Size = UDim2.new(1, 0, 0, a1.height)},
        (React.useMemo(
            function()
                -- Line: 93
                -- upvalues: React (upval), View (upval), numRows (val), renderRow (val), buttonsPerRow (val)
                local v1 = {}
                table.insert(
                    v1,
                    (React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Top,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, 16),
                        }
                    ))
                )

                table.insert(
                    v1,
                    (React.createElement(
                        View,
                        {LayoutOrder = 0, Size = UDim2.new(1, 0, 0, 0)}
                    ))
                )

                local v2 = 1

                for i = 1, numRows do
                    table.insert(v1, (renderRow(i, v2, buttonsPerRow)))

                    v2 = v2 + buttonsPerRow
                end

                return v1
            end,
            {u9}
        ))
    )
end