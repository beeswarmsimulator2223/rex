-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.TestHelpers.makeHttpServiceMock
-- Decompile time: 0.83 ms

return function(a1, a2) -- Line: 1
    return {
        RequestInternal = function(a1_2) -- Line: 3; upvalues: a1 (val), a2 (val)
            return {
                Start = function(a1_2, a2_2) -- Line: 5; upvalues: a1 (upval), a2 (upval)
                    a2_2(a1, a2)
                end,
            }
        end,
    }
end