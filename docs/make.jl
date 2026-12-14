using WinPosFiles
using HDF5
using Documenter

DocMeta.setdocmeta!(WinPosFiles, :DocTestSetup, :(using WinPosFiles); recursive=true)

makedocs(;
    modules=[WinPosFiles],
    authors="Roman Mironov manarom@yandex.ru",
    sitename="WinPosFiles.jl",
    format=Documenter.HTML(;
        canonical="https://Manarom.github.io/WinPosFiles.jl",
        edit_link="main",
        assets=String[],
    ),
    pages=[
        "Home" => "index.md",
    ],
)

deploydocs(;
    repo="github.com/Manarom/WinPosFiles.jl",
    devbranch="main",
)
