-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Flags
-- Decompile time: 0.58 ms

local v1 = game:DefineFastFlag("ViewRecyclerReact08", false)
local v2 = game:DefineFastFlag("ViewRecyclerReact084", false)

return table.freeze({
    FFlagViewRecyclerReact08 = v1,
    FFlagViewRecyclerReact084 = v1 and v2,
    FFlagViewRecyclerReact085 = v1 and v2 and (game:DefineFastFlag("ViewRecyclerReact085", false)),
})