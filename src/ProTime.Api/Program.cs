
var builder = WebApplication.CreateBuilder(args);

// Register application services
builder.Services.AddControllers();
builder.Services.AddHealthChecks();

// Configure frontend access
builder.Services.AddCors(options =>
{
    options.AddPolicy("LocalFrontend", policy =>
    {
        policy
            .WithOrigins("http://localhost:5173")
            .AllowAnyHeader()
            .AllowAnyMethod();
    });
});

var app = builder.Build();

// Configure application middleware
app.UseCors("LocalFrontend");

app.MapControllers();

// Infrastructure health endpoint
app.MapHealthChecks("/health");

// Application information endpoint
app.MapGet("/", () => new
{
    application = "ProTime API",
    version = "1.0.0",
    status = "Running",
    environment = app.Environment.EnvironmentName
});

app.Run();

