using Plots

f(x) = x^2
interval = [0, 1]
n = 3

xp = []
yp = []
for i in 1:n
    xVal = rand() * (interval[2] - interval[1]) + interval[1]
    push!(xp, xVal)
    push!(yp, f(xVal))
end

xRange = range(interval[1], interval[2], length=100)

plt = plot(
    xRange,
    f.(xRange),
    xlims=(interval[1], interval[2]),
    ylims=(minimum(f.(xRange)), maximum(f.(xRange))),
    label="f(x)",
    legend=:outertopleft,
    size=(800, 400)
)

plot!(xp, yp, seriestype = :scatter, label="Data Points")

function baseL(x, i)
    global xp, n
    local val = 1.0
    for j in 1:n
        if j!=i 
            val = val * (x - xp[j]) / (xp[i] - xp[j])
        end
    end
    return val
end

function L(x)
    global yp, n
    local val = 0.0
    for i in 1:n
        val  = val + yp[i] * baseL(x, i)
    end
    return val
end

plot!(xRange, L.(xRange), label="Lagrange Polynomial", color=:red, lw=2)

for i in 1:n
    plot!(xRange, baseL.(xRange, i), label="Base L_$i", ls=:dash, lw=1)
    display(plt)
end