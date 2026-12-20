-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Pagination.Pagination
-- Decompile time: 1.45 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local PaginationVariant = require(Foundation.Enums.PaginationVariant)
local withDefaults = require(Foundation.Utility.withDefaults)
local DirectionalPagination = require(script.Parent.Variants.DirectionalPagination)
local MultiPagePagination = require(script.Parent.Variants.MultiPagePagination)
local u29 = {testId = "--foundation-pagination", variant = PaginationVariant.MultiPage}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 22
        -- upvalues: withDefaults (val), u29 (val), PaginationVariant (val), React (val), MultiPagePagination (val)
        -- upvalues: DirectionalPagination (val)
        local v1 = withDefaults(a1, u29)
        v1.ref = a2

        if v1.variant == PaginationVariant.MultiPage then
            return React.createElement(MultiPagePagination, v1)
        end

        return React.createElement(DirectionalPagination, v1)
    end)
)