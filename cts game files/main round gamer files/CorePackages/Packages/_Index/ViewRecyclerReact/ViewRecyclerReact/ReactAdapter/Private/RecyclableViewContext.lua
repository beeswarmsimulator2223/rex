-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.Private.RecyclableViewContext
-- Decompile time: 0.48 ms

local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local React = require(ViewRecyclerReact.Parent.React)

require(ViewRecyclerReact.Parent.Signals)

return React.createContext(false)