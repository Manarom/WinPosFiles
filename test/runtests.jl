using WinPosFiles
using HDF5
using Test
bin_data_folder = joinpath(@__DIR__, "data" , "binary")
ascii_data_folder = joinpath(@__DIR__, "data", "ascii")
@testset "WinPosFiles.jl" begin
    print("Reading WinPos files from binary folders ")
    p_bin = WinPosFiles.load_from_winpos_folder(bin_data_folder)
    println("....ok")
    print("Reading WinPos files from ascii folders ")
    p_ascii = WinPosFiles.load_from_winpos_folder(ascii_data_folder)
    println("....ok")
    print("Converting WinPos files to matrix ")
    m = WinPosFiles.to_matrix(p_bin["p1"] , names = ["T1"])
    println("....ok")
    print("Converting WinPos files to table ")
    df = WinPosFiles.to_table(p_bin["p1"] , names = ["T1"])
    println("....ok")
    print("Exporting WinPos files to hdf5 ")
    WinPosFiles.export_to_hdf5(p_bin, joinpath(@__DIR__, "data", "binary", "test.h5"))
    WinPosFiles.export_to_hdf5(p_ascii, joinpath(@__DIR__, "data", "binary", "test2.h5"))
    println("....ok")
    print("Reading WinPos files from hdf5 ")
    x = Float64[]
    y = Float64[]
    HDF5.h5open(joinpath(@__DIR__, "data", "binary", "test.h5"), "r") do file
            copy!(x, read(file["binary"]["p1"]["T1"]["x"]))
            copy!(y, read(file["binary"]["p1"]["T1"]["y"]))
    end
    @test x == m.data[:, 1] || error("x values do not match")
    @test y == m.data[:, 2] || error("y values do not match")
    println("....ok")
    rm(joinpath(@__DIR__, "data", "binary", "test.h5"); force=true)
    rm(joinpath(@__DIR__, "data", "binary", "test2.h5"); force=true)
end


