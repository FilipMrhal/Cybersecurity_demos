using Microsoft.Data.Sqlite;

var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

const string ConnectionString = "Data Source=:memory:";
var connection = new SqliteConnection(ConnectionString);
connection.Open();

using (var cmd = connection.CreateCommand())
{
    cmd.CommandText = """
        CREATE TABLE users (id INTEGER PRIMARY KEY, username TEXT, email TEXT, password_hash TEXT);
        INSERT INTO users VALUES (1, 'admin', 'admin@example.com', '$2b$12$K4pBqXNj...fake');
        INSERT INTO users VALUES (2, 'alice', 'alice@example.com', '$2b$12$M7rXQp...fake');
        INSERT INTO users VALUES (3, 'bob',   'bob@example.com',   '$2b$12$J2kLmN...fake');
        CREATE TABLE orders (id INTEGER PRIMARY KEY, user_id INTEGER, product TEXT, amount REAL);
        INSERT INTO orders VALUES (1, 1, 'Widget', 29.99);
        INSERT INTO orders VALUES (2, 2, 'Gadget', 49.99);
        """;
    cmd.ExecuteNonQuery();
}

// VULNERABLE — raw SQL string concatenation!
app.MapGet("/api/search", (string? q) =>
{
    q ??= "";
    try
    {
        using var cmd = connection.CreateCommand();
        cmd.CommandText = $"SELECT * FROM users WHERE username LIKE '%{q}%'";
        using var reader = cmd.ExecuteReader();
        var results = new List<object>();
        while (reader.Read())
        {
            results.Add(new
            {
                id = reader.GetInt32(0),
                username = reader.GetString(1),
                email = reader.GetString(2),
                password_hash = reader.GetString(3)
            });
        }
        return Results.Json(results);
    }
    catch (Exception ex)
    {
        return Results.Json(new { error = ex.Message }, statusCode: 500);
    }
});

app.Run("http://localhost:5000");
