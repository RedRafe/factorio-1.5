if not settings.startup['f15-speed-mining-drills'].value then
    return
end

for _, prototype in pairs(data.raw['mining-drill']) do
    local percent = prototype.resource_drain_rate_percent
    if percent and percent < 100 then
        prototype.mining_speed = prototype.mining_speed * 100 / percent
        prototype.resource_drain_rate_percent = nil
    end
end
