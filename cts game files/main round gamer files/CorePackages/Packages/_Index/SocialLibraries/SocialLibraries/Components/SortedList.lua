-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.SortedList
-- Decompile time: 1.57 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local Roact = require(SocialLibraries.dependencies).Roact
local v1 = Roact.PureComponent:extend("SortedList")
v1.defaultProps = {
    entryHeight = 48,
    LayoutOrder = 0,
    entries = {},
    sortComparator = function(a1, a2) -- Line: 12
        return true
    end,
}

function v1:sortEntries() -- Line: 19
    local v1 = {}

    for k, v in pairs(self.props.entries) do
        table.insert(v1, v)
    end

    table.sort(v1, self.props.sortComparator)

    return v1
end

function v1.render(a1) -- Line: 31; upvalues: Roact (val)
    local v1
    local v2 = a1:sortEntries()
    local v3 = {
        layout = Roact.createElement(
            "UIListLayout",
            {
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local v4 = a1

    for k, v in pairs(v2) do
        v1 = k == #v2
        table.insert(
            v3,
            (Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, v4.props.entryHeight),
                    LayoutOrder = k,
                },
                {entry = v4.props.renderEntry(v, v1)}
            ))
        )
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, #v4.props.entries * v4.props.entryHeight),
            LayoutOrder = v4.props.LayoutOrder,
        },
        v3
    )
end

return v1