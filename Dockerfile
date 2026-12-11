FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS base
WORKDIR /app
ENV ASPNETCORE_HTTP_PORTS=10000
EXPOSE 10000

FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY ["ATM-API/ATM-API/ATM-API.csproj", "ATM-API/ATM-API/"]
COPY ["BAL/BAL.csproj", "BAL/"]
COPY ["MODEL/MODEL.csproj", "MODEL/"]
COPY ["REPOSITORY/REPOSITORY.csproj", "REPOSITORY/"]
RUN dotnet restore "ATM-API/ATM-API/ATM-API.csproj"
COPY . .
WORKDIR /src/ATM-API/ATM-API
RUN dotnet publish "ATM-API.csproj" -c Release -o /app/publish /p:UseAppHost=false

FROM base AS final
WORKDIR /app
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "ATM-API.dll"]
