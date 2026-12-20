-- Script path: game:GetService("CorePackages").Packages._Index.RoactCompat.RoactCompat.RoactTree
-- Decompile time: 4.36 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local inspect = require(Parent.LuauPolyfill).util.inspect
local ReactRoblox = require(Parent.ReactRoblox)
local warnOnce = require(script.Parent.warnOnce)

return {
    mount = function(a1, a2, a3)
        -- Line: 31
        -- upvalues: ReactGlobals (val), warnOnce (val), inspect (val), ReactRoblox (val)
        -- types: a3: string?
        if ReactGlobals.__DEV__ and ReactGlobals.__COMPAT_WARNINGS__ then
            warnOnce("mount", "Please use the createRoot API in ReactRoblox")
        end

        if a2 ~= nil then
            local v1 = a2

            if typeof(v1) ~= "Instance" then
                error(
                    string.format(
                        "Cannot mount element (`%s`) into a parent that is not a Roblox Instance (got type `%s`) \n%s",
                        if not a1 then "<unknown>" else tostring(a1.type),
                        typeof(a2),
                        (function() -- Line: 47; upvalues: a2 (ref), inspect (upval)
                            if a2 ~= nil then
                                return inspect(a2)
                            end

                            return ""
                        end)()
                    )
                )
            end
        end

        local u51 = if not _G.__ROACT_17_COMPAT_LEGACY_ROOT__ then
            ReactRoblox.createRoot(Instance.new("Folder"))
        else
            ReactRoblox.createLegacyRoot(Instance.new("Folder"))

        if a2 == nil then
            local Folder = Instance.new("Folder")
            Folder.Name = "Target"
            a2 = Folder
        end

        if a3 == nil then
            a3 = if not _G.__ROACT_17_COMPAT_LEGACY_ROOT__ then "ReactRoot" else "ReactLegacyRoot"
        end

        if not ReactGlobals.__ROACT_17_INLINE_ACT__ then
            local v2 = a2
            local v3 = ReactRoblox.createPortal(
                {[a3] = a1},
                v2
            )

            u51:render(v3)
        else
            ReactRoblox.act(function()
                -- Line: 82
                -- upvalues: u51 (ref), ReactRoblox (upval), a3 (ref), a1 (val), a2 (ref)
                u51:render(
                    (ReactRoblox.createPortal(
                        {[a3] = a1},
                        a2
                    ))
                )
            end)
        end

        return {root = u51, parent = a2, key = a3}
    end,
    update = function(a1, a2) -- Line: 98; upvalues: ReactGlobals (val), warnOnce (val), ReactRoblox (val); types: a1: table
        if ReactGlobals.__DEV__ and ReactGlobals.__COMPAT_WARNINGS__ then
            warnOnce("update", "Please use the createRoot API in ReactRoblox")
        end

        local key = a1.key
        local parent = a1.parent

        if ReactGlobals.__ROACT_17_INLINE_ACT__ then
            ReactRoblox.act(function()
                -- Line: 108
                -- upvalues: a1 (val), ReactRoblox (upval), key (val), a2 (val), parent (val)
                a1.root:render(
                    (ReactRoblox.createPortal(
                        {[key] = a2},
                        parent
                    ))
                )
            end)
            return a1
        end

        a1.root:render(
            (ReactRoblox.createPortal(
                {[key] = a2},
                parent
            ))
        )

        return a1
    end,
    unmount = function(self) -- Line: 122; upvalues: ReactGlobals (val), warnOnce (val), ReactRoblox (val); types: self: table
        if ReactGlobals.__DEV__ and ReactGlobals.__COMPAT_WARNINGS__ then
            warnOnce("unmount", "Please use the createRoot API in ReactRoblox")
        end

        if ReactGlobals.__ROACT_17_INLINE_ACT__ then
            ReactRoblox.act(function() -- Line: 130; upvalues: self (val)
                self.root:unmount()
            end)
            return
        end

        self.root:unmount()
    end,
}