using Aqua: Aqua
using RemoteArrays: RemoteArrays
using Test: @testset

@testset "Code quality (Aqua.jl)" begin
    # DistributedNext is only a dependency to cap the version Dagger uses.
    Aqua.test_all(RemoteArrays; stale_deps = (; ignore = [:DistributedNext]))
end
