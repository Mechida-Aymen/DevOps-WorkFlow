FROM mcr.microsoft.com/dotnet/sdk:6.0

# Install EF Core tools globally
RUN dotnet tool install --global dotnet-ef --version 6.0.36 \
    && export PATH="$PATH:/root/.dotnet/tools"

ENV PATH="$PATH:/root/.dotnet/tools"

WORKDIR /app
