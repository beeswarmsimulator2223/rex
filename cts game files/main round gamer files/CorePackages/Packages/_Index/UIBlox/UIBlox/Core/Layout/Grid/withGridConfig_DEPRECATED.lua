-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Layout.Grid.withGridConfig_DEPRECATED
-- Decompile time: 1.39 ms

local Parent_2 = script.Parent
local Responsive = Parent_2.Parent.Responsive
local Parent = Parent_2.Parent.Parent.Parent.Parent
local Roact = require(Parent.Roact)
local ResponsiveLayoutContext = require(Responsive.ResponsiveLayoutContext)
local ResponsiveLayoutConfigReader = require(Responsive.ResponsiveLayoutConfigReader)

return function(a1, a2)
    -- Line: 27
    -- upvalues: Roact (val), ResponsiveLayoutContext (val), ResponsiveLayoutConfigReader (val)
    return function(a1_2)
        -- Line: 28
        -- upvalues: Roact (upval), ResponsiveLayoutContext (upval), a1 (val), ResponsiveLayoutConfigReader (upval)
        -- upvalues: a2 (val)
        return Roact.createElement(
            ResponsiveLayoutContext.Consumer,
            {
                render = function(a1_3)
                    -- Line: 30
                    -- upvalues: a1 (upval), ResponsiveLayoutConfigReader (upval), a2 (upval), a1_2 (val)
                    local getValue, v1
                    local v2 = {}
                    local v3 = a1_3

                    for k, v in pairs(a1) do
                        getValue = ResponsiveLayoutConfigReader.getValue
                        v1 = {
                            config = v3.config,
                            breakpoint = v3.breakpoint,
                            kind = a2 or v3.kind,
                        }
                        v2[k] = (getValue(v1, k))

                        if v2[k] == nil then
                            v2[k] = v
                        end
                    end

                    return a1_2(v2)
                end,
            }
        )
    end
end