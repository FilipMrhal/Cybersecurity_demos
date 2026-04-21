var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

var users = new List<User>();
int nextId = 1;

// VULNERABLE — binds directly to the entity, allowing role escalation
app.MapPost("/api/users", (User user) =>
{
    user.Id = nextId++;
    users.Add(user);
    return Results.Created($"/api/users/{user.Id}", user);
});

app.MapGet("/api/users", () => users);

app.Run("http://localhost:5000");

public class User
{
    public int Id { get; set; }
    public string Name { get; set; } = "";
    public string Email { get; set; } = "";
    public string Role { get; set; } = "User";   // should never be set by client
    public bool IsAdmin { get; set; } = false;    // should never be set by client
}
