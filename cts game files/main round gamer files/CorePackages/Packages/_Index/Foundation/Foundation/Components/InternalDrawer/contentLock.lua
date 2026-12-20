-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalDrawer.contentLock
-- Decompile time: 2.74 ms

return {
    lock = function(a1, a2, a3) -- Line: 3; types: a1: userdata?, a2: userdata?, a3: userdata?
        local u3 = {}
        local u4 = {}
        local u5 = false
        local u6 = {}

        local function writeLocked(a1) -- Line: 10; upvalues: u6 (val); types: a1: userdata
            if not a1.Active then
                return
            end

            u6[a1] = false
            a1.Active = false
        end

        local function suppress(a1)
            -- Line: 18
            -- upvalues: u3 (val), u4 (val), u6 (val), u5 (ref)
            -- types: a1: userdata
            if u3[a1] ~= nil then
                return
            end

            u3[a1] = a1.Active
            table.insert(
                u4,
                ((a1:GetPropertyChangedSignal("Active")):Connect(function()
                    -- Line: 25
                    -- upvalues: u6 (upval), a1 (val), u3 (upval), u5 (upval)
                    if u6[a1] == a1.Active then
                        u6[a1] = nil
                        return
                    end

                    u3[a1] = a1.Active

                    if not u5 and a1.Active then
                        if not a1.Active then
                            return
                        end

                        u6[a1] = false
                        a1.Active = false
                    end
                end))
            )

            table.insert(
                u4,
                ((a1:GetPropertyChangedSignal("Interactable")):Connect(function()
                    -- Line: 39
                    -- upvalues: u3 (upval), a1 (val)
                    u3[a1] = a1.Interactable
                end))
            )

            if not a1.Active then
                return
            end

            u6[a1] = false
            a1.Active = false
        end

        local Parent = if a3 == nil then nil else if a3.Parent == a1 then nil else a3.Parent

        if a1 ~= nil then
            if a1:IsA("GuiButton") then
                suppress(a1)
            end

            for i, j in a1:GetDescendants() do
                if j:IsA("GuiButton") and j ~= Parent then
                    suppress(j)
                end
            end

            table.insert(
                u4,
                (a1.DescendantAdded:Connect(function(a1)
                    -- Line: 60
                    -- upvalues: Parent (val), suppress (val)
                    -- types: a1: userdata
                    if a1:IsA("GuiButton") and a1 ~= Parent then
                        suppress(a1)
                    end
                end))
            )
        end

        if a2 ~= nil and a2:IsA("GuiButton") then
            suppress(a2)
        end

        local ScrollingEnabled = if a3 == nil then nil else a3.ScrollingEnabled

        if a3 ~= nil then
            a3.ScrollingEnabled = false
        end

        return function() -- Line: 77; upvalues: u5 (ref), u4 (val), u3 (val), a3 (val), ScrollingEnabled (val)
            u5 = true

            for i, j in u4 do
                j:Disconnect()
            end

            for k, n in u3 do
                if k.Parent ~= nil then
                    k.Active = n
                end
            end

            table.clear(u3)

            if a3 ~= nil and a3.Parent ~= nil and ScrollingEnabled ~= nil then
                a3.ScrollingEnabled = ScrollingEnabled
            end
        end
    end,
}