-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.DetailsPage.Hooks.useDetailsPageRenderItems
-- Decompile time: 3.18 ms

local Parent = (script:FindFirstAncestor("AppBlox")).Parent
local React = require(Parent.React)

require(script.Parent.Parent.Types)

return function(a1, a2, a3, a4) -- Line: 9; upvalues: React (val); types: a3: userdata, a4: userdata
    local v1 = {a1}
    local u9 = React.useMemo(
        function() -- Line: 15; upvalues: a1 (val)
            local v1 = {}

            for i, j in a1 do
                table.insert(
                    v1,
                    {
                        index = j.portraitLayoutOrder + 1,
                        renderComponent = j.renderComponent,
                        showCornerGradient = j.showCornerGradient,
                        useSelectionBumper = j.useSelectionBumper,
                        key = i,
                    }
                )
            end

            table.sort(
                v1,
                function(a1, a2) -- Line: 27
                    if not a2.index then
                        return true
                    end

                    if not a1.index then
                        return false
                    end

                    return a1.index <= a2.index
                end
            )

            return v1
        end,
        v1
    )

    return (React.useMemo(
        function() -- Line: 40; upvalues: u9 (val), React (upval), a3 (val), a4 (val), a2 (val)
            local v1 = table.clone(u9)
            table.insert(
                v1,
                1,
                {
                    index = 1,
                    key = "Header",
                    showCornerGradient = true,
                    renderComponent = function() -- Line: 47; upvalues: React (upval), a3 (upval), a4 (upval), a2 (upval)
                        return React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                Size = UDim2.new(1, 0, 0, a3.Y - a4.Y * 2),
                            },
                            {
                                Layout = React.createElement(
                                    "UIListLayout",
                                    {VerticalAlignment = Enum.VerticalAlignment.Bottom}
                                ),
                                HeaderContainer = a2,
                            }
                        )
                    end,
                }
            )

            return v1
        end,
        {u9, a2, a3.Y, a4.Y}
    ))
end