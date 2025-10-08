# =========================
# Base runtime image
# =========================
FROM mcr.microsoft.com/dotnet/aspnet:6.0 AS base
WORKDIR /app
EXPOSE 8080
EXPOSE 8443

# Create a non-root user and group
# 1001 is an arbitrary UID/GID above 1000 to avoid conflicts
RUN addgroup --system appgroup && \
    adduser --system --ingroup appgroup --uid 1001 appuser

# =========================
# Build image with SDK
# =========================
FROM mcr.microsoft.com/dotnet/sdk:6.0 AS build
WORKDIR /src

# Copy only the project file first (for caching restore)
COPY ./WebApi.csproj ./

# Restore dependencies
RUN dotnet restore ./WebApi.csproj

# Copy the rest of the source code
COPY ./ ./

# Build the project
RUN dotnet build -c Release -o /app/build

# =========================
# Publish stage
# =========================
FROM build AS publish
RUN dotnet publish -c Release -o /app/publish

# =========================
# Final runtime image
# =========================
FROM base AS final
WORKDIR /app

# Copy published output from publish stage
COPY --from=publish /app/publish ./

# Change ownership to non-root user
RUN chown -R appuser:appgroup /app

# Switch to non-root user
USER appuser

ENTRYPOINT ["dotnet", "WebApi.dll"]
