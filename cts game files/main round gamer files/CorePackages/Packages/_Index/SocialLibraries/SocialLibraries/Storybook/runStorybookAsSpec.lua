-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Storybook.runStorybookAsSpec
-- Decompile time: 1.08 ms

return function(a1, a2, a3) -- Line: 1
    local storyRoots = a1.storyRoots
    local mapStory = a1.mapStory

    a2(
        "SHOULD run all stories with no issue",
        function() -- Line: 5; upvalues: storyRoots (val), a3 (val), mapStory (val)
            for i, v in ipairs(storyRoots) do
                for i2, i3 in ipairs(v:GetDescendants()) do
                    if i3:IsA("ModuleScript") and i3.Name:find(".story$") then
                        a3(
                            "SHOULD mount: " .. i3:GetFullName(),
                            function(a1) -- Line: 10; upvalues: i3 (val), mapStory (upval)
                                local v1
                                local u3 = require(i3)
                                _, v1 = a1.UnitTestHelpers.mountFrame(
                                    (mapStory(function() -- Line: 12; upvalues: u3 (val)
                                        return u3
                                    end)())
                                )

                                v1()
                            end
                        )
                    end
                end
            end
        end
    )
end