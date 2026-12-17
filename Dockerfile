from mcr.microsoft.com/dotnet/sdk:9.0 as build
workdir /app

copy *.sln ./
copy MyMinimalApi/*.csproj ./MyMinimalApi/
copy MyMinimalApi.Tests/*.csproj ./MyMinimalApi.Tests/
run dotnet restore

copy . ./
run dotnet publish -c Release -o out

from mcr.microsoft.com/dotnet/aspnet:9.0 as runtime
workdir /app
copy --from=build /app/out .
env ACTIONS_ALLOW_USE_UNSECURE_NODE_VERSION=true
env ASPNETCORE_URLS=http://0.0.0.0:8080

expose 8080

entrypoint ["dotnet","MyMinimalApi.dll"]