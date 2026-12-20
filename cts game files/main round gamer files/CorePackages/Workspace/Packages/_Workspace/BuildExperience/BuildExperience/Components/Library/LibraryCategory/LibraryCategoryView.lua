-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryCategory.LibraryCategoryView
-- Decompile time: 2.59 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local LibraryGridView = require(script.Parent.LibraryGridView)

require(script.Parent.Parent.LibraryTypes)

local Text = Foundation.Text
local View = Foundation.View

return function(a1)
    -- Line: 27
    -- upvalues: React (val), View (val), LibraryGridView (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "col size-full", testId = "Library.CategoryPage"},
        {
            Content = React.createElement(
                View,
                {tag = "fill size-full-0"},
                {
                    Body = React.createElement(
                        View,
                        {tag = "col size-full padding-x-medium"},
                        {
                            Body = React.createElement(
                                View,
                                {tag = "fill size-full-0"},
                                {
                                    Content = if a1.status == "Loading" or a1.status == "NotReady" then
                                        React.createElement(
                                            View,
                                            {tag = "size-full", testId = "Library.Category.Skeleton"},
                                            {
                                                Grid = React.createElement(
                                                    LibraryGridView,
                                                    {
                                                        hasMore = false,
                                                        isLoading = true,
                                                        items = {},
                                                        onLoadMore = function() -- Line: 38
                                                        end,
                                                    }
                                                ),
                                            }
                                        )
                                    else
                                        if #a1.items ~= 0 then
                                            React.createElement(
                                                View,
                                                {tag = "col gap-medium size-full"},
                                                {GridContainer = React.createElement(
                                                    View,
                                                    {LayoutOrder = 1, tag = "fill size-full-0"},
                                                    {Grid = React.createElement(
                                                        LibraryGridView,
                                                        {items = a1.items, hasMore = a1.hasMore, onLoadMore = a1.onLoadMore}
                                                    )}
                                                )}
                                            )
                                        else
                                            React.createElement(
                                                Text,
                                                {tag = "size-full-0 auto-y padding-large text-body-medium text-align-x-center content-muted", Text = a1.strings.empty}
                                            ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end