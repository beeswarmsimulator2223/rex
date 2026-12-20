-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Utils.onViewportSizeChanged
-- Decompile time: 2.56 ms

return function(a1) -- Line: 1; types: a1: function
    local u1 = nil
    local u20 = nil

    local function fireCallback(a1_2) -- Line: 6; upvalues: u1 (ref), a1 (val); types: a1_2: userdata
        if a1_2 ~= u1 then
            u1 = a1_2
            a1(a1_2)
        end
    end

    local function onViewportSizeChanged() -- Line: 13; upvalues: u1 (ref), a1 (val)
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            local ViewportSize = CurrentCamera.ViewportSize

            if ViewportSize ~= u1 then
                u1 = ViewportSize
                a1(ViewportSize)
            end
        end
    end

    local u16 = (workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
        -- Line: 20
        -- upvalues: u20 (ref), onViewportSizeChanged (val), u1 (ref), a1 (val)
        if u20 then
            u20:Disconnect()

            u20 = nil
        end

        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            u20 = (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(onViewportSizeChanged)
            local CurrentCamera_2 = workspace.CurrentCamera

            if CurrentCamera_2 then
                local ViewportSize = CurrentCamera_2.ViewportSize

                if ViewportSize ~= u1 then
                    u1 = ViewportSize
                    a1(ViewportSize)
                end
            end
        end
    end)

    if u20 then
        u20:Disconnect()

        u20 = nil
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        u20 = (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(onViewportSizeChanged)
        local CurrentCamera_2 = workspace.CurrentCamera

        if CurrentCamera_2 then
            local ViewportSize = CurrentCamera_2.ViewportSize

            if ViewportSize ~= u1 then
                u1 = ViewportSize
                a1(ViewportSize)
            end
        end
    end

    return function() -- Line: 37; upvalues: u16 (ref), u20 (ref)
        if u16 then
            u16:Disconnect()

            u16 = nil
        end

        if u20 then
            u20:Disconnect()

            u20 = nil
        end
    end
end