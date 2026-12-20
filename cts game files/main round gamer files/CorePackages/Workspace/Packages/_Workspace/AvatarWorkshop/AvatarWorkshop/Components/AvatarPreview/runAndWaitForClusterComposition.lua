-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarPreview.runAndWaitForClusterComposition
-- Decompile time: 1.84 ms

local AvatarPreviewConstants = require(script.Parent.AvatarPreviewConstants)
return function(a1, a2, a3, a4)
    -- Line: 5
    -- upvalues: AvatarPreviewConstants (val)
    -- types: a1: userdata, a2: function, a3: number?, a4: function?
    local u4 = false
    local u5 = false
    local u6 = nil
    local v1 = a1:Connect(function() -- Line: 15; upvalues: u4 (ref), u6 (ref)
        if u4 then
            return
        end

        u4 = true

        if u6 then
            task.spawn(u6)
        end
    end)
    local success, err = pcall(function() -- Line: 29; upvalues: a2 (val)
        a2()
        return nil
    end)

    if success and not u4 then
        if a4 == nil or a4() then
            local v2 = task.delay(
                a3 or AvatarPreviewConstants.ClusterCompositionTimeoutSeconds,
                function() -- Line: 39; upvalues: u5 (ref), u4 (ref), u6 (ref)
                    u5 = true

                    if u4 then
                        return
                    end

                    u4 = true

                    if u6 then
                        task.spawn(u6)
                    end
                end
            )
            u6 = (coroutine.running())

            coroutine.yield()

            if not u5 then
                task.cancel(v2)
            end
        end
    end

    v1:Disconnect()

    if not success then
        error(err, 0)
    end
end