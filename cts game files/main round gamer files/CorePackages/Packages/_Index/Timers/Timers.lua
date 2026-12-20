-- Script path: game:GetService("CorePackages").Packages._Index.Timers.Timers
-- Decompile time: 0.43 ms

return (require(script.Parent.Collections)).Object.assign(
    {},
    require(script.makeTimerImpl)(task.delay),
    require(script.makeIntervalImpl)(task.delay)
)