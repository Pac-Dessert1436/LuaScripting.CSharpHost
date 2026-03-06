local EventQueue = {}
EventQueue.__index = EventQueue

function EventQueue.new()
    local self = setmetatable({}, EventQueue)
    self._pending_events = {}
    return self
end

function EventQueue:enqueue(event, priority)
    if not (type(event) == "function" and type(priority) == "number") then
        error("event must be a function and priority must be a number")
    elseif priority == nil then 
        priority = 0
    end
    table.insert(self._pending_events, {event=event, priority=priority})
end

function EventQueue:clear_all()
    self._pending_events = {}
end

function EventQueue:invoke_all()
    table.sort(self._pending_events, function(a, b) return a.priority > b.priority end)
    for _, item in ipairs(self._pending_events) do item.event() end
    self._pending_events = {}
end

function EventQueue:count()
    return #self._pending_events
end

function iif(cond, true_part, false_part)
    if cond then return true_part else return false_part end
end

-- on start:
local queue = EventQueue.new()
for i = 1, 10 do
    local msg = string.format("Hello world! %d", i)
    queue:enqueue(function() print(msg) end, iif(i % 2 == 0, 1, 0))
end
print(string.format("Number of events: %d", queue:count()))
queue:invoke_all()
