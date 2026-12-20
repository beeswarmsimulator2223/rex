-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.utils.LifecycleEvents
-- Decompile time: 3.28 ms

return {
    ToastEvents = {
        AttemptDisplay = "ToastNotifications.displayToastNotification",
        Display = "ToastNotifications.displayedToastNotification",
        Update = "ToastNotifications.updatedToastNotification",
        UserAction = "ToastNotifications.UserActionOnToastNotification",
    },
    RegisteredCallbacks = {},
    DispatchEvent = function(a1, a2, a3, a4) -- Line: 12; types: a1: table, a2: string, a3: string, a4: table
        local v1 = a1.RegisteredCallbacks[a3] and a1.RegisteredCallbacks[a3][a2]

        if v1 then
            for i in v1 do
                task.spawn(i, a4)
            end
        end
    end,
    RemoveCallback = function(self, a2, a3, a4) -- Line: 22; types: self: table, a2: string, a3: string, a4: function
        local v1 = self.RegisteredCallbacks[a3] and self.RegisteredCallbacks[a3][a2]

        if not v1 then
            return
        end

        v1[a4] = nil

        if not next(v1) then
            local v2 = self.RegisteredCallbacks[a3]
            v2[a2] = nil

            if not next(self.RegisteredCallbacks[a3]) then
                self.RegisteredCallbacks[a3] = nil
            end
        end
    end,
    RegisterCallback = function(a1, a2, a3, a4) -- Line: 37; types: a1: table, a2: string, a3: string, a4: function
        local v1

        if not a1.RegisteredCallbacks[a3] then
            a1.RegisteredCallbacks[a3] = {}
        end

        if not a1.RegisteredCallbacks[a3][a2] then
            v1 = a1.RegisteredCallbacks[a3]
            v1[a2] = {}
        end

        v1 = a1.RegisteredCallbacks[a3][a2]
        v1[a4] = true

        return function() -- Line: 45; upvalues: a1 (val), a2 (val), a3 (val), a4 (val)
            a1:RemoveCallback(a2, a3, a4)
        end
    end,
}